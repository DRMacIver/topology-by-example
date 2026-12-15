---
name: A space that is $LC$ and zero-dimensional is strongly collectionwise normal
kind: implication
hypotheses:
- lc
- zero-dimensional
conclusion: strongly-collectionwise-normal
status: lean
lean: TopologyByExample.ForbiddenTriples.T136
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T136 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is strongly collectionwise normal](../properties/strongly-collectionwise-normal.md).

## Proof

$X$ [is locally path connected](lc-implies-locally-path-connected.md), [is locally connected](locally-path-connected-implies-locally-connected.md), and [is paracompact](locally-connected-zero-dimensional-implies-paracompact.md). It follows that $X$ [is completely regular](zero-dimensional-implies-completely-regular.md), [is regular](completely-regular-implies-regular.md), and [is normal](paracompact-regular-implies-normal.md).

It follows that $X$ [is fully T₄](normal-paracompact-implies-fully-t4.md). Thus $X$ [is strongly collectionwise normal](fully-t4-implies-strongly-collectionwise-normal.md). $\blacksquare$

## Examples

* [The telophase space](../spaces/telophase/index.md) is $LC$ and is not strongly collectionwise normal.
* [The empty space](../spaces/empty-space/index.md) is $LC$ and is zero-dimensional.
* [Novak's space](../spaces/novak-space/index.md) is not strongly collectionwise normal and is zero-dimensional.
