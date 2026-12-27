---
name: 'Nowhere dense sets'
order: 11
status: lean
lean: TopologyByExample.ThinDeletion.nowhere_iff
references:
  - source: njastad-1965-nearly-open
    locator: 'Proposition 5, p. 964'
    note: 'The nowhere dense sets of an α-class.'
---
## Statement

A set is nowhere dense in $X_\kappa$ if and only if it is nowhere
dense in $X$.

## Proof

In either topology the condition means that every nonempty open
set contains a nonempty open subset missing the given set.

*From $X$ to the refinement.* First take an
[original open piece](density.md) inside the given refined open
set. Shrink it further in $X$ to miss the set.

*From the refinement to $X$.* Given an original open set,
first shrink in the refinement to miss the set. Then take
an original open piece. $\blacksquare$
