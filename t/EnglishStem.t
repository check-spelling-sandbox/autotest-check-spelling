#!/usr/bin/env -S perl -w -Ilib

use strict;
use warnings;
use utf8;

use Test::More;
use Encode qw/decode_utf8 encode_utf8 FB_DEFAULT/;

plan tests => 3;
use_ok('CheckSpelling::EnglishStem');

my $e_acute = 'é';
$ENV{'INPUT_UPPER_PATTERN'} = encode_utf8($e_acute);
is(CheckSpelling::EnglishStem::get_from_env_or_english_fallback('INPUT_UPPER_PATTERN'), $e_acute, 'encoded');
is(CheckSpelling::EnglishStem::get_from_env_or_english_fallback('INPUT_LOWER_PATTERN'), '[a-z]', 'fallback');

