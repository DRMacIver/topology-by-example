---
name: 'Recovering a countable clopen algebra from a countable power'
kind: transfer
operator: countable-power
clauses:
  - [~result.countably-many-clopen-sets, arg1.countably-many-clopen-sets]
status: lean
lean: TopologyByExample.CountablyManyClopenSets.of_power
lean_proof: >-
  fun _ ↦ TopologyByExample.CountablyManyClopenSets.of_power (I := ℕ)
---
## Statement

If $X^{\mathbb N}$ has [countably many clopen sets](../properties/countably-many-clopen-sets.md),
then so does $X$.

## Proof

The first projection is [continuous and onto](countable-clopen-sets-continuous-images.md),
since every point is the image of a constant sequence. $\blacksquare$
