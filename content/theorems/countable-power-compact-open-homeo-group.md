---
name: The compact-open group property passes from the countable power of a Hausdorff space to the space
kind: transfer
operator: countable-power
clauses:
  - [~arg1.t2, ~result.compact-open-homeo-group, arg1.compact-open-homeo-group]
status: lean
lean: TopologyByExample.HomeoGroups.power_compactOpenHomeoGroup
lean_proof: "fun _ _ ↦ TopologyByExample.HomeoGroups.power_compactOpenHomeoGroup (ι := ℕ)"
---
## Statement

If $X$ is Hausdorff and $X^{\mathbb{N}}$ has a
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md),
then so does $X$.

## Proof

If $X$ is empty, its homeomorphism group is trivial. Otherwise, separating the first
term of each sequence from its tail identifies $X^{\mathbb{N}}$ with
$X \times X^{\mathbb{N}}$ by a homeomorphism. The second factor is Hausdorff and
contains a constant sequence, so the
[first factor theorem](product-compact-open-homeo-group-first-factor.md) applies.
$\blacksquare$
