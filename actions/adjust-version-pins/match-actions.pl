#!/usr/bin/env perl

$/="\0";

sub check_file {
  my ($dir, $action) = @_;
  my $file = "$dir/$action";
  print "$file\0" if -e $file;
}

my $path_re = $ENV{PATH_RE} || '.';
while (<>) {
  chomp;
  next unless /$path_re/;
  check_file($_, 'action.yml');
  check_file($_, 'action.yaml');
}
