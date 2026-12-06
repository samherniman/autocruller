# Create columns for hashtags in customNotes in wide format

Volunteers are allowed to submit comments along with their CO2
timeseries measurements. These notes are saved in customNotes. Some
volunteers use hashtags to submit key value pairs in the format '#key:
value'. ac_pivot_hashtags_wider() allows users to pull these from
customNotes and create columns for each. This will create a dataframe in
wide format

## Usage

``` r
ac_pivot_hashtags_wider(x)
```

## Arguments

- x:

  dataframe from ac_get_co2() or its friends

## Value

dataframe

## Examples

``` r
if (FALSE) { # \dontrun{
ac_df <- ac_get_co2_transit() |>
ac_pivot_hashtags_wider()
} # }
```
