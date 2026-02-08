#' Reload Project Variables, Functions, and Conflict Priorities
#'
#' Sources the project's \code{projectVariables.R} and \code{projectFunctions.R}
#' scripts from the \code{03_scripts} folder, then runs \code{IEP_ConflictPriorities()}
#' to reset conflict resolutions. Useful when variables or functions have been
#' modified and need to be refreshed without restarting R.
#'
#' @param base_path Character. Path to the project root. Defaults to current working directory.
#' @param conflicts Logical. Also run \code{IEP_ConflictPriorities()}? Default TRUE.
#' @param custom Named character vector passed to \code{IEP_ConflictPriorities()}.
#'   Only used when \code{conflicts = TRUE}. Default NULL (use IEP defaults).
#'
#' @return Invisibly returns a character vector of the scripts that were sourced.
#' @export
#'
#' @examples
#' \dontrun{
#' # Reload everything from project root
#' IEP_Reload()
#'
#' # Reload with custom conflict priorities
#' IEP_Reload(custom = c(map = "purrr"))
#'
#' # Reload scripts only, skip conflict priorities
#' IEP_Reload(conflicts = FALSE)
#' }
IEP_Reload <- function(base_path = getwd(), conflicts = TRUE, custom = NULL) {

  scripts_dir <- file.path(base_path, "03_scripts")

  if (!dir.exists(scripts_dir)) {
    stop("Scripts folder not found: ", scripts_dir,
         "\nEnsure base_path points to an IEP project root.")
  }

  # Scripts to source in order
  script_files <- c("projectVariables.R", "projectFunctions.R")
  sourced <- character()

  for (script in script_files) {
    script_path <- file.path(scripts_dir, script)
    if (file.exists(script_path)) {
      source(script_path, local = FALSE)
      sourced <- c(sourced, script)
      cat("[+] Sourced:", script, "\n")
    } else {
      cat("[!] Not found:", script, "\n")
    }
  }

  # Run conflict priorities
  if (conflicts) {
    IEP_ConflictPriorities(custom = custom)
  }

  cat("Reload complete.\n")
  invisible(sourced)
}
