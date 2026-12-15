---
name: A space that is Dieudonné complete and pseudocompact is collectionwise normal
kind: implication
hypotheses:
- dieudonne-complete
- pseudocompact
conclusion: collectionwise-normal
status: lean
lean: TopologyByExample.ForbiddenTriples.T868
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T868 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is Dieudonné complete](../properties/dieudonne-complete.md) and [is pseudocompact](../properties/pseudocompact.md), then $X$ [is collectionwise normal](../properties/collectionwise-normal.md).

## Proof

$X$ [is compact](dieudonne-complete-pseudocompact-implies-compact.md), [is paracompact](compact-implies-paracompact.md), and [is completely regular](dieudonne-complete-implies-completely-regular.md). It follows that $X$ [is regular](completely-regular-implies-regular.md), [is normal](paracompact-regular-implies-normal.md), and [is fully T₄](normal-paracompact-implies-fully-t4.md).

It follows that $X$ [is strongly collectionwise normal](fully-t4-implies-strongly-collectionwise-normal.md). Thus $X$ [is collectionwise normal](strongly-collectionwise-normal-implies-collectionwise-normal.md). $\blacksquare$

## Examples

* [The Niemytzki plane](../spaces/niemytzki-plane/index.md) is not collectionwise normal and is Dieudonné complete.
* [Jia's countable dcpo](../spaces/jia-dcpo/index.md) is not collectionwise normal and is pseudocompact.
* [The circle](../spaces/circle/index.md) is Dieudonné complete and is pseudocompact.
