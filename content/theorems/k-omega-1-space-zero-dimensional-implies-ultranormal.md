---
name: A space that is a $k_{\omega,1}$-space and zero-dimensional is ultranormal
kind: implication
hypotheses:
- k-omega-1-space
- zero-dimensional
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T055
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T055 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is σ-compact](k-omega-1-space-implies-sigma-compact.md), [is Lindelöf](sigma-compact-implies-lindelof.md), and [is ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md). Thus $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is a $k_{\omega,1}$-space and is not ultranormal.
* [The Cantor set](../spaces/cantor-set/index.md) is a $k_{\omega,1}$-space and is zero-dimensional.
* [Novak's space](../spaces/novak-space/index.md) is not ultranormal and is zero-dimensional.
