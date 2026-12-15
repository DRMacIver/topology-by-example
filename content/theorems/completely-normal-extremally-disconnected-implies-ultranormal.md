---
name: A space that is completely normal and extremally disconnected is ultranormal
kind: implication
hypotheses:
- completely-normal
- extremally-disconnected
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T255
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T255 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is completely normal](../properties/completely-normal.md) and [is extremally disconnected](../properties/extremally-disconnected.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is normal](completely-normal-implies-normal.md), [is basically disconnected](extremally-disconnected-implies-basically-disconnected.md), and [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md). Thus $X$ [is ultranormal](normal-strongly-zero-dimensional-implies-ultranormal.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is completely normal and is extremally disconnected.
* [The circle](../spaces/circle/index.md) is completely normal and is not ultranormal.
* [Jia's countable dcpo](../spaces/jia-dcpo/index.md) is extremally disconnected and is not ultranormal.
