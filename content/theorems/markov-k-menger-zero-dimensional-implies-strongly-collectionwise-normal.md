---
name: A space that is Markov k-Menger and zero-dimensional is strongly collectionwise normal
kind: implication
hypotheses:
- markov-k-menger
- zero-dimensional
conclusion: strongly-collectionwise-normal
status: lean
lean: TopologyByExample.ForbiddenTriples.T602
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T602 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is Markov k-Menger](../properties/markov-k-menger.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is strongly collectionwise normal](../properties/strongly-collectionwise-normal.md).

## Proof

$X$ [is completely regular](zero-dimensional-implies-completely-regular.md), [is regular](completely-regular-implies-regular.md), and [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md). It follows that $X$ [is k-Menger](strategically-k-menger-implies-k-menger.md), [is k-Lindelöf](k-menger-implies-k-lindelof.md), and [is Lindelöf](k-lindelof-implies-lindelof.md).

It follows that $X$ [is normal](regular-lindelof-implies-normal.md), [is paracompact](regular-lindelof-implies-paracompact.md), and [is fully T₄](normal-paracompact-implies-fully-t4.md). Thus $X$ [is strongly collectionwise normal](fully-t4-implies-strongly-collectionwise-normal.md). $\blacksquare$

## Examples

* [The two-limit row fan](../spaces/multi-fan/index.md) is Markov k-Menger and is not strongly collectionwise normal.
* [The Cantor set](../spaces/cantor-set/index.md) is Markov k-Menger and is zero-dimensional.
* [Novak's space](../spaces/novak-space/index.md) is not strongly collectionwise normal and is zero-dimensional.
