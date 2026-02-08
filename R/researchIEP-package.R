#' researchIEP: Research Tools for the Institute for Economics and Peace
#'
#' The researchIEP package provides standardized tools and functions
#' for IEP research projects, including project setup, data processing,
#' and visualization utilities.
#'
#' @section Main Functions:
#' \itemize{
#'   \item \code{\link{IEP_ProjectSetup}}: Create standardized project structure
#'   \item \code{\link{IEP_LibraryLoader}}: Load multiple packages efficiently  
#'   \item \code{\link{IEP_ChartTheme}}: Apply IEP chart styling
#'   \item \code{\link{IEP_EditProfile}}: Edit or create R profile configuration
#'   \item \code{\link{IEP_ShowProfile}}: Display current R profile settings
#'   \item \code{\link{IEP_ScatterLabels}}: Add directional labels to scatter plots
#'   \item \code{\link{IEP_SavePlots}}: Save plots in multiple formats and sizes
#'   \item \code{\link{IEP_Chartbook}}: Create Excel chartbook
#'   \item \code{\link{IEP_Sheet}}: Create formatted sheet in chartbook
#'   \item \code{\link{IEP_SheetData}}: Add data to chartbook sheet
#'   \item \code{\link{IEP_SheetImage}}: Add chart image to worksheet
#'   \item \code{\link{IEP_ProjectExport}}: Export project charts and tables
#'   \item \code{\link{IEP_ProjectStyle}}: Copy CLAUDE.md to project
#'   \item \code{\link{IEP_InvertTheme}}: Invert chart theme for dark backgrounds
#' }
#'
#' @section Project Setup Functions:
#' \itemize{
#'   \item \code{\link{IEP_ProjectSetup}}: Create standardized project folder structure
#'   \item \code{\link{IEP_EditProfile}}: Edit or create R profile configuration
#'   \item \code{\link{IEP_ShowProfile}}: Display current R profile settings
#'   \item \code{\link{IEP_LibraryLoader}}: Load and install multiple packages efficiently
#'   \item \code{\link{IEP_ConflictPriorities}}: Set tidyverse function conflict priorities
#'   \item \code{\link{IEP_Reload}}: Reload project variables, functions, and conflict priorities
#'   \item \code{\link{IEP_FigureList}}: List all chart, map, and table definitions in a project
#'   \item \code{\link{IEP_ProjectStyle}}: Copy CLAUDE.md to project
#' }
#'
#' @section Visualization Functions:
#' \itemize{
#'   \item \code{\link{IEP_ChartTheme}}: Apply standardized IEP chart styling
#'   \item \code{\link{IEP_ScatterLabels}}: Add directional labels to scatter plots
#'   \item \code{\link{IEP_SavePlots}}: Save plots in multiple formats and sizes
#'   \item \code{\link{IEP_InvertTheme}}: Invert chart theme for dark backgrounds
#' }
#'
#' @section Export Functions:
#' \itemize{
#'   \item \code{\link{IEP_Chartbook}}: Create Excel chartbook
#'   \item \code{\link{IEP_Sheet}}: Create formatted sheet in chartbook  
#'   \item \code{\link{IEP_SheetData}}: Add data to chartbook sheet
#'   \item \code{\link{IEP_SheetImage}}: Add chart image to worksheet
#'   \item \code{\link{IEP_ProjectExport}}: Export project charts and tables
#' }
#'
#' @section Getting Started:
#' To create a new project with IEP structure:
#' \preformatted{
#' library(researchIEP)
#' IEP_ProjectSetup("path/to/project", type = "simple")
#' }
#'
#' To set up your R environment:
#' \preformatted{
#' IEP_EditProfile()  # Edit your .Rprofile
#' IEP_LibraryLoader(tidyverse, ggplot2, scales)  # Load packages
#' }
#'
#' @keywords internal
"_PACKAGE"

# Declare global variables used by package functions
# These are expected to be defined in user's project environment
utils::globalVariables(c(
 "HEAVY_FONT", "LIGHT_FONT",
 "GPI_CHARTS", "GPI_MAPS",
 "IMAGE_FILES", "CHART_FILES", "MAP_FILES", "TABLE_FILES", "POWERPOINT_FILES",
 "CHART_UNIT", "IEP_USERPATH",
 "figure_count", "table_count"
))