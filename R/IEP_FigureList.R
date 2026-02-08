#' List All Chart, Map, and Table Definitions in a Project
#'
#' Scans R scripts in the \code{03_scripts} folder for variable assignments
#' matching \code{CHART_}, \code{MAP_}, or \code{TABLE_} prefixes and returns
#' a data frame summarising each definition.
#'
#' @param base_path Character. Path to the project root. Defaults to current working directory.
#'
#' @return A data frame with columns:
#'   \describe{
#'     \item{name}{Variable name (e.g., \code{CHART_scatter})}
#'     \item{type}{Prefix type: \code{"CHART"}, \code{"MAP"}, or \code{"TABLE"}}
#'     \item{script}{Filename where the assignment was found}
#'     \item{line}{Line number of the assignment}
#'   }
#' @export
#'
#' @examples
#' \dontrun{
#' # List all figures in the current project
#' IEP_FigureList()
#'
#' # List figures in a specific project
#' IEP_FigureList("~/Projects/GPI_2025")
#' }
IEP_FigureList <- function(base_path = getwd()) {

  scripts_dir <- file.path(base_path, "03_scripts")

  if (!dir.exists(scripts_dir)) {
    stop("Scripts folder not found: ", scripts_dir,
         "\nEnsure base_path points to an IEP project root.")
  }

  # Find all .R files recursively in 03_scripts
  r_files <- list.files(scripts_dir, pattern = "\\.R$", recursive = TRUE,
                        full.names = TRUE, ignore.case = TRUE)

  if (length(r_files) == 0) {
    message("No R scripts found in ", scripts_dir)
    return(data.frame(name = character(), type = character(),
                      script = character(), line = integer(),
                      stringsAsFactors = FALSE))
  }

  # Pattern: CHART_, MAP_, or TABLE_ on the left side of <- or =
  pattern <- "^\\s*(CHART_|MAP_|TABLE_)[A-Za-z0-9_.]+\\s*(<-|=)"

  results <- list()

  for (filepath in r_files) {
    lines <- readLines(filepath, warn = FALSE)
    matches <- grep(pattern, lines)

    if (length(matches) > 0) {
      for (line_num in matches) {
        # Extract the variable name
        var_name <- sub("^\\s*([A-Za-z0-9_.]+)\\s*(<-|=).*", "\\1", lines[line_num])

        # Determine type from prefix
        type <- sub("_.*", "", var_name)

        results[[length(results) + 1]] <- data.frame(
          name = var_name,
          type = type,
          script = basename(filepath),
          line = line_num,
          stringsAsFactors = FALSE
        )
      }
    }
  }

  if (length(results) == 0) {
    message("No CHART_, MAP_, or TABLE_ assignments found in ", scripts_dir)
    return(data.frame(name = character(), type = character(),
                      script = character(), line = integer(),
                      stringsAsFactors = FALSE))
  }

  df <- do.call(rbind, results)
  rownames(df) <- NULL

  # Sort by script then line number
  df <- df[order(df$script, df$line), ]

  cat(sprintf("Found %d figures: %d charts, %d maps, %d tables\n",
              nrow(df),
              sum(df$type == "CHART"),
              sum(df$type == "MAP"),
              sum(df$type == "TABLE")))

  df
}
