---
name: A space that is Dieudonné complete and strategically k-Rothberger is collectionwise normal
kind: implication
hypotheses:
- dieudonne-complete
- strategically-k-rothberger
conclusion: collectionwise-normal
status: lean
lean: TopologyByExample.ForbiddenTriples.T867
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T867 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is Dieudonné complete](../properties/dieudonne-complete.md) and [is strategically k-Rothberger](../properties/strategically-k-rothberger.md), then $X$ [is collectionwise normal](../properties/collectionwise-normal.md).

## Proof

$X$ [is completely regular](dieudonne-complete-implies-completely-regular.md), [is regular](completely-regular-implies-regular.md), and [is k-Rothberger](strategically-k-rothberger-implies-k-rothberger.md). It follows that $X$ [is k-Menger](k-rothberger-implies-k-menger.md), [is k-Lindelöf](k-menger-implies-k-lindelof.md), and [is Lindelöf](k-lindelof-implies-lindelof.md).

It follows that $X$ [is normal](regular-lindelof-implies-normal.md), [is paracompact](regular-lindelof-implies-paracompact.md), and [is fully T₄](normal-paracompact-implies-fully-t4.md). It follows that $X$ [is strongly collectionwise normal](fully-t4-implies-strongly-collectionwise-normal.md).

Thus $X$ [is collectionwise normal](strongly-collectionwise-normal-implies-collectionwise-normal.md). $\blacksquare$

## Examples

* [The Niemytzki plane](../spaces/niemytzki-plane/index.md) is not collectionwise normal and is Dieudonné complete.
* [The two-limit row fan](../spaces/multi-fan/index.md) is not collectionwise normal and is strategically k-Rothberger.
* [The circle](../spaces/circle/index.md) is Dieudonné complete and is strategically k-Rothberger.
