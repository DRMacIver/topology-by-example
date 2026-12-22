---
name: Sums of Artinian spaces
kind: transfer
operator: sum
rule: iff-all
property: artinian
status: lean
lean: TopologyByExample.ArtinianSpace.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is
[Artinian](../properties/artinian.md) if and only if both summands are.

## Proof

Suppose each summand is Artinian. From a nonempty family of open sets
in the sum, retain just those having a chosen minimal trace on $X$.
From this subfamily choose a member with minimal trace on $Y$. It is
minimal in the original family, since its two traces determine it.

Conversely, both summands are [subspaces](subspace-artinian.md).
$\blacksquare$
