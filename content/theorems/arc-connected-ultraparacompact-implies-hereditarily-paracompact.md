---
name: A space that is arc connected and ultraparacompact is hereditarily paracompact
kind: implication
hypotheses:
- arc-connected
- ultraparacompact
conclusion: hereditarily-paracompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T434
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T434 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is arc connected](../properties/arc-connected.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

$X$ [is injectively path connected](arc-connected-implies-injectively-path-connected.md), [is path connected](injectively-path-connected-implies-path-connected.md), and [is connected](path-connected-implies-connected.md). It follows that $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is T₁](arc-connected-implies-t1.md).

It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md). It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), [is indiscrete](connected-zero-dimensional-implies-indiscrete.md), and [is Noetherian](indiscrete-implies-noetherian.md).

Thus $X$ [is hereditarily paracompact](noetherian-implies-hereditarily-paracompact.md). $\blacksquare$

## Examples

* [The long ray](../spaces/long-ray/index.md) is arc connected and is not hereditarily paracompact.
* [The empty space](../spaces/empty-space/index.md) is arc connected and is ultraparacompact.
* [The Dieudonné plank on the reals](../spaces/dieudonne-plank/index.md) is not hereditarily paracompact and is ultraparacompact.
