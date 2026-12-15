---
name: A space that is locally finite and weakly infinite-dimensional is ultranormal
kind: implication
hypotheses:
- locally-finite
- weakly-infinite-dimensional
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T856
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T856 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is locally finite](../properties/locally-finite.md) and [is weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is normal](weakly-infinite-dimensional-implies-normal.md), [is Alexandrov](locally-finite-implies-alexandrov.md), and [is a P-space](alexandrov-implies-p-space.md). It follows that $X$ [is basically disconnected](p-space-implies-basically-disconnected.md) and [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md).

Thus $X$ [is ultranormal](normal-strongly-zero-dimensional-implies-ultranormal.md). $\blacksquare$

## Examples

* [The pseudocircle](../spaces/pseudocircle/index.md) is locally finite and is not ultranormal.
* [The empty space](../spaces/empty-space/index.md) is locally finite and is weakly infinite-dimensional.
* [The circle](../spaces/circle/index.md) is not ultranormal and is weakly infinite-dimensional.
