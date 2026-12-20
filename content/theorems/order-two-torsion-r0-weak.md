---
name: Simply connected neighbourhoods and torsion in R₀ spaces of dimension at most one
kind: implication
hypotheses: [dim-at-most-one, r0, weakly-locally-simply-connected]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.TailDimension.r0_weak
---
## Statement

If an [R₀](../properties/r0.md) space $X$ of
[dimension at most one](../properties/dim-at-most-one.md) is
[weakly locally simply connected](../properties/weakly-locally-simply-connected.md),
then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Take an open neighbourhood of each point inside a simply connected
neighbourhood. Two paths in the smaller neighbourhood with common
endpoints are homotopic relative to their endpoints in the larger
neighbourhood and hence in $X$. The
[local path criterion](order-two-torsion-r0.md) applies. $\blacksquare$
