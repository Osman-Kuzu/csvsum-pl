use strict;
use warnings;

sub sum_column {
    my ($column, $path) = @_;
    open my $input, '<', $path or die "csvsum-pl: cannot read '$path': $!\n";

    my $sum = 0;
    while (my $line = <$input>) {
        chomp $line;
        $line =~ s/\r\z//;
        my @fields = split /,/, $line, -1;
        next if @fields < $column;

        my $value = $fields[$column - 1];
        $value =~ s/^\s+|\s+$//g;
        next unless $value =~ /^[+-]?(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][+-]?\d+)?$/;
        $sum += 0 + $value;
    }

    close $input or die "csvsum-pl: error closing '$path': $!\n";
    return $sum;
}

sub main {
    if (@ARGV != 2 || $ARGV[0] !~ /^\d+$/ || $ARGV[0] < 1) {
        print STDERR "Usage: perl csvsum-pl.pl <column> <file>\n";
        return 2;
    }

    my ($column, $path) = @ARGV;
    my $sum = eval { sum_column($column, $path) };
    if ($@) {
        print STDERR $@;
        return 1;
    }

    print "$sum\n";
    return 0;
}

exit main() unless caller;

1;
