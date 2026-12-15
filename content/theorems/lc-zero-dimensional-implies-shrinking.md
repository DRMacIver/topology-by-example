---
name: A space that is $LC$ and zero-dimensional is shrinking
kind: implication
hypotheses:
- lc
- zero-dimensional
conclusion: shrinking
status: lean
lean: TopologyByExample.ForbiddenTriples.T422
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T422 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is shrinking](../properties/shrinking.md).

## Proof

$X$ [is locally path connected](lc-implies-locally-path-connected.md), [is locally connected](locally-path-connected-implies-locally-connected.md), and [is paracompact](locally-connected-zero-dimensional-implies-paracompact.md). It follows that $X$ [is completely regular](zero-dimensional-implies-completely-regular.md), [is regular](completely-regular-implies-regular.md), and [is normal](paracompact-regular-implies-normal.md).

Thus $X$ [is shrinking](normal-paracompact-implies-shrinking.md). $\blacksquare$

## Examples

* [The telophase space](../spaces/telophase/index.md) is $LC$ and is not shrinking.
* [The empty space](../spaces/empty-space/index.md) is $LC$ and is zero-dimensional.
* [Novak's space](../spaces/novak-space/index.md) is not shrinking and is zero-dimensional.
