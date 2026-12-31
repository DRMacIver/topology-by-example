---
name: Čech-complete spaces smaller than the continuum are scattered
kind: implication
hypotheses: [cech-complete, cardinality-less-than-c]
conclusion: scattered
status: lean
lean: TopologyByExample.CechCompleteSpace.scattered_of_small
---
## Statement

Every [Čech-complete](../properties/cech-complete.md) space of
[cardinality less than the continuum](../properties/cardinality-less-than-c.md)
is [scattered](../properties/scattered.md).

## Proof

Every compact subspace is Hausdorff and still smaller than the
continuum. It is therefore
[scattered](compact-t2-not-scattered-implies-not-card-lt-c.md).
In a Čech-complete space
[this suffices](cech-complete-scattered-compact-subspaces.md).
$\blacksquare$
