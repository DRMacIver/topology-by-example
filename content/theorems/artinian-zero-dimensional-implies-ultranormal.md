---
name: A space that is Artinian and zero-dimensional is ultranormal
kind: implication
hypotheses:
- artinian
- zero-dimensional
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T853
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T853 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is Artinian](../properties/artinian.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is Alexandrov](artinian-implies-alexandrov.md), [is locally path connected](alexandrov-implies-locally-path-connected.md), and [is locally connected](locally-path-connected-implies-locally-connected.md). It follows that $X$ [is paracompact](locally-connected-zero-dimensional-implies-paracompact.md), [is completely regular](zero-dimensional-implies-completely-regular.md), and [is regular](completely-regular-implies-regular.md).

It follows that $X$ [is normal](paracompact-regular-implies-normal.md), [is a P-space](alexandrov-implies-p-space.md), and [is basically disconnected](p-space-implies-basically-disconnected.md). It follows that $X$ [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md).

Thus $X$ [is ultranormal](normal-strongly-zero-dimensional-implies-ultranormal.md). $\blacksquare$

## Examples

* [The pseudocircle](../spaces/pseudocircle/index.md) is Artinian and is not ultranormal.
* [The empty space](../spaces/empty-space/index.md) is Artinian and is zero-dimensional.
* [Novak's space](../spaces/novak-space/index.md) is not ultranormal and is zero-dimensional.
