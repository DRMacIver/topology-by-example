---
name: A sum is collectionwise Hausdorff iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: collectionwise-hausdorff
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.sum
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
if and only if $X$ and $Y$ both are.

## Proof

*From the summands to the sum.* A closed discrete set in the sum meets
each summand in a closed discrete set. Choose disjoint open neighbourhoods
of its points inside each summand. They remain open in the sum, and sets
in distinct summands are disjoint.

*From the sum to the summands.* Each summand is closed in the sum, so a
closed discrete set in a summand is closed discrete in the sum. Intersect
its disjoint open neighbourhoods with the summand. $\blacksquare$
