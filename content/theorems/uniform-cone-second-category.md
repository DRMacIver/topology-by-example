---
name: Uniform-height cones and second category
kind: transfer
operator: uniform-cone
conditions: [arg1.nonempty]
clauses: [[~result.second-category, arg1.second-category], [~arg1.second-category, result.second-category]]
status: lean
lean: TopologyByExample.UniformCone.meagre_of_base
lean_proof: "⟨fun h hx ↦ h (TopologyByExample.UniformCone.meagre_of_base hx), fun h hx ↦ h (TopologyByExample.UniformCone.meagre_base hx)⟩"
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over a nonempty space $X$ is of [second category](../properties/second-category.md) if and only if $X$ is.

## Proof

*The cone over a meagre space is meagre.* Suppose $X$ is meagre. Pulling a countable cover by nowhere dense sets back along the open continuous projection gives such a cover of $X\times(0,1]$. The sets remain nowhere dense in the cone. The apex is closed and every neighbourhood of it contains points of positive height, so it adds just one more nowhere dense set.

*The base of a meagre cone is meagre.* Suppose the cone is meagre. Then its open subspace $X\times(0,1]$ is meagre in itself. The factor $(0,1]$ is nonempty, locally compact and Hausdorff, so if $X$ were of second category, the [product](product-locally-compact-second-category-right.md) would be too. Hence $X$ is meagre. $\blacksquare$
