# Vorschau der gemessenen Testfarben für die README.
library(ggplot2)
x <- read.csv("daten/reflexion/spektren.csv", fileEncoding = "UTF-8")
hues <- c("Y", "G", "R", "B")
labels <- c("Gelb   /   Y", "Grün   /   G", "Rot   /   R", "Blau   /   B")
colours <- c(Y = "#B57B00", G = "#007C61", R = "#C63C36", B = "#195EB0")
f <- do.call(rbind, lapply(hues, function(h) {
  d <- x[x$code %in% c(h, paste0(h, "5"), "W"), ]
  d$hue <- factor(h, levels = hues, labels = labels)
  d$series <- factor(ifelse(d$code == h, "rein",
                            ifelse(d$code == "W", "weiss", "mischung")),
                     levels = c("rein", "mischung", "weiss"))
  d$colour <- ifelse(d$code == "W", "#74818E", colours[h])
  d
}))
stopifnot(nrow(f) == 4L * 3L * 41L)
p <- ggplot(f, aes(wavelength_nm, reflectance_pct, group = series,
                   colour = I(colour), linetype = series)) +
  facet_wrap(~hue, nrow = 1) +
  geom_line(linewidth = 0.87) +
  geom_point(data = subset(f, series == "rein"), size = 1.05, show.legend = FALSE) +
  scale_linetype_manual(NULL, values = c("solid", "42", "22"),
                        labels = c("unvermischt", "Farbe zu Weiß 1:5", "Weiß (W)")) +
  scale_x_continuous(breaks = c(380, 580, 780), expand = expansion(mult = .045)) +
  scale_y_continuous(breaks = seq(0, 100, 25), limits = c(0, 100),
                     expand = expansion(mult = .02)) +
  labs(x = "Wellenlänge (nm)", y = "Reflexionsgrad (%)") +
  theme_minimal(base_size = 13, base_family = "Arial") +
  theme(panel.grid.minor = element_blank(), panel.grid.major.x = element_blank(),
        panel.grid.major.y = element_line(colour = "#DCE4E7", linewidth = 0.36),
        strip.text = element_text(hjust = 0, face = "bold", size = 14, colour = "#182F3A"),
        text = element_text(colour = "#1A3540"), axis.text = element_text(colour = "#415761"),
        panel.spacing = grid::unit(1.75, "lines"), legend.position = "bottom",
        legend.key.width = grid::unit(2.7, "lines"), legend.box.margin = margin(t = -6),
        plot.margin = margin(15, 22, 1, 14), plot.background = element_rect(fill = "white", colour = NA))
ragg::agg_png("dokumente/projektarbeit/testfarben.png", width = 2240, height = 755, res = 190)
print(p)
invisible(dev.off())
