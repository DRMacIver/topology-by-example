---
name: A space that is a $k_{\omega,3}$-space is normal Hausdorff
kind: implication
hypotheses:
- k-omega-3-space
conclusion: normal-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.f20_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f20_1 _ _ h1 hn)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [is normal Hausdorff](../properties/normal-hausdorff.md).

## Proof

The compact Hausdorff exhaustion detecting closed sets makes $X$
[normal](k-omega-3-space-implies-normal.md) and
[Hausdorff](k-omega-3-space-implies-t2.md). $\blacksquare$
