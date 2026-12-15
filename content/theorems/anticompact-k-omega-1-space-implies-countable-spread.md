---
name: A space that is anticompact and a $k_{\omega,1}$-space has countable spread
kind: implication
hypotheses:
- anticompact
- k-omega-1-space
conclusion: countable-spread
status: lean
lean: TopologyByExample.ForbiddenTriples.T427
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T427 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is anticompact](../properties/anticompact.md) and [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md), then $X$ [has countable spread](../properties/countable-spread.md).

## Proof

$X$ [is σ-compact](k-omega-1-space-implies-sigma-compact.md), [is countable](anticompact-sigma-compact-implies-countable.md), and [is hereditarily Lindelöf](countable-implies-hereditarily-lindelof.md). Thus $X$ [has countable spread](hereditarily-lindelof-implies-countable-spread.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is anticompact and does not have countable spread.
* [The empty space](../spaces/empty-space/index.md) is anticompact and is a $k_{\omega,1}$-space.
* [The either–or topology](../spaces/either-or/index.md) does not have countable spread and is a $k_{\omega,1}$-space.
