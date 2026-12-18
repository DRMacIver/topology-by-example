---
name: 'Dispersion points in biconnected Alexandrov spaces'
kind: implication
hypotheses: [biconnected, alexandrov, at-least-four-points]
conclusion: has-dispersion-point
status: lean
lean: TopologyByExample.SmallCardinalities.alexandrov_dispersion
cross_ids:
  pi-base: [T000432]
---
## Statement

Every biconnected Alexandrov space with at least four points has a dispersion point.

## Proof

A $T_1$ Alexandrov space is discrete, since every singleton is an
intersection of open sets. Our connected space therefore fails $T_1$.
A [biconnected space failing $T_1$ without a dispersion point](not-t1-biconnected-not-dispersion-implies-finite.md)
has exactly three points, contrary to the hypothesis.
$\blacksquare$
