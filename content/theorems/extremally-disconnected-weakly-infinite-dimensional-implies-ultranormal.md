---
name: A space that is extremally disconnected and weakly infinite-dimensional is ultranormal
kind: implication
hypotheses:
- extremally-disconnected
- weakly-infinite-dimensional
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T110
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T110 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is extremally disconnected](../properties/extremally-disconnected.md) and [is weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is normal](weakly-infinite-dimensional-implies-normal.md), [is basically disconnected](extremally-disconnected-implies-basically-disconnected.md), and [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md). Thus $X$ [is ultranormal](normal-strongly-zero-dimensional-implies-ultranormal.md). $\blacksquare$

## Examples

* [Jia's countable dcpo](../spaces/jia-dcpo/index.md) is extremally disconnected and is not ultranormal.
* [The empty space](../spaces/empty-space/index.md) is extremally disconnected and is weakly infinite-dimensional.
* [The circle](../spaces/circle/index.md) is not ultranormal and is weakly infinite-dimensional.
