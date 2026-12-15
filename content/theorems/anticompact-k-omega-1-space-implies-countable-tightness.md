---
name: A space that is anticompact and a $k_{\omega,1}$-space has countable tightness
kind: implication
hypotheses:
- anticompact
- k-omega-1-space
conclusion: countable-tightness
status: lean
lean: TopologyByExample.ForbiddenTriples.T405
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T405 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is anticompact](../properties/anticompact.md) and [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md), then $X$ [has countable tightness](../properties/countable-tightness.md).

## Proof

$X$ [is σ-compact](k-omega-1-space-implies-sigma-compact.md), [is countable](anticompact-sigma-compact-implies-countable.md), and [is hereditarily separable](countable-implies-hereditarily-separable.md). Thus $X$ [has countable tightness](hereditarily-separable-implies-countable-tightness.md). $\blacksquare$

## Examples

* [The club fan](../spaces/club-fan/index.md) is anticompact and does not have countable tightness.
* [The empty space](../spaces/empty-space/index.md) is anticompact and is a $k_{\omega,1}$-space.
* [The long circle](../spaces/long-circle/index.md) does not have countable tightness and is a $k_{\omega,1}$-space.
