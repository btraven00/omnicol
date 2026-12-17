# A list rather than a vector, so that editors autocomplete `omni$`.
omni <- as.list(unlist(shades, use.names = FALSE))
names(omni) <- paste0(rep(names(shades), each = 9), seq(10, 90, by = 10))

omnicol_ramp <- function(colour) {
  colour <- match.arg(colour, names(shades))
  shades[[colour]]
}

omnicol_show <- function() {
  steps <- seq(10, 90, by = 10)
  n <- length(shades)
  old <- graphics::par(mar = c(1, 5, 2, 1))
  on.exit(graphics::par(old))
  graphics::plot(NA, xlim = c(0, 9), ylim = c(n, 0), axes = FALSE,
                 xlab = "", ylab = "", xaxs = "i", yaxs = "i")
  for (i in seq_len(n)) {
    cols <- shades[[i]]
    light <- colSums(grDevices::col2rgb(cols) * c(0.299, 0.587, 0.114)) > 130
    graphics::rect(0:8, i - 0.96, 1:9, i - 0.04, col = cols, border = NA)
    graphics::text(1:9 - 0.5, i - 0.5, paste0(names(shades)[i], steps),
                   col = ifelse(light, "black", "white"), cex = 0.75)
  }
  graphics::axis(3, at = 1:9 - 0.5, labels = steps, tick = FALSE, line = -1)
  graphics::axis(2, at = seq_len(n) - 0.5, labels = names(shades),
                 las = 1, tick = FALSE, line = -0.5)
  invisible(omni)
}
