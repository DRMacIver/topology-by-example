---
name: Finitely generated fundamental groups on a star force trivial first homology on each branch
kind: transfer
operator: point-star
clauses:
  - [~arg1.path-connected, ~result.finitely-generated-fundamental-group, arg1.trivial-first-homology]
conditions: [arg1.nonempty]
lean_proof: "fun hp ↦ by let := hp; exact TopologyByExample.PointStar.trivial_of_fg_pi1"
status: lean
lean: TopologyByExample.PointStar.trivial_of_fg_pi1
---
## Statement

Let $X$ be nonempty and [path connected](../properties/path-connected.md).
If its [star of pointed copies](../operators/point-star.md) has
[finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md),
then $X$ has [trivial first homology](../properties/trivial-first-homology.md).

## Proof

The star is [path connected](point-star-path-connected.md), so finite
generation of its fundamental group implies
[finite generation of first homology](finite-generation-of-first-homology-from-fundamental-group.md).
[Retracting onto an unused branch](point-star-finite-generation.md)
now forces the first homology of $X$ to vanish. $\blacksquare$
