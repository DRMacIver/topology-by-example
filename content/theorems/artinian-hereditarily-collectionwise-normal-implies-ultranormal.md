---
name: A space that is Artinian and hereditarily collectionwise normal is ultranormal
kind: implication
hypotheses:
- artinian
- hereditarily-collectionwise-normal
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T510
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T510 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is Artinian](../properties/artinian.md) and [is hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is collectionwise normal](hereditarily-collectionwise-normal-implies-collectionwise-normal.md), [is normal](collectionwise-normal-implies-normal.md), and [is Alexandrov](artinian-implies-alexandrov.md). It follows that $X$ [is a P-space](alexandrov-implies-p-space.md), [is basically disconnected](p-space-implies-basically-disconnected.md), and [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md).

Thus $X$ [is ultranormal](normal-strongly-zero-dimensional-implies-ultranormal.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is Artinian and is hereditarily collectionwise normal.
* [The pseudocircle](../spaces/pseudocircle/index.md) is Artinian and is not ultranormal.
* [The circle](../spaces/circle/index.md) is hereditarily collectionwise normal and is not ultranormal.
