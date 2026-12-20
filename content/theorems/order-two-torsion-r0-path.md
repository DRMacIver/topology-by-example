---
name: Local path connectedness and torsion in R₀ spaces of dimension at most one
kind: implication
hypotheses: [dim-at-most-one, r0, locally-path-connected, semilocally-simply-connected]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.TailDimension.r0_path
---
## Statement

If an [R₀](../properties/r0.md) space $X$ of
[dimension at most one](../properties/dim-at-most-one.md) is
[locally path connected](../properties/locally-path-connected.md) and
[semilocally simply connected](../properties/semilocally-simply-connected.md),
then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

For each $x\in X$ choose a path connected open neighbourhood $U$ inside
a neighbourhood in which loops based at $x$ contract in $X$.
A path in $U$ from $x$ to $y$ conjugates any loop in $U$ based at $y$
to one based at $x$, so all loops in $U$ contract in $X$.
Following one path by the reverse of another shows that paths in $U$
with common endpoints are homotopic in $X$ relative to their endpoints.
Apply the [local path criterion](order-two-torsion-r0.md). $\blacksquare$
