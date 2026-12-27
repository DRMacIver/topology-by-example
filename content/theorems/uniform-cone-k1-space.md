---
name: "Compact subspace tests on uniform-height cones"
kind: transfer
operator: uniform-cone
rule: iff-all
property: k1-space
status: lean
lean: TopologyByExample.UniformCone.compactlyCoherent_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) on $X$ is a
[$k_1$-space](../properties/k1-space.md) exactly when $X$ is.

## Proof

*From the base to the cone.* Suppose $X$ is a $k_1$-space and
$U$ is relatively open on every compact subspace of the cone.
The positive cylinder $X\times(0,1]$ is a $k_1$-space by the
[locally compact factor theorem](product-locally-compact-k1-space.md),
so $U$ is open there. If the apex belongs to $U$ but no uniform
strip lies in $U$, take points outside $U$ with heights tending to
zero. They converge to the apex and together with it form a compact
subspace, contradicting relative openness.

*From the cone to the base.* The height-one copy is closed. A subset
of it closed on all its compact subspaces is closed on every compact
subspace of the cone, by intersecting that compact subspace with
the copy. Hence the subset is closed if the cone is a $k_1$-space. $\blacksquare$
