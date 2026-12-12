# csvsum-pl
csvsum-pl sums numeric values in a selected column of a local comma-separated file.
## What it does
Run `perl csvsum-pl.pl <column> <file>` with a 1-based column number. The program splits each line on commas, so quoted commas are unsupported, trims surrounding whitespace, and treats every row as data without special header handling. Empty cells and nonnumeric cells are skipped, including text in a header row. It prints the sum using Perl's default numeric stringification and prints `0` when the file is empty or the selected column has no numeric values. It exits with status 0 on success, 2 for wrong arguments or a non-integer or less-than-one column, and 1 when the file cannot be read. It reads only the local file path supplied.
## Quick start
```
perl csvsum-pl.pl 2 sample.csv
```
```
60
```
The output is the sum of the numeric values in column 2 of the local `sample.csv` file.
## Tests
```
perl test_csvsum.pl
```
Core Perl modules only.
## Roadmap
Further work is tracked in [ROADMAP.md](ROADMAP.md), including an optional delimiter flag.
