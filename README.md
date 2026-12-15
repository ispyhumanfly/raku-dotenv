# Dotenv

[![License: Artistic-2.0](https://img.shields.io/badge/License-Artistic%202.0-0298c3.svg)](https://opensource.org/licenses/Artistic-2.0)
![Zef Badge](https://raku.land/zef:ispyhumanfly/Env::Dotenv/badges/version)
[![CI](https://github.com/ispyhumanfly/raku-dotenv/actions/workflows/ci.yml/badge.svg)](https://github.com/ispyhumanfly/raku-dotenv/actions/workflows/ci.yml)
[![SparrowCI](https://ci.sparrowhub.io/project/gh-ispyhumanfly-raku-dotenv/badge)](https://ci.sparrowhub.io)

A shim to load environment variables from `.env` into `%*ENV` in development.
Inspired by [bkeepers/dotenv](https://github.com/bkeepers/dotenv) and
[python-dotenv](https://pypi.org/project/python-dotenv/).

## Synopsis

In your application root, create a `.env` file:

```shell
MY_SECRET_INFO="some value"
MY_API_KEY=123123oiashdam,hwejk1h23kbaamn
```

Then in your script:

```raku
use Env::Dotenv;

dotenv_load();

say %*ENV<MY_SECRET_INFO>;

my %dotenv = dotenv_values();
say %dotenv<MY_SECRET_INFO>;
```

Load a specific file, or keep existing environment values:

```raku
dotenv_load('.env.local');
dotenv_load('.env', :!override);
```

Object-oriented usage is also available:

```raku
my $dotenv = Dotenv.new;
$dotenv.load;
say $dotenv.values;
```

## CLI

Print the variables found in `.env` (or another file path):

```shell
$ dotenv
$ dotenv .env.production
```

## Installation

### Stable

```shell
zef install Env::Dotenv
```

### From source

```shell
zef install -v https://github.com/ispyhumanfly/raku-dotenv.git
```

## Publishing (maintainers)

Releases go to the zef ecosystem with [fez](https://github.com/tony-o/raku-fez), not SparrowCI.

```shell
# Cloud Agent secrets (username defaults to ispyhumanfly):
#   FEZ_PASSWORD  — preferred; script mints an auth key via fez login API
#   FEZ_KEY       — optional alternative from ~/.fez-config.json after `fez login`
tools/publish-to-fez --dry-run
tools/publish-to-fez
```
