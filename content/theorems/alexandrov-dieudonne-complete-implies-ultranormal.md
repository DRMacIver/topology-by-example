---
name: A space that is Alexandrov and Dieudonné complete is ultranormal
kind: implication
hypotheses:
- alexandrov
- dieudonne-complete
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T328
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T328 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is Alexandrov](../properties/alexandrov.md) and [is Dieudonné complete](../properties/dieudonne-complete.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is locally path connected](alexandrov-implies-locally-path-connected.md), [is locally connected](locally-path-connected-implies-locally-connected.md), and [is a $B$-space](alexandrov-implies-b-space.md). It follows that $X$ [has a basis of compact open sets](b-space-implies-compact-open-basis.md), [is completely regular](dieudonne-complete-implies-completely-regular.md), and [is regular](completely-regular-implies-regular.md).

It follows that $X$ [is zero-dimensional](compact-open-basis-regular-implies-zero-dimensional.md), [is paracompact](locally-connected-zero-dimensional-implies-paracompact.md), and [is normal](paracompact-regular-implies-normal.md). It follows that $X$ [is a P-space](alexandrov-implies-p-space.md), [is basically disconnected](p-space-implies-basically-disconnected.md), and [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md).

Thus $X$ [is ultranormal](normal-strongly-zero-dimensional-implies-ultranormal.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is Alexandrov and is Dieudonné complete.
* [The pseudocircle](../spaces/pseudocircle/index.md) is Alexandrov and is not ultranormal.
* [The circle](../spaces/circle/index.md) is Dieudonné complete and is not ultranormal.
