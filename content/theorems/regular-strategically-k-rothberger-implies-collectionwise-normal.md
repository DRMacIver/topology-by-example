---
name: A space that is regular and strategically k-Rothberger is collectionwise normal
kind: implication
hypotheses:
- regular
- strategically-k-rothberger
conclusion: collectionwise-normal
status: lean
lean: TopologyByExample.ForbiddenTriples.T597
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T597 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is regular](../properties/regular.md) and [is strategically k-Rothberger](../properties/strategically-k-rothberger.md), then $X$ [is collectionwise normal](../properties/collectionwise-normal.md).

## Proof

$X$ [is k-Rothberger](strategically-k-rothberger-implies-k-rothberger.md), [is k-Menger](k-rothberger-implies-k-menger.md), and [is k-Lindelöf](k-menger-implies-k-lindelof.md). It follows that $X$ [is Lindelöf](k-lindelof-implies-lindelof.md), [is normal](regular-lindelof-implies-normal.md), and [is paracompact](regular-lindelof-implies-paracompact.md).

It follows that $X$ [is fully T₄](normal-paracompact-implies-fully-t4.md) and [is strongly collectionwise normal](fully-t4-implies-strongly-collectionwise-normal.md). Thus $X$ [is collectionwise normal](strongly-collectionwise-normal-implies-collectionwise-normal.md). $\blacksquare$

## Examples

* [Novak's space](../spaces/novak-space/index.md) is not collectionwise normal and is regular.
* [The two-limit row fan](../spaces/multi-fan/index.md) is not collectionwise normal and is strategically k-Rothberger.
* [The circle](../spaces/circle/index.md) is regular and is strategically k-Rothberger.
