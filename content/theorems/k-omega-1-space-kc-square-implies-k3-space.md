---
name: A space that is a $k_{\omega,1}$-space and has a KC square is a $k_3$-space
kind: implication
hypotheses:
- k-omega-1-space
- kc-square
conclusion: k3-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T202
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T202 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [has a KC square](../properties/kc-square.md), then $X$ [is a $k_3$-space](../properties/k3-space.md).

## Proof

$X$ [is a $k_1$-space](k-omega-1-space-implies-k1-space.md) and [is $k_1$-Hausdorff](kc-square-implies-k1-hausdorff.md). Thus $X$ [is a $k_3$-space](k1-space-k1-hausdorff-implies-k3-space.md). $\blacksquare$

## Examples

* [The compact complement topology](../spaces/compact-complement/index.md) is a $k_{\omega,1}$-space and is not a $k_3$-space.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,1}$-space and has a KC square.
* [The club fan](../spaces/club-fan/index.md) is not a $k_3$-space and has a KC square.
