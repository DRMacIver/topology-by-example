---
name: The compact-open group property passes from a countable power to the space
kind: transfer
operator: countable-power
clauses:
  - [~result.compact-open-homeo-group, arg1.compact-open-homeo-group]
status: lean
lean: TopologyByExample.HomeoGroups.ProductAction.power
lean_proof: "fun _ ↦ TopologyByExample.HomeoGroups.ProductAction.power (ι := ℕ)"
---
## Statement

If $X^{\mathbb{N}}$ has a
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md),
then so does $X$.

## Proof

The empty space has a trivial homeomorphism group. Otherwise, separate
the first term of each sequence from its tail. This gives a homeomorphism
of $X^{\mathbb{N}}$ with $X\times X^{\mathbb{N}}$, whose second factor
contains a constant sequence. Thus the
[first factor theorem](product-compact-open-homeo-group-first-factor.md)
applies. $\blacksquare$
