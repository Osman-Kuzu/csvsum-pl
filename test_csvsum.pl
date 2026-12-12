use strict;
use warnings;
use Test::More tests => 6;
use File::Temp qw(tempfile);
use FindBin qw($Bin);

require "$Bin/csvsum-pl.pl";

sub write_csv {
    my ($contents) = @_;
    my ($fh, $path) = tempfile();
    print {$fh} $contents;
    close $fh or die "close failed: $!";
    return $path;
}

my $basic = write_csv("name,score\nana,10\nbob,20\ncy,30\n");
is(sum_column(2, $basic), 60, 'sums a basic numeric column');

my $signed = write_csv("-2.5\n4\n-1.5\n");
is(sum_column(1, $signed), 0, 'handles negative and decimal values');

my $malformed = write_csv("1,10\n2,nope\n3,\n4, 5.5 \n");
is(sum_column(2, $malformed), 15.5, 'skips malformed and empty cells and trims whitespace');

my $empty = write_csv('');
is(sum_column(1, $empty), 0, 'returns zero for an empty file');

my $short_rows = write_csv("1\n2\n3\n");
is(sum_column(2, $short_rows), 0, 'returns zero when rows are short of the requested column');

my $header = write_csv("label,total\nitem,7\n");
is(sum_column(2, $header), 7, 'does not treat a header row specially');
