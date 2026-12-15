---
name: A space that is a $G_\delta$ space and a $k_{\omega,1}$-space has countable spread
kind: implication
hypotheses:
- gdelta-space
- k-omega-1-space
conclusion: countable-spread
status: lean
lean: TopologyByExample.ForbiddenTriples.T122
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T122 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is a $G_\delta$ space](../properties/gdelta-space.md) and [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md), then $X$ [has countable spread](../properties/countable-spread.md).

## Proof

$X$ [is σ-compact](k-omega-1-space-implies-sigma-compact.md), [is Lindelöf](sigma-compact-implies-lindelof.md), and [is hereditarily Lindelöf](gdelta-space-lindelof-implies-hereditarily-lindelof.md). Thus $X$ [has countable spread](hereditarily-lindelof-implies-countable-spread.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) does not have countable spread and is a $G_\delta$ space.
* [The either–or topology](../spaces/either-or/index.md) does not have countable spread and is a $k_{\omega,1}$-space.
* [The circle](../spaces/circle/index.md) is a $G_\delta$ space and is a $k_{\omega,1}$-space.
