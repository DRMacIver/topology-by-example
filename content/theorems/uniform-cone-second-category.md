---
name: Uniform-height cones over meagre spaces
kind: transfer
operator: uniform-cone
conditions: [arg1.nonempty]
clauses: [[~result.second-category, arg1.second-category]]
status: lean
lean: TopologyByExample.UniformCone.meagre_of_base
lean_proof: "fun h hx ↦ h (TopologyByExample.UniformCone.meagre_of_base hx)"
---
## Statement

If the [uniform-height cone](../operators/uniform-cone.md) over a nonempty space $X$ is of [second category](../properties/second-category.md), then so is $X$.

## Proof

Suppose $X$ is meagre. Pulling a countable cover by nowhere dense sets back along the open continuous projection gives such a cover of $X\times(0,1]$. The sets remain nowhere dense in the cone. The apex is closed and every neighbourhood of it contains points of positive height, so it adds just one more nowhere dense set. $\blacksquare$
