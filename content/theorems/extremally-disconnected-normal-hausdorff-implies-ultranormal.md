---
name: A space that is extremally disconnected and normal Hausdorff is ultranormal
kind: implication
hypotheses:
- extremally-disconnected
- normal-hausdorff
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T164
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T164 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is extremally disconnected](../properties/extremally-disconnected.md) and [is normal Hausdorff](../properties/normal-hausdorff.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is normal](normal-hausdorff-implies-normal.md), [is basically disconnected](extremally-disconnected-implies-basically-disconnected.md), and [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md). Thus $X$ [is ultranormal](normal-strongly-zero-dimensional-implies-ultranormal.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is extremally disconnected and is normal Hausdorff.
* [Jia's countable dcpo](../spaces/jia-dcpo/index.md) is extremally disconnected and is not ultranormal.
* [The circle](../spaces/circle/index.md) is normal Hausdorff and is not ultranormal.
