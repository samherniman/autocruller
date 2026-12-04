ac_df <- ac_get_co2_transit()
ac_df_long <- ac_df |>
  ac_pivot_hashtags_longer()
ac_df_wide <-
  ac_df |>
  ac_pivot_hashtags_wider()

test_that("multiplication works", {
  expect_length(ac_df_long, 41)
  expect_gt(length(ac_df_wide), 50)
})
