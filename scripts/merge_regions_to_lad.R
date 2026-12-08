# Appends LAD Region as a column (RGN24CD) to thessien_a8_imd_housing dataset


library(dplyr)
library(here)


thessien_a8_imd_housing <- read.csv(here("data", "processed", "thessien_a8_imd_housing.csv"))
lad_regions <- read.csv(here("data", "raw", "Local_Authority_District_to_Region_(December_2024)_Lookup_in_EN.csv"))

# Rename "Local_Authority_District_code__2024" to LAD24CD for shortness
colnames(thessien_a8_imd_housing)[18] <- 'LAD24CD'

#  Append column RGN24NM after LAD24CD and map local authority district code
#  value to the region name it falls in
thessien_a8_imd_housing <- thessien_a8_imd_housing |>
  mutate(RGN24NM = lad_regions$RGN24NM[match(LAD24CD, lad_regions$LAD24CD)],
         .after = LAD24CD)

# Export as CSV
write.csv(thessien_a8_imd_housing,
          here("data", "processed", "thessien_a8_imd_housing_rgns.csv"),
          row.names = FALSE)

# To filter by region
# south_east <- filter(thessien_a8_imd_housing, RGN24NM == "South East")