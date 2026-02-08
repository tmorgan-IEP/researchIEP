# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Package Overview

researchIEP is an R package providing standardized tools for IEP (Institute for Economics and Peace) research projects. It handles project setup, visualization theming, and Excel-based report/chartbook generation.

## Common Commands

```r
# Load package for development
devtools::load_all()

# Regenerate documentation (after modifying roxygen comments)
devtools::document()

# Run R CMD check
devtools::check()

# Build package
devtools::build()

# Install from local source
devtools::install()
```

## Architecture

### Function Groups

**Project Setup** (`IEP_ProjectSetup.R`, `IEP_LibraryLoader.R`, `IEP_EditProfile.R`):
- `IEP_ProjectSetup()` - Creates standardized folder structures ("simple" or "complex" types)
- `IEP_LibraryLoader()` - Installs/loads packages from CRAN or GitHub ("owner/repo" format)
- `IEP_EditProfile()` / `IEP_ShowProfile()` - Manage .Rprofile files
- `IEP_ConflictPriorities()` - Sets tidyverse function conflict priorities via conflicted package
- `IEP_Reload()` - Re-sources projectVariables.R, projectFunctions.R, and resets conflict priorities
- `IEP_FigureList()` - Scans 03_scripts for CHART_, MAP_, TABLE_ assignments and returns a summary data frame

**Visualization** (`IEP_ChartTheme.R`, `IEP_ScatterLabels.R`, `IEP_SavePlots.R`):
- `IEP_ChartTheme()` - Applies IEP theme to ggplot objects
- `IEP_ScatterLabels()` - Adds directional arrows/labels to scatter plots
- `IEP_SavePlots()` - Exports plots as PNG/SVG at multiple sizes

**Excel Export** (`IEP_Exports.R`):
- `IEP_Chartbook()` - Creates new Excel workbook
- `IEP_Sheet()` - Creates formatted worksheet with metadata
- `IEP_SheetData()` / `IEP_SheetImage()` - Adds data/images to sheets
- `IEP_ProjectExport()` - Main export orchestrator processing chart/table lists

### Global Variable Dependencies

Functions expect these global variables defined in the user's project:

**Typography:**
- `HEAVY_FONT`, `LIGHT_FONT` - Font family names

**Plot Sizes:**
- `GPI_CHARTS`, `GPI_MAPS` - Named vectors with width/height for chart/map sizes
- `CHART_UNIT` - Size units (default: "cm")

**Output Paths:**
- `IMAGE_FILES`, `CHART_FILES`, `MAP_FILES`, `TABLE_FILES` - Directory paths for outputs
- `IEP_USERPATH` - User project base path

**Counters (for IEP_ProjectExport):**
- `figure_count`, `table_count` - Numeric counters maintained across export calls

### Export Workflow

The chartbook export system uses a naming convention:
- Chart info stored in named vectors (e.g., `chart1` with elements: sheet, title, xtext, ytext, source, type, position)
- Plot objects prefixed with `p` (e.g., `pchart1`)
- Data frames suffixed with `.df` (e.g., `chart1.df`)

`IEP_ProjectExport()` retrieves these from the global environment by name.

## Development Notes

- All functions use roxygen2 documentation with markdown support
- Package uses `@importFrom` for explicit namespace imports
- No test suite currently exists (tests/ directory not present)
