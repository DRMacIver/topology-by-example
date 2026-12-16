---
name: Locally path connected GO-spaces are locally simply connected
kind: implication
hypotheses: [go-space, locally-path-connected]
conclusion: locally-simply-connected
status: lean
lean: TopologyByExample.LocalHomotopy.localSimple_of_go
---
## Statement

Every [locally path connected](../properties/locally-path-connected.md)
[GO-space](../properties/go-space.md) is
[locally simply connected](../properties/locally-simply-connected.md).

## Proof

There is a basis of path-connected open sets. Each of these is again a
GO-space, since intersecting a convex neighbourhood with a subset
preserves convexity in the restricted order. Its fundamental groups
are [finite](go-space-implies-finite-fundamental-group.md) and
[torsion-free](go-space-implies-torsion-free-fundamental-group.md),
hence trivial. $\blacksquare$
