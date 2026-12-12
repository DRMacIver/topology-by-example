---
name: The compact-open group property passes to the second factor of a Hausdorff product with nonempty first factor
kind: transfer
operator: product
clauses:
  - [~arg1.t2, ~arg2.t2, ~result.compact-open-homeo-group, arg2.compact-open-homeo-group]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.HomeoGroups.prod_compactOpenHomeoGroup_right
lean_proof: "fun _ _ _ ↦ TopologyByExample.HomeoGroups.prod_compactOpenHomeoGroup_right (X := X)"
---
## Statement

If $X$ and $Y$ are Hausdorff, $X$ is nonempty and $X \times Y$ has a
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md),
then so does $Y$.

## Proof

Swapping the coordinates gives a homeomorphism $X \times Y \to Y \times X$.
Conjugation by this map identifies the two homeomorphism groups with their compact-open
topologies, since it carries each condition $f(K) \subseteq U$ to the corresponding
condition on the images of the compact set $K$ and the open set $U$.
Apply the [first factor theorem](product-compact-open-homeo-group-first-factor.md)
to $Y \times X$. $\blacksquare$
