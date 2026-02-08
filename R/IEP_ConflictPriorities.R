#' Set Package Conflict Priorities
#'
#' Sets function conflict priorities using the conflicted package, giving
#' tidyverse functions precedence over base R equivalents. Includes sensible
#' IEP defaults and accepts custom overrides.
#'
#' @param custom Named character vector of additional conflict resolutions.
#'   Names are function names, values are package names.
#'   These are applied after defaults and will override them if there are duplicates.
#'
#' @return Invisibly returns the full named vector of conflict resolutions applied.
#' @export
#'
#' @examples
#' \dontrun{
#' # Use IEP defaults
#' IEP_ConflictPriorities()
#'
#' # Add project-specific overrides
#' IEP_ConflictPriorities(custom = c(map = "purrr", count = "dplyr"))
#' }
IEP_ConflictPriorities <- function(custom = NULL) {

  # Check if conflicted is available
  if (!requireNamespace("conflicted", quietly = TRUE)) {
    message("Installing 'conflicted' package...")
    utils::install.packages("conflicted", quiet = TRUE)
  }

  # IEP default priorities: tidyverse over base R
  defaults <- c(
    filter = "dplyr",
    select = "dplyr",
    lag    = "dplyr",
    first  = "dplyr"
  )

  # Merge custom overrides (custom wins on duplicates)
  if (!is.null(custom)) {
    if (!is.character(custom) || is.null(names(custom))) {
      stop("custom must be a named character vector, e.g. c(map = \"purrr\")")
    }
    defaults[names(custom)] <- custom
  }

  priorities <- defaults

  # Apply each conflict preference
  for (func_name in names(priorities)) {
    conflicted::conflict_prefer(func_name, priorities[[func_name]])
  }

  cat("Conflict priorities set for:", paste(names(priorities), collapse = ", "), "\n")

  invisible(priorities)
}
