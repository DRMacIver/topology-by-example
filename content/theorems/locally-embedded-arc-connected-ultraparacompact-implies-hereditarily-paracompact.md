---
name: A space that is locally connected by embedded arcs and ultraparacompact is hereditarily paracompact
kind: implication
hypotheses:
- locally-embedded-arc-connected
- ultraparacompact
conclusion: hereditarily-paracompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T269
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T269 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is locally connected by embedded arcs](../properties/locally-embedded-arc-connected.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

$X$ [is strongly paracompact](ultraparacompact-implies-strongly-paracompact.md), [is paracompact](strongly-paracompact-implies-paracompact.md), and [is locally arc connected](locally-embedded-arc-connected-implies-locally-arc-connected.md). It follows that $X$ [is locally path connected](locally-arc-connected-implies-locally-path-connected.md), [is locally connected](locally-path-connected-implies-locally-connected.md), and [is ultranormal](ultraparacompact-implies-ultranormal.md).

It follows that $X$ [is normal](ultranormal-implies-normal.md), [is T₁](locally-embedded-arc-connected-implies-t1.md), and [is R₀](t1-implies-r0.md). It follows that $X$ [is completely regular](normal-r0-implies-completely-regular.md), [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), and [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md).

It follows that $X$ [is perfectly normal](locally-connected-zero-dimensional-implies-perfectly-normal.md). Thus $X$ [is hereditarily paracompact](paracompact-perfectly-normal-implies-hereditarily-paracompact.md). $\blacksquare$

## Examples

* [The long ray](../spaces/long-ray/index.md) is not hereditarily paracompact and is locally connected by embedded arcs.
* [The Dieudonné plank on the reals](../spaces/dieudonne-plank/index.md) is not hereditarily paracompact and is ultraparacompact.
* [The empty space](../spaces/empty-space/index.md) is locally connected by embedded arcs and is ultraparacompact.
