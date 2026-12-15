---
name: A space that is completely normal and strongly connected is ultranormal
kind: implication
hypotheses:
- completely-normal
- strongly-connected
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T415
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T415 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is completely normal](../properties/completely-normal.md) and [is strongly connected](../properties/strongly-connected.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is normal](completely-normal-implies-normal.md), [is basically disconnected](strongly-connected-implies-basically-disconnected.md), and [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md). Thus $X$ [is ultranormal](normal-strongly-zero-dimensional-implies-ultranormal.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is completely normal and is strongly connected.
* [The circle](../spaces/circle/index.md) is completely normal and is not ultranormal.
* [Jia's countable dcpo](../spaces/jia-dcpo/index.md) is strongly connected and is not ultranormal.
