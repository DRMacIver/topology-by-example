---
name: Polish biconnected spaces without a dispersion point
origin: literature
status: open
studies: [polish-spaces]
axioms: [vidnyanszky-coanalytic-induction]
properties: [biconnected, has-dispersion-point, discrete, has-countable-dispersion-set, completely-metrizable, separable]
combinations:
  - [biconnected, ~has-dispersion-point, ~discrete]
references:
  - source: lipham-2018
    locator: "Section 7, Question 1"
  - source: rodrigues-2026-polish-biconnected-vl
    locator: Theorem 1
---
## Statement

Can one prove in ZFC that some [biconnected](../properties/biconnected.md)
[Polish space](../properties/polish.md) with at least two points has no
[dispersion point](../properties/has-dispersion-point.md)?

## What is known

Every biconnected Polish space has a
[countable dispersion set](../theorems/polish-biconnected-implies-countable-dispersion-set.md).
The question asks whether one can ensure that no singleton suffices.
A connected space with at least two points cannot be discrete, so
requiring nondiscreteness here excludes precisely the empty space and
the singleton.

Under [coanalytic induction](../axioms/vidnyanszky-coanalytic-induction.md),
in particular under $V=L$, there is a
[Polish example](../spaces/polish-biconnected-vl/index.md).
This establishes relative consistency. The existence question without
that additional assumption remains open.
