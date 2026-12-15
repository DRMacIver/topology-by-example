---
name: A space that is homogeneous and a D-space in the sense of van Douwen is T₁
kind: implication
hypotheses:
- homogeneous
- van-douwen-d-space
conclusion: t1
status: lean
lean: TopologyByExample.ForbiddenTriples.k12_2
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k12_2 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is homogeneous](../properties/homogeneous.md) and [is a D-space in the sense of van Douwen](../properties/van-douwen-d-space.md), then $X$ [is T₁](../properties/t1.md).

## Proof

If $X$ is empty, it is T₁. Otherwise it has a closed point since
[every nonempty D-space in the sense of van Douwen has a closed point](van-douwen-d-space-not-empty-space-property-implies-has-closed-point.md).
The conclusion follows because
[every homogeneous space with a closed point is T₁](homogeneous-has-closed-point-implies-t1.md). $\blacksquare$
