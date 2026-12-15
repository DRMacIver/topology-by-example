---
name: A space that is hereditarily separable and a D-space in the sense of van Douwen is Lindelöf
kind: implication
hypotheses:
- hereditarily-separable
- van-douwen-d-space
conclusion: lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T715
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T715 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is hereditarily separable](../properties/hereditarily-separable.md) and [is a D-space in the sense of van Douwen](../properties/van-douwen-d-space.md), then $X$ [is Lindelöf](../properties/lindelof.md).

## Proof

$X$ [has countable extent](hereditarily-separable-implies-countable-extent.md). Thus $X$ [is Lindelöf](countable-extent-van-douwen-d-space-implies-lindelof.md). $\blacksquare$

## Examples

* [The left ray topology on $\omega_1$](../spaces/left-ray-omega-one/index.md) is hereditarily separable and is not Lindelöf.
* [The circle](../spaces/circle/index.md) is hereditarily separable and is a D-space in the sense of van Douwen.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is not Lindelöf and is a D-space in the sense of van Douwen.
