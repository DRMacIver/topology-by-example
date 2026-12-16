---
name: Finite generation on a star forces trivial fundamental groups on the original space
kind: transfer
operator: point-star
clauses:
  - [~result.finitely-generated-fundamental-group, arg1.finite-fundamental-group]
  - [~result.finitely-generated-fundamental-group, arg1.torsion-free-fundamental-group]
  - [~result.finitely-generated-fundamental-group, arg1.abelian-fundamental-group]
status: lean
lean: TopologyByExample.PointStar.trivial_groups_of_fg
lean_proof: "⟨TopologyByExample.PointStar.finite_of_fg, TopologyByExample.PointStar.torsionFree_of_fg, TopologyByExample.PointStar.abelian_of_fg⟩"
---
## Statement

If the [star of pointed copies](../operators/point-star.md) of $X$ has
[finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md),
then the fundamental groups of $X$ are
[finite](../properties/finite-fundamental-group.md),
[torsion-free](../properties/torsion-free-fundamental-group.md) and
[abelian](../properties/abelian-fundamental-group.md).

## Proof

Finite generation [at the hub alone](point-star-fundamental-group-at-hub.md)
makes the fundamental group at each point of $X$ trivial. $\blacksquare$
