---
name: A space that is strongly connected and ultraparacompact is a $k_1$-space
kind: implication
hypotheses:
- strongly-connected
- ultraparacompact
conclusion: k1-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T372
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T372 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is strongly connected](../properties/strongly-connected.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is a $k_1$-space](../properties/k1-space.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is ultraconnected](normal-strongly-connected-implies-ultraconnected.md). It follows that $X$ [is strongly paracompact](ultraparacompact-implies-strongly-paracompact.md), [is paracompact](strongly-paracompact-implies-paracompact.md), and [is metacompact](paracompact-implies-metacompact.md).

It follows that $X$ [is compact](ultraconnected-metacompact-implies-compact.md) and [is a $k_{\omega,1}$-space](compact-implies-k-omega-1-space.md). Thus $X$ [is a $k_1$-space](k-omega-1-space-implies-k1-space.md). $\blacksquare$

## Examples

* [The cocountable topology on $\mathbb{R}$](../spaces/cocountable-reals/index.md) is not a $k_1$-space and is strongly connected.
* [Appert space](../spaces/appert-space/index.md) is not a $k_1$-space and is ultraparacompact.
* [The empty space](../spaces/empty-space/index.md) is strongly connected and is ultraparacompact.
