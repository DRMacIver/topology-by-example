---
name: A space that is a $k_{\omega,1}$-space and zero-dimensional is strongly paracompact
kind: implication
hypotheses:
- k-omega-1-space
- zero-dimensional
conclusion: strongly-paracompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T645
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T645 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is strongly paracompact](../properties/strongly-paracompact.md).

## Proof

$X$ [is σ-compact](k-omega-1-space-implies-sigma-compact.md), [is Lindelöf](sigma-compact-implies-lindelof.md), and [is ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md). Thus $X$ [is strongly paracompact](ultraparacompact-implies-strongly-paracompact.md). $\blacksquare$

## Examples

* [The gap grid](../spaces/gap-grid/index.md) is a $k_{\omega,1}$-space and is not strongly paracompact.
* [The Cantor set](../spaces/cantor-set/index.md) is a $k_{\omega,1}$-space and is zero-dimensional.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not strongly paracompact and is zero-dimensional.
