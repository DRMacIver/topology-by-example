---
name: A space that is normal Hausdorff and a P-space is ultranormal
kind: implication
hypotheses:
- normal-hausdorff
- p-space
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T318
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T318 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is normal Hausdorff](../properties/normal-hausdorff.md) and [is a P-space](../properties/p-space.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is normal](normal-hausdorff-implies-normal.md), [is basically disconnected](p-space-implies-basically-disconnected.md), and [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md). Thus $X$ [is ultranormal](normal-strongly-zero-dimensional-implies-ultranormal.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is normal Hausdorff and is a P-space.
* [The circle](../spaces/circle/index.md) is normal Hausdorff and is not ultranormal.
* [Misra’s $E_0$](../spaces/misra-e0/index.md) is a P-space and is not ultranormal.
