---
name: The compact-open group property passes to the first factor when the second is nonempty
kind: transfer
operator: product
clauses:
  - [~result.compact-open-homeo-group, arg1.compact-open-homeo-group]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.HomeoGroups.ProductAction.left
lean_proof: "fun _ ↦ TopologyByExample.HomeoGroups.ProductAction.left (Y := Y)"
---
## Statement

If $Y$ is nonempty and $X\times Y$ has a
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md),
then so does $X$.

## Proof

Swapping the two coordinates gives a homeomorphism from $X\times Y$ to
$Y\times X$. Conjugating by this map preserves the compact-open topology
because it carries compact sets to compact sets and open sets to open sets
in both directions. Now apply the
[second factor theorem](product-compact-open-homeo-group-second-factor.md)
to $Y\times X$. $\blacksquare$
