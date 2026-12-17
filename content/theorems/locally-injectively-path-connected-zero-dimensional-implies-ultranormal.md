---
name: A space that is locally injectively path connected and zero-dimensional is ultranormal
kind: implication
hypotheses:
- locally-injectively-path-connected
- zero-dimensional
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T299
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T299 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is locally injectively path connected](../properties/locally-injectively-path-connected.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is locally path connected](locally-injectively-path-connected-implies-locally-path-connected.md), [is locally connected](locally-path-connected-implies-locally-connected.md), and [is paracompact](locally-connected-zero-dimensional-implies-paracompact.md). It follows that $X$ [is completely regular](zero-dimensional-implies-completely-regular.md), [is regular](completely-regular-implies-regular.md), and [is normal](paracompact-regular-implies-normal.md).

It follows that $X$ [is Alexandrov](locally-connected-zero-dimensional-implies-alexandrov.md), [is a P-space](alexandrov-implies-p-space.md), and [is basically disconnected](p-space-implies-basically-disconnected.md). It follows that $X$ [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md).

Thus $X$ [is ultranormal](normal-strongly-zero-dimensional-implies-ultranormal.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is locally injectively path connected and is not ultranormal.
* [The empty space](../spaces/empty-space/index.md) is locally injectively path connected and is zero-dimensional.
* [Novak's space](../spaces/novak-space/index.md) is not ultranormal and is zero-dimensional.
