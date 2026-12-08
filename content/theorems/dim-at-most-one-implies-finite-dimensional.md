---
name: Spaces of dimension at most one are finite-dimensional
kind: implication
hypotheses:
- dim-at-most-one
conclusion: finite-dimensional
status: lean
lean: TopologyByExample.PolishSpaces.dimAtMostOne_finiteDimensional
---
## Statement

Every space of [dimension at most one](../properties/dim-at-most-one.md) is [finite-dimensional](../properties/finite-dimensional.md).

## Proof

Covering dimension at most $1$ directly witnesses finite covering dimension with $n = 1$. $\blacksquare$
