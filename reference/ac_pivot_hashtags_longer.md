# Create columns for hashtags in customNotes in long format

Volunteers are allowed to submit comments along with their CO2
timeseries measurements. These notes are saved in customNotes. Some
volunteers use hashtags to submit variable value pairs in the format
'#variable: value'. ac_pivot_hashtags_longer() allows users to pull
these from customNotes and create columns for each. This will create a
dataframe in long format

## Usage

``` r
ac_pivot_hashtags_longer(x)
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
ac_pivot_hashtags_longer()
} # }
```
