---
name: A space that is a $k_{\omega,1}$-space and regular is strongly paracompact
kind: implication
hypotheses:
- k-omega-1-space
- regular
conclusion: strongly-paracompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T723
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T723 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [is regular](../properties/regular.md), then $X$ [is strongly paracompact](../properties/strongly-paracompact.md).

## Proof

$X$ [is σ-compact](k-omega-1-space-implies-sigma-compact.md) and [is Lindelöf](sigma-compact-implies-lindelof.md). Thus $X$ [is strongly paracompact](regular-lindelof-implies-strongly-paracompact.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is a $k_{\omega,1}$-space and is regular.
* [The gap grid](../spaces/gap-grid/index.md) is a $k_{\omega,1}$-space and is not strongly paracompact.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is regular and is not strongly paracompact.
