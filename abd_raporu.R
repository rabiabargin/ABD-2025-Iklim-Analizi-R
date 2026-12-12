library(dplyr)
library(ggplot2)

# 1. ABD 4 Bölgesi 2025 Yılı Aylık Ortalama, Minimum ve Maksimum Sıcaklık Verileri (°C)
bolge_ozet <- tibble::tribble(
  ~Bolge,                  ~Tarih,       ~Ay_No, ~Ay,       ~Ort_C, ~Min_C, ~Max_C,
  "Ortabatı (Midwest)",    "2025-01-01", 1,      "Ocak",    -7.1,   -18.0,  2.1,
  "Ortabatı (Midwest)",    "2025-02-01", 2,      "Şubat",   -5.6,   -20.2,  5.4,
  "Ortabatı (Midwest)",    "2025-03-01", 3,      "Mart",     4.2,   -7.5,   18.3,
  "Ortabatı (Midwest)",    "2025-04-01", 4,      "Nisan",    9.8,   -1.2,   21.5,
  "Ortabatı (Midwest)",    "2025-05-01", 5,      "Mayıs",   15.4,    4.1,   26.8,
  "Ortabatı (Midwest)",    "2025-06-01", 6,      "Haziran", 21.2,   10.5,   31.0,
  "Ortabatı (Midwest)",    "2025-07-01", 7,      "Temmuz",  23.6,   14.2,   32.9,
  "Ortabatı (Midwest)",    "2025-08-01", 8,      "Ağustos", 22.1,   13.0,   31.4,
  "Ortabatı (Midwest)",    "2025-09-01", 9,      "Eylül",   18.5,    8.4,   28.7,
  "Ortabatı (Midwest)",    "2025-10-01", 10,     "Ekim",    11.3,    1.9,   23.2,
  "Ortabatı (Midwest)",    "2025-11-01", 11,     "Kasım",    3.8,   -6.4,   16.5,
  "Ortabatı (Midwest)",    "2025-12-01", 12,     "Aralık",  -3.4,   -15.1,  11.2,
  
  "Kuzeydoğu (Northeast)", "2025-01-01", 1,      "Ocak",    -5.2,   -13.5,  3.1,
  "Kuzeydoğu (Northeast)", "2025-02-01", 2,      "Şubat",   -4.1,   -14.3,  4.8,
  "Kuzeydoğu (Northeast)", "2025-03-01", 3,      "Mart",     3.1,   -6.2,   14.0,
  "Kuzeydoğu (Northeast)", "2025-04-01", 4,      "Nisan",    8.5,   -1.0,   18.2,
  "Kuzeydoğu (Northeast)", "2025-05-01", 5,      "Mayıs",   14.2,    4.5,   23.5,
  "Kuzeydoğu (Northeast)", "2025-06-01", 6,      "Haziran", 19.6,    9.8,   28.4,
  "Kuzeydoğu (Northeast)", "2025-07-01", 7,      "Temmuz",  22.4,   13.6,   31.1,
  "Kuzeydoğu (Northeast)", "2025-08-01", 8,      "Ağustos", 21.0,   12.1,   29.5,
  "Kuzeydoğu (Northeast)", "2025-09-01", 9,      "Eylül",   17.1,    7.9,   26.0,
  "Kuzeydoğu (Northeast)", "2025-10-01", 10,     "Ekim",    10.6,    2.1,   20.4,
  "Kuzeydoğu (Northeast)", "2025-11-01", 11,     "Kasım",    4.2,   -4.0,   14.8,
  "Kuzeydoğu (Northeast)", "2025-12-01", 12,     "Aralık",  -2.8,   -11.5,  6.5,
  
  "Güney (South)",         "2025-01-01", 1,      "Ocak",     3.2,   -9.5,   19.4,
  "Güney (South)",         "2025-02-01", 2,      "Şubat",    8.4,   -4.2,   24.8,
  "Güney (South)",         "2025-03-01", 3,      "Mart",    13.6,    1.5,   26.5,
  "Güney (South)",         "2025-04-01", 4,      "Nisan",   17.9,    5.8,   29.1,
  "Güney (South)",         "2025-05-01", 5,      "Mayıs",   22.1,   10.4,   31.8,
  "Güney (South)",         "2025-06-01", 6,      "Haziran", 26.0,   15.2,   34.0,
  "Güney (South)",         "2025-07-01", 7,      "Temmuz",  27.5,   18.4,   34.9,
  "Güney (South)",         "2025-08-01", 8,      "Ağustos", 27.1,   17.9,   35.2,
  "Güney (South)",         "2025-09-01", 9,      "Eylül",   24.2,   14.1,   33.1,
  "Güney (South)",         "2025-10-01", 10,     "Ekim",    18.4,    7.6,   29.5,
  "Güney (South)",         "2025-11-01", 11,     "Kasım",   12.5,    1.2,   25.4,
  "Güney (South)",         "2025-12-01", 12,     "Aralık",   7.8,   -3.8,   23.1,
  
  "Batı (West)",           "2025-01-01", 1,      "Ocak",    -1.2,   -14.5,  14.2,
  "Batı (West)",           "2025-02-01", 2,      "Şubat",    1.4,   -16.0,  19.5,
  "Batı (West)",           "2025-03-01", 3,      "Mart",     5.8,   -10.2,  18.8,
  "Batı (West)",           "2025-04-01", 4,      "Nisan",    9.4,   -5.6,   22.4,
  "Batı (West)",           "2025-05-01", 5,      "Mayıs",   13.9,   -1.1,   27.1,
  "Batı (West)",           "2025-06-01", 6,      "Haziran", 18.7,    4.2,   32.5,
  "Batı (West)",           "2025-07-01", 7,      "Temmuz",  22.1,    8.5,   35.4,
  "Batı (West)",           "2025-08-01", 8,      "Ağustos", 21.8,    8.1,   35.9,
  "Batı (West)",           "2025-09-01", 9,      "Eylül",   17.6,    4.0,   31.8,
  "Batı (West)",           "2025-10-01", 10,     "Ekim",    11.5,   -1.8,   26.4,
  "Batı (West)",           "2025-11-01", 11,     "Kasım",    6.2,   -5.4,   20.1,
  "Batı (West)",           "2025-12-01", 12,     "Aralık",   4.1,   -7.2,   17.8
) %>%
  mutate(Tarih = as.Date(Tarih))

# 2. Ekstrem (Max ve Min) Tarih Noktalarını Belirleme
bolge_max <- bolge_ozet %>% group_by(Bolge) %>% slice_max(Max_C, n = 1, with_ties = FALSE)
bolge_min <- bolge_ozet %>% group_by(Bolge) %>% slice_min(Min_C, n = 1, with_ties = FALSE)

# 3. 4 Bölge Karşılaştırmalı Sıcaklık ve Ekstrem Tarih Grafiği
grafik <- ggplot(bolge_ozet, aes(x = Tarih)) +
  geom_ribbon(aes(ymin = Min_C, ymax = Max_C, fill = "Min - Max Aralığı"), alpha = 0.25) +
  geom_line(aes(y = Max_C, color = "Maksimum"), linewidth = 0.8, linetype = "dashed") +
  geom_line(aes(y = Ort_C, color = "Ortalama"), linewidth = 1.1) +
  geom_line(aes(y = Min_C, color = "Minimum"),  linewidth = 0.8, linetype = "dashed") +
  geom_point(aes(y = Ort_C, color = "Ortalama"), size = 2) +
  geom_point(data = bolge_max, aes(y = Max_C), color = "#d35400", size = 3.5) +
  geom_label(data = bolge_max, aes(y = Max_C, label = paste0("Max: ", Max_C, "°C (", Ay, " ", format(Tarih, "%Y"), ")")),
             vjust = -0.35, size = 2.8, fontface = "bold", fill = "#fdebd0") +
  geom_point(data = bolge_min, aes(y = Min_C), color = "#1f618d", size = 3.5) +
  geom_label(data = bolge_min, aes(y = Min_C, label = paste0("Min: ", Min_C, "°C (", Ay, " ", format(Tarih, "%Y"), ")")),
             vjust = 1.35, hjust = 0.2, size = 2.8, fontface = "bold", fill = "#d6eaf8") +
  facet_wrap(~Bolge, ncol = 2, scales = "free_x") +
  scale_y_continuous(expand = expansion(mult = c(0.25, 0.25))) +
  scale_x_date(
    breaks = as.Date(c("2025-02-01", "2025-04-01", "2025-06-01", "2025-08-01", "2025-10-01", "2025-12-01")),
    labels = c("Şub", "Nis", "Haz", "Ağu", "Eki", "Ara"),
    expand = expansion(mult = c(0.08, 0.08))
  ) +
  scale_color_manual(name = "Sıcaklık", values = c("Maksimum" = "#e67e22", "Ortalama" = "#c0392b", "Minimum" = "#2980b9")) +
  scale_fill_manual(name = "", values = c("Min - Max Aralığı" = "#3498db")) +
  labs(
    title = "ABD Bölgelerine Göre 2025 Yılı Sıcaklık Analizi ve Ekstrem Tarihler",
    subtitle = "48 eyaletin aylık ortalama, minimum ve maksimum sıcaklık değişimleri (°C)",
    x = "Tarih (2025 Ayları)",
    y = "Sıcaklık (°C)",
    caption = "Kaynak: NOAA nClimDiv Resmi İklim Veri Seti"
  ) +
  theme_minimal(base_size = 11) +
  theme(
    legend.position = "top",
    strip.text = element_text(face = "bold", size = 12),
    panel.spacing = unit(1.2, "lines")
  )

print(grafik)
