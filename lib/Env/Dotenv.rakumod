use v6.d;

unit module Env::Dotenv;

#| Parse a single .env line into a Pair, or Empty when the line should be ignored.
sub parse-dotenv-line(Str $line) {
    my $trimmed = $line.trim;
    return Empty if $trimmed eq '' || $trimmed.starts-with('#');

    $trimmed .= subst(/^ 'export' \s+ /, '');
    return Empty unless $trimmed.contains('=');

    my ($key, $value) = $trimmed.split('=', 2);
    $key .= trim;
    return Empty unless $key.chars;

    $value = ($value // '').trim;
    if $value ~~ /^ $<q>=['"' | "'"] (.*) $<q> $/ {
        $value = ~$0;
    }
    else {
        $value .= subst(/\s+ '#' .* $/, '');
    }

    return $key => $value;
}

#| Read key/value pairs from a .env file without mutating %*ENV.
sub read-dotenv(IO() $path = '.env') {
    my %env;
    return %env unless $path.e && $path.f;

    for $path.lines -> $line {
        with parse-dotenv-line($line) -> $pair {
            %env{$pair.key} = $pair.value;
        }
    }

    return %env;
}

#| Load variables from a .env file into %*ENV.
#| Existing keys are overwritten unless :!override is passed.
sub dotenv_load(
    IO() $path = '.env',
    Bool :$override = True,
) is export(:DEFAULT, :load) {
    my %parsed = read-dotenv($path);

    for %parsed.kv -> $key, $value {
        next if !$override && (%*ENV{$key}:exists);
        %*ENV{$key} = $value;
    }

    return %parsed;
}

#| Return the variables found in a .env file as a Hash.
sub dotenv_values(IO() $path = '.env') is export(:DEFAULT, :values) {
    return read-dotenv($path);
}

class Dotenv is export(:DEFAULT, :oop) {
    has IO() $.path = '.env';
    has Bool $.override = True;

    method load {
        return dotenv_load($.path, :override($.override));
    }

    method values {
        return dotenv_values($.path);
    }
}
