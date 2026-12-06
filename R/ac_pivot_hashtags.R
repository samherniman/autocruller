#' Create columns for hashtags in customNotes in long format
#'
#' @param x dataframe from ac_get_co2() or its friends
#'
#' @description
#' Volunteers are allowed to submit comments along with their CO2 timeseries
#' measurements. These notes are saved in customNotes. Some volunteers use
#' hashtags to submit variable value pairs in the format '#variable: value'.
#' ac_pivot_hashtags_longer() allows users to pull these from customNotes and create
#' columns for each. This will create a dataframe in long format
#'
#'
#' @returns dataframe
#' @export
#'
#' @examples
#' \dontrun{
#' ac_df <- ac_get_co2_transit() |>
#' ac_pivot_hashtags_longer()
#'}
ac_pivot_hashtags_longer <- function(x) {
  customNotes <- val <- var <- var_val <- NULL

  x |>
    dplyr::mutate(
      var_val = customNotes |>
        stringr::str_extract_all("#.+:(.+\\.|.+)", simplify = TRUE) |>
        stringr::str_extract_all(
          "#[A-Za-z0-9\\s_/]+:\\s{0,1}[A-Za-z0-9[:punct:]]+",
          simplify = TRUE
        ) |>
        paste(sep = "|", collapse = "|")
    ) |>
    tidyr::separate_longer_delim(cols = var_val, delim = "|") |>
    tidyr::separate_wider_regex(
      cols = var_val,
      patterns = c(var = "#.*", ":", val = ".+"),
      too_few = "align_start"
    ) |>
    dplyr::mutate(
      var = var |>
        stringr::str_remove_all("#") |>
        stringr::str_trim() |>
        stringr::str_to_lower() |>
        stringr::str_replace_all(c(
          "mso" = "max seat occupancy",
          "max_seat_occupancy" = "max seat occupancy",
          "maxseatoccupancy" = "max seat occupancy",
          "a/c" = "ac",
          "windows open" = "open windows"
        )),
      val = val |> stringr::str_trim() |> stringr::str_remove("\\.$")
    )
}

#' Create columns for hashtags in customNotes in wide format
#'
#' @param x dataframe from ac_get_co2() or its friends
#'
#' @description
#' Volunteers are allowed to submit comments along with their CO2 timeseries
#' measurements. These notes are saved in customNotes. Some volunteers use
#' hashtags to submit key value pairs in the format '#key: value'.
#' ac_pivot_hashtags_wider() allows users to pull these from customNotes and create
#' columns for each. This will create a dataframe in wide format
#'
#'
#' @returns dataframe
#' @export
#'
#' @examples
#' \dontrun{
#' ac_df <- ac_get_co2_transit() |>
#' ac_pivot_hashtags_wider()
#' }
ac_pivot_hashtags_wider <- function(x) {
  val <- var <- NULL

  x |>
    ac_pivot_hashtags_longer() |>
    tidyr::pivot_wider(
      names_from = var,
      values_from = val
    )
}
