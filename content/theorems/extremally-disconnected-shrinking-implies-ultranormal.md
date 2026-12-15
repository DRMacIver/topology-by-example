---
name: A space that is extremally disconnected and shrinking is ultranormal
kind: implication
hypotheses:
- extremally-disconnected
- shrinking
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T261
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T261 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is extremally disconnected](../properties/extremally-disconnected.md) and [is shrinking](../properties/shrinking.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is normal](shrinking-implies-normal.md), [is basically disconnected](extremally-disconnected-implies-basically-disconnected.md), and [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md). Thus $X$ [is ultranormal](normal-strongly-zero-dimensional-implies-ultranormal.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is extremally disconnected and is shrinking.
* [Jia's countable dcpo](../spaces/jia-dcpo/index.md) is extremally disconnected and is not ultranormal.
* [The circle](../spaces/circle/index.md) is shrinking and is not ultranormal.
