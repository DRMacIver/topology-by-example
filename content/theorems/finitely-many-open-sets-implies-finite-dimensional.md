---
name: Spaces with finitely many open sets are finite-dimensional
kind: implication
hypotheses: [finitely-many-open-sets]
conclusion: finite-dimensional
status: lean
lean: TopologyByExample.FiniteOpens.finiteDimensional
---
## Statement

Every space with [finitely many open sets](../properties/finitely-many-open-sets.md)
is [finite-dimensional](../properties/finite-dimensional.md).

## Proof

For a finite open cover retain one occurrence of each distinct open
set and replace its other occurrences by the empty set. This gives an
open shrinking which still covers the space. The number of its members
containing a given point is bounded by the number of open sets in the
space, independently of the original cover. $\blacksquare$
