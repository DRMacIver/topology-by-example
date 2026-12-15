---
name: A space that is a $k_{\omega,1}$-space and zero-dimensional is subparacompact
kind: implication
hypotheses:
- k-omega-1-space
- zero-dimensional
conclusion: subparacompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T073
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T073 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is subparacompact](../properties/subparacompact.md).

## Proof

$X$ [is σ-compact](k-omega-1-space-implies-sigma-compact.md), [is Lindelöf](sigma-compact-implies-lindelof.md), and [is ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md). Thus $X$ [is subparacompact](ultraparacompact-implies-subparacompact.md). $\blacksquare$

## Examples

* [The modified Fort space](../spaces/modified-fort/index.md) is a $k_{\omega,1}$-space and is not subparacompact.
* [The Cantor set](../spaces/cantor-set/index.md) is a $k_{\omega,1}$-space and is zero-dimensional.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not subparacompact and is zero-dimensional.
