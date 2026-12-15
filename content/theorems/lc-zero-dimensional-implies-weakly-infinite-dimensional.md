---
name: A space that is $LC$ and zero-dimensional is weakly infinite-dimensional
kind: implication
hypotheses:
- lc
- zero-dimensional
conclusion: weakly-infinite-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T244
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T244 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md).

## Proof

$X$ [is locally path connected](lc-implies-locally-path-connected.md), [is locally connected](locally-path-connected-implies-locally-connected.md), and [is paracompact](locally-connected-zero-dimensional-implies-paracompact.md). It follows that $X$ [is completely regular](zero-dimensional-implies-completely-regular.md), [is regular](completely-regular-implies-regular.md), and [is normal](paracompact-regular-implies-normal.md).

It follows that $X$ [is Alexandrov](locally-connected-zero-dimensional-implies-alexandrov.md), [is a P-space](alexandrov-implies-p-space.md), and [has dimension at most one](normal-p-space-implies-dim-at-most-one.md). It follows that $X$ [is finite-dimensional](dim-at-most-one-implies-finite-dimensional.md).

Thus $X$ [is weakly infinite-dimensional](normal-finite-dimensional-implies-weakly-infinite-dimensional.md). $\blacksquare$

## Examples

* [The telophase space](../spaces/telophase/index.md) is $LC$ and is not weakly infinite-dimensional.
* [The empty space](../spaces/empty-space/index.md) is $LC$ and is zero-dimensional.
* [Novak's space](../spaces/novak-space/index.md) is not weakly infinite-dimensional and is zero-dimensional.
