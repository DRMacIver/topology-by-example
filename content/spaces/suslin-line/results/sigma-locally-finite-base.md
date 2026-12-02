---
name: No sigma-locally finite base
status: lean
lean: TopologyByExample.SuslinLine.not_sigmaLocallyFiniteBase
axioms:
- binary-souslin-tree
---
## Statement

The space $S$ has no sigma-locally finite base.

## Proof

In a space satisfying the countable chain condition, a sigma-locally finite
base gives a countable base. A countable base would make $S$ separable, a
contradiction. $\blacksquare$
