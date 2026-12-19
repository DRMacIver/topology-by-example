---
name: The compact-open group property passes from a discrete family of copies to one copy
kind: transfer
operator: product
conditions: [arg1.nonempty]
clauses:
  - [~arg1.discrete, ~result.compact-open-homeo-group, arg2.compact-open-homeo-group]
status: lean
lean: TopologyByExample.HomeoGroups.Copies.compactOpenHomeoGroup_of_prod
lean_proof: "fun _ _ ↦ TopologyByExample.HomeoGroups.Copies.compactOpenHomeoGroup_of_prod (D := X)"
---
## Statement

Let $D$ be a nonempty [discrete](../properties/discrete.md) space.
If $D \times X$ has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md),
then so does $X$.

## Proof

For any $d \in D$ the copy $\{d\} \times X$ is clopen.
The result follows because [clopen subspaces inherit the compact-open group property](clopen-subspace-compact-open-homeo-group.md).
$\blacksquare$
