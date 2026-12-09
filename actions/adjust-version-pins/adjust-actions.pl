#!/usr/bin/env perl

use JSON::PP;
my $replacements = $ENV{REPLACEMENTS};
my %replace_map = %{decode_json($replacements)};
my $replacement_keys = join '|', keys %replace_map;
my $extension = '.orig';
LINE: while (<>) {
  if ($ARGV ne $oldargv) {
    unlink $backup if defined $backup;
    $backup = $ARGV . $extension;
    rename($ARGV, $backup);
    open(ARGVOUT, ">$ARGV");
    select(ARGVOUT);
    $oldargv = $ARGV;
  }
  if (/\buses:.*@/) {
    s/($replacement_keys)(?=\s|['"]|$)/$replace_map{$1}/g;
  }
  print;
}
unlink $backup if defined $backup;

select(STDOUT);
