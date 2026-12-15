---
name: A space that is hereditarily collectionwise normal and hyperconnected is locally contractible
kind: implication
hypotheses:
- hereditarily-collectionwise-normal
- hyperconnected
conclusion: locally-contractible
status: lean
lean: TopologyByExample.ForbiddenTriples.T346
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T346 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md) and [is hyperconnected](../properties/hyperconnected.md), then $X$ [is locally contractible](../properties/locally-contractible.md).

## Proof

$X$ [is completely normal](hereditarily-collectionwise-normal-implies-completely-normal.md) and [is hereditarily connected](hyperconnected-completely-normal-implies-hereditarily-connected.md). Thus $X$ [is locally contractible](hereditarily-connected-implies-locally-contractible.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is hereditarily collectionwise normal and is hyperconnected.
* [The space of rational numbers](../spaces/rationals/index.md) is hereditarily collectionwise normal and is not locally contractible.
* [Gao's space of binary functions](../spaces/gao-space/index.md) is hyperconnected and is not locally contractible.
