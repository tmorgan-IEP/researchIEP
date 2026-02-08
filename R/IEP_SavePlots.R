#' Invert Plot Theme for Dark Backgrounds
#'
#' Applies an inverse color scheme to a ggplot object for use on dark backgrounds
#' (e.g., PowerPoint slides with dark themes). Swaps light/dark colors for text,
#' axes, gridlines, and background while preserving data colors.
#'
#' @param plot A ggplot object to invert
#' @param bg_color Background color for the inverted plot. Default "#1a1a2e" (dark blue-grey).
#' @param text_color Text color for the inverted plot. Default "white".
#' @param axis_color Axis line color. Default "#cccccc" (light grey).
#' @param grid_color Gridline color. Default "#444444" (dark grey).
#'
#' @return A ggplot object with inverted theme colors
#' @export
#' @importFrom ggplot2 theme element_rect element_text element_line element_blank
#'
#' @examples
#' \dontrun{
#' library(ggplot2)
#' p <- ggplot(mtcars, aes(wt, mpg)) + geom_point()
#' p_dark <- IEP_InvertTheme(p)
#' }
IEP_InvertTheme <- function(plot,
                            bg_color = "#1a1a2e",
                            text_color = "white",
                            axis_color = "#cccccc",
                            grid_color = "#444444") {

  plot + ggplot2::theme(
    # Background
    plot.background = ggplot2::element_rect(fill = bg_color, color = NA),
    panel.background = ggplot2::element_rect(fill = bg_color, color = NA),

    # Text elements
    text = ggplot2::element_text(color = text_color),
    plot.title = ggplot2::element_text(color = text_color),
    plot.subtitle = ggplot2::element_text(color = text_color),
    plot.caption = ggplot2::element_text(color = axis_color),
    axis.text = ggplot2::element_text(color = axis_color),
    axis.title = ggplot2::element_text(color = text_color),

    # Axis lines
    axis.line = ggplot2::element_line(color = axis_color),
    axis.ticks = ggplot2::element_line(color = axis_color),

    # Gridlines
    panel.grid.major = ggplot2::element_line(color = grid_color),
    panel.grid.minor = ggplot2::element_blank(),

    # Legend
    legend.background = ggplot2::element_rect(fill = bg_color, color = NA),
    legend.text = ggplot2::element_text(color = text_color),
    legend.title = ggplot2::element_text(color = text_color)
  )
}


#' Save Plots in Multiple Formats and Sizes
#'
#' Saves plots (charts, maps, or diagrams) in both PNG and SVG formats across
#' three standard sizes (small, medium, large) to designated output directories.
#' Optionally creates inverse-themed versions for dark PowerPoint backgrounds.
#'
#' @param plot_info A list or named vector containing plot metadata:
#'   \itemize{
#'     \item type: "Chart", "Map", or "Diagram"
#'     \item sheet: Base filename for the saved files
#'   }
#' @param plot The plot object to save (ggplot, diagram, etc.)
#' @param sizes List of custom sizes. If NULL, uses global GPI_CHARTS/GPI_MAPS.
#' @param paths List of custom paths. If NULL, uses global paths.
#' @param formats Character vector of formats to save. Default c("png", "svg").
#' @param bg Background color for PNG files. Default "transparent".
#' @param inverse Logical. Also save inverse-themed versions for dark backgrounds? Default TRUE.
#' @param inverse_bg Background color for inverse plots. Default "#1a1a2e".
#' @param font_size_override Character or NULL. Override font sizes for all charts: "Standard", "Large",
#'   or "Extra Large". NULL (default) keeps existing font sizes.
#' @param verbose Logical. Print save locations? Default FALSE.
#'
#' @return Invisibly returns a list of saved file paths
#' @export
#' @importFrom ggplot2 ggsave theme element_text
#'
#' @examples
#' \dontrun{
#' library(ggplot2)
#' 
#' # Create a sample plot
#' p <- ggplot(mtcars, aes(wt, mpg)) + geom_point()
#' 
#' # Define plot information
#' plot_info <- list(
#'   type = "Chart",
#'   sheet = "fuel_efficiency"
#' )
#' 
#' # Save in multiple sizes and formats
#' IEP_SavePlots(plot_info, p)
#' 
#' # Save with custom settings
#' IEP_SavePlots(plot_info, p, formats = "png", verbose = TRUE)
#' }
IEP_SavePlots <- function(plot_info,
                         plot,
                         sizes = NULL,
                         paths = NULL,
                         formats = c("png", "svg"),
                         bg = "transparent",
                         inverse = TRUE,
                         inverse_bg = "#1a1a2e",
                         font_size_override = NULL,
                         verbose = FALSE) {

  # Validate plot_info
  if (!all(c("type", "sheet") %in% names(plot_info))) {
    stop("plot_info must contain 'type' and 'sheet' elements")
  }

  # Validate type
  valid_types <- c("Chart", "Map", "Diagram")
  if (!plot_info["type"] %in% valid_types) {
    stop("Type must be one of: ", paste(valid_types, collapse = ", "))
  }

  # Apply font size override if specified (for ggplot objects only)
 if (!is.null(font_size_override) && plot_info["type"] != "Diagram") {
    valid_sizes <- c("Standard", "Large", "Extra Large")
    if (!font_size_override %in% valid_sizes) {
      stop("font_size_override must be one of: ", paste(valid_sizes, collapse = ", "))
    }

    font_sizes <- switch(font_size_override,
      "Standard" = list(title = 13, subtitle = 9, caption = 7, axis_text = 6.5, axis_title = 7, legend = 7),
      "Large" = list(title = 16, subtitle = 11, caption = 9, axis_text = 9, axis_title = 10, legend = 9),
      "Extra Large" = list(title = 20, subtitle = 14, caption = 11, axis_text = 12, axis_title = 13, legend = 12)
    )

    plot <- plot + ggplot2::theme(
      plot.title = ggplot2::element_text(size = font_sizes$title),
      plot.subtitle = ggplot2::element_text(size = font_sizes$subtitle),
      plot.caption = ggplot2::element_text(size = font_sizes$caption),
      axis.text = ggplot2::element_text(size = font_sizes$axis_text),
      axis.title = ggplot2::element_text(size = font_sizes$axis_title),
      legend.text = ggplot2::element_text(size = font_sizes$legend)
    )
  }
  
  # Set default global variables if not provided
  if (is.null(sizes)) {
    if (!exists("GPI_CHARTS") || !exists("GPI_MAPS")) {
      # Provide default sizes if globals don't exist
      GPI_CHARTS <- list(
        small = c(width = 8.45, height = 10),
        medium = c(width = 12, height = 10),
        large = c(width = 17.6, height = 10)
      )
      GPI_MAPS <- list(
        small = c(width = 12, height = 8),
        medium = c(width = 14, height = 10),
        large = c(width = 28, height = 14)
      )
      message("Note: Using default sizes. Define GPI_CHARTS and GPI_MAPS for custom sizes.")
    }
    sizes <- if (plot_info["type"] == "Map") GPI_MAPS else GPI_CHARTS
  }
  
  # Set default paths if not provided
  if (is.null(paths)) {
    if (!exists("IMAGE_FILES") || !exists("CHART_FILES") || !exists("MAP_FILES")) {
      # Use current directory if globals don't exist
      IMAGE_FILES <- getwd()
      CHART_FILES <- getwd()
      MAP_FILES <- getwd()
      message("Note: Using current directory. Define IMAGE_FILES, CHART_FILES, and MAP_FILES for custom paths.")
    }
    paths <- list(
      png_chart = IMAGE_FILES,
      svg_chart = CHART_FILES,
      png_map = IMAGE_FILES,
      svg_map = MAP_FILES
    )
  }

  # Set powerpoint path for inverse charts (same level as images/charts)
  if (inverse) {
    if (!exists("POWERPOINT_FILES")) {
      # Derive from IMAGE_FILES - go up one level and create powerpoint folder
      POWERPOINT_FILES <- file.path(dirname(IMAGE_FILES), "powerpoint")
    }
    # Create powerpoint directory if it doesn't exist
    if (!dir.exists(POWERPOINT_FILES)) {
      dir.create(POWERPOINT_FILES, recursive = TRUE)
    }
  }

  # Set units
  if (!exists("CHART_UNIT")) {
    CHART_UNIT <- "cm"
  }

  # Track saved files
  saved_files <- character()
  
  # Create inverse plot if requested

  if (inverse && plot_info["type"] != "Diagram") {
    plot_inverse <- IEP_InvertTheme(plot, bg_color = inverse_bg)
  }

  # Process based on type
  if (plot_info["type"] == "Chart") {

    for (size_name in names(sizes)) {
      size <- sizes[[size_name]]
      file_base_name <- paste0(plot_info["sheet"], "_", size_name)

      # Save PNG if requested
      if ("png" %in% formats) {
        png_file <- file.path(paths$png_chart, paste0(file_base_name, ".png"))
        ggplot2::ggsave(png_file, plot, device = "png",
               width = size["width"], height = size["height"],
               units = CHART_UNIT, bg = bg)
        saved_files <- c(saved_files, png_file)
        if (verbose) cat("Saved:", png_file, "\n")

        # Save inverse version
        if (inverse) {
          inverse_file <- file.path(POWERPOINT_FILES, paste0(file_base_name, "_inverse.png"))
          ggplot2::ggsave(inverse_file, plot_inverse, device = "png",
                 width = size["width"], height = size["height"],
                 units = CHART_UNIT, bg = inverse_bg)
          saved_files <- c(saved_files, inverse_file)
          if (verbose) cat("Saved:", inverse_file, "\n")
        }
      }

      # Save SVG if requested
      if ("svg" %in% formats) {
        svg_file <- file.path(paths$svg_chart, paste0(file_base_name, ".svg"))
        ggplot2::ggsave(svg_file, plot, device = "svg",
               width = size["width"], height = size["height"],
               units = CHART_UNIT)
        saved_files <- c(saved_files, svg_file)
        if (verbose) cat("Saved:", svg_file, "\n")
      }
    }

  } else if (plot_info["type"] == "Map") {

    for (size_name in names(sizes)) {
      size <- sizes[[size_name]]
      file_base_name <- paste0(plot_info["sheet"], "_", size_name)

      # Save PNG if requested
      if ("png" %in% formats) {
        png_file <- file.path(paths$png_map, paste0(file_base_name, ".png"))
        ggplot2::ggsave(png_file, plot, device = "png",
               width = size["width"], height = size["height"],
               units = CHART_UNIT, bg = bg)
        saved_files <- c(saved_files, png_file)
        if (verbose) cat("Saved:", png_file, "\n")

        # Save inverse version
        if (inverse) {
          inverse_file <- file.path(POWERPOINT_FILES, paste0(file_base_name, "_inverse.png"))
          ggplot2::ggsave(inverse_file, plot_inverse, device = "png",
                 width = size["width"], height = size["height"],
                 units = CHART_UNIT, bg = inverse_bg)
          saved_files <- c(saved_files, inverse_file)
          if (verbose) cat("Saved:", inverse_file, "\n")
        }
      }

      # Save SVG if requested
      if ("svg" %in% formats) {
        svg_file <- file.path(paths$svg_map, paste0(file_base_name, ".svg"))
        ggplot2::ggsave(svg_file, plot, device = "svg",
               width = size["width"], height = size["height"],
               units = CHART_UNIT)
        saved_files <- c(saved_files, svg_file)
        if (verbose) cat("Saved:", svg_file, "\n")
      }
    }

  } else if (plot_info["type"] == "Diagram") {
    
    # Check for required packages
    if (!requireNamespace("DiagrammeRsvg", quietly = TRUE)) {
      stop("DiagrammeRsvg package is required for saving diagrams. Install with: install.packages('DiagrammeRsvg')")
    }
    if (!requireNamespace("rsvg", quietly = TRUE)) {
      stop("rsvg package is required for saving diagrams. Install with: install.packages('rsvg')")
    }
    
    for (size_name in names(sizes)) {
      file_base_name <- paste0(plot_info["sheet"], "_", size_name)
      
      # Save SVG first (required for diagram conversion)
      svg_file <- file.path(paths$svg_chart, paste0(file_base_name, ".svg"))
      svg_temp <- DiagrammeRsvg::export_svg(plot)
      readr::write_lines(svg_temp, svg_file)
      saved_files <- c(saved_files, svg_file)
      if (verbose) cat("Saved:", svg_file, "\n")
      
      # Convert to PNG if requested
      if ("png" %in% formats) {
        png_file <- file.path(paths$png_chart, paste0(file_base_name, ".png"))
        rsvg::rsvg_png(svg_file, png_file)
        saved_files <- c(saved_files, png_file)
        if (verbose) cat("Saved:", png_file, "\n")
      }
    }
  }
  
  # Summary message
  if (!verbose && length(saved_files) > 0) {
    message(sprintf("Saved %d files (%d sizes x %d formats)", 
                   length(saved_files), 
                   length(sizes), 
                   length(formats)))
  }
  
  invisible(saved_files)
}