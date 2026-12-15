---
name: A space that is anticompact and a $k_{\omega,1}$-space is separable
kind: implication
hypotheses:
- anticompact
- k-omega-1-space
conclusion: separable
status: lean
lean: TopologyByExample.ForbiddenTriples.T429
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T429 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is anticompact](../properties/anticompact.md) and [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md), then $X$ [is separable](../properties/separable.md).

## Proof

$X$ [is σ-compact](k-omega-1-space-implies-sigma-compact.md) and [is countable](anticompact-sigma-compact-implies-countable.md). Thus $X$ [is separable](countable-implies-separable.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is anticompact and is a $k_{\omega,1}$-space.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is anticompact and is not separable.
* [The either–or topology](../spaces/either-or/index.md) is a $k_{\omega,1}$-space and is not separable.
