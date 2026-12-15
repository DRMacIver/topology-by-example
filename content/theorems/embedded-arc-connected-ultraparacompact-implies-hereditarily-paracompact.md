---
name: A space that is connected by embedded arcs and ultraparacompact is hereditarily paracompact
kind: implication
hypotheses:
- embedded-arc-connected
- ultraparacompact
conclusion: hereditarily-paracompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T434
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T434 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is connected by embedded arcs](../properties/embedded-arc-connected.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

$X$ [is arc connected](embedded-arc-connected-implies-arc-connected.md), [is path connected](arc-connected-implies-path-connected.md), and [is connected](path-connected-implies-connected.md). It follows that $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is T₁](embedded-arc-connected-implies-t1.md).

It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md). It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), [is indiscrete](connected-zero-dimensional-implies-indiscrete.md), and [is Noetherian](indiscrete-implies-noetherian.md).

Thus $X$ [is hereditarily paracompact](noetherian-implies-hereditarily-paracompact.md). $\blacksquare$

## Examples

* [The long ray](../spaces/long-ray/index.md) is connected by embedded arcs and is not hereditarily paracompact.
* [The empty space](../spaces/empty-space/index.md) is connected by embedded arcs and is ultraparacompact.
* [The Dieudonné plank on the reals](../spaces/dieudonne-plank/index.md) is not hereditarily paracompact and is ultraparacompact.
