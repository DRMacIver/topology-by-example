---
name: A space that is Fréchet–Urysohn and has a KC square is a $k_3$-space
kind: implication
hypotheses:
- frechet-urysohn
- kc-square
conclusion: k3-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T368
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T368 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is Fréchet–Urysohn](../properties/frechet-urysohn.md) and [has a KC square](../properties/kc-square.md), then $X$ [is a $k_3$-space](../properties/k3-space.md).

## Proof

$X$ [is sequential](frechet-urysohn-implies-sequential.md), [is compactly generated](sequential-implies-k2-space.md), and [is a $k_1$-space](k2-space-implies-k1-space.md). It follows that $X$ [is $k_1$-Hausdorff](kc-square-implies-k1-hausdorff.md).

Thus $X$ [is a $k_3$-space](k1-space-k1-hausdorff-implies-k3-space.md). $\blacksquare$

## Examples

* [The compact complement topology](../spaces/compact-complement/index.md) is Fréchet–Urysohn and is not a $k_3$-space.
* [The circle](../spaces/circle/index.md) is Fréchet–Urysohn and has a KC square.
* [The club fan](../spaces/club-fan/index.md) is not a $k_3$-space and has a KC square.
