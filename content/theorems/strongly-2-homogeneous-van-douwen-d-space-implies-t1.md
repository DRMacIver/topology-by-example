---
name: A space that is strongly 2-homogeneous and a D-space in the sense of van Douwen is T₁
kind: implication
hypotheses:
- strongly-2-homogeneous
- van-douwen-d-space
conclusion: t1
status: lean
lean: TopologyByExample.ForbiddenTriples.T724
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T724 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is strongly 2-homogeneous](../properties/strongly-2-homogeneous.md) and [is a D-space in the sense of van Douwen](../properties/van-douwen-d-space.md), then $X$ [is T₁](../properties/t1.md).

## Proof

$X$ [is bihomogeneous](strongly-2-homogeneous-implies-bihomogeneous.md) and [is homogeneous](bihomogeneous-implies-homogeneous.md). Thus $X$ [is T₁](homogeneous-van-douwen-d-space-implies-t1.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is strongly 2-homogeneous and is not T₁.
* [The circle](../spaces/circle/index.md) is strongly 2-homogeneous and is a D-space in the sense of van Douwen.
* [The Sierpiński space](../spaces/sierpinski-space/index.md) is not T₁ and is a D-space in the sense of van Douwen.
