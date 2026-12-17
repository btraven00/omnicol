# Order chosen so that the first n colours stay as distinct as possible under
# normal and colour-blind vision, with the faint yellow last.
scale_order <- c("blue", "orange", "green", "teal", "purple",
                 "lavender", "red", "olive", "pink", "yellow")

scale_values <- function() {
  if (!requireNamespace("ggplot2", quietly = TRUE)) {
    stop("Please install 'ggplot2' to use the omnicol scales.", call. = FALSE)
  }
  unlist(omni[paste0(scale_order, "50")], use.names = FALSE)
}

scale_fill_omnicol <- function(...) {
  ggplot2::scale_fill_manual(..., values = scale_values())
}

scale_colour_omnicol <- function(...) {
  ggplot2::scale_colour_manual(..., values = scale_values())
}

scale_color_omnicol <- scale_colour_omnicol
