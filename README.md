# stack_balanced

A Stata command for stacked difference-in-differences estimation (staggered
treatment adoption), with an optional `balanced` restriction requiring every
treatment and control unit to appear at least once in both the pre- and
post-event period of its cohort stack.

## Installation

```stata
net from https://raw.githubusercontent.com/<github-username>/<repo-name>/main/
net install stack_balanced
help stack_balanced
```

Replace `<github-username>/<repo-name>` with your actual GitHub path. If these
files live in a subfolder of the repo instead of the root, append that
subfolder to the URL, e.g. `.../main/package/`.

## Repository contents

| File                    | Purpose                                             |
|-------------------------|------------------------------------------------------|
| `stata.toc`             | table of contents read by `net from`                 |
| `stack_balanced.pkg`    | package descriptor read by `net install`              |
| `stack_balanced.ado`    | the command itself                                    |
| `stack_balanced.sthlp`  | help file (`help stack_balanced`)                     |

## Requirements

- Stata 15+
- [`reghdfe`](https://github.com/sergiocorreia/reghdfe) (default estimator), or
  [`ppmlhdfe`](https://github.com/sergiocorreia/ppmlhdfe) if using the `poisson` option

## Usage

```stata
xtset id year
stack_balanced y x1 x2, treatment(d) group(id) window(-3 3) balanced
```

## Updating the package later

Bump the version line at the top of `stack_balanced.ado` and the
`Distribution-Date` in `stack_balanced.pkg`, then commit. Users update via:

```stata
adoupdate stack_balanced, update
```
