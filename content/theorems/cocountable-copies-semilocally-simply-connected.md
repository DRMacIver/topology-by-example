---
name: Semilocal simple connectivity of cocountable copies
kind: transfer
operator: cocountable-copies
clauses:
  - [~result.semilocally-simply-connected, arg1.finite-fundamental-group]
  - [~result.semilocally-simply-connected, arg1.torsion-free-fundamental-group]
  - [~arg1.finite-fundamental-group, ~arg1.torsion-free-fundamental-group, result.semilocally-simply-connected]
lean_proof: "⟨fun h ↦ (TopologyByExample.CocountableCopies.semi_iff.mp h).1, fun h ↦ (TopologyByExample.CocountableCopies.semi_iff.mp h).2, fun h g ↦ TopologyByExample.CocountableCopies.semi_iff.mpr ⟨h, g⟩⟩"
status: lean
lean: TopologyByExample.CocountableCopies.semi_iff
---
## Statement

The space $E(X)$ of [cocountable copies](../operators/cocountable-copies.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md)
if and only if every fundamental group of $X$ is trivial, equivalently
both [finite](../properties/finite-fundamental-group.md) and
[torsion-free](../properties/torsion-free-fundamental-group.md).

## Proof

Every neighbourhood of $c(x)$ contains a whole outer copy. Given a loop
in $X$ based at $x$, follow it in this copy, changing just its endpoints
to $c(x)$. This is continuous since every open set containing $c(x)$
contains the corresponding outer point. Any contraction in $E(X)$ would
[project to a contraction](cocountable-copies-projection.md) in $X$.
Thus an essential loop at $x$ prevents semilocal simple connectivity
at $c(x)$.

Conversely, if all fundamental groups of $X$ vanish, so do those at
[central points](cocountable-copies-fundamental-groups.md). Every outer
point can be joined to its central mate by a path which jumps to the
outer point immediately after time zero. Changing basepoint along this
path gives trivial fundamental groups everywhere, so the whole space
serves as the required neighbourhood. $\blacksquare$
