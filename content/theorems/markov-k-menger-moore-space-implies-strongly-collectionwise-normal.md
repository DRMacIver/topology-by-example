---
name: A space that is Markov k-Menger and a Moore space is strongly collectionwise normal
kind: implication
hypotheses:
- markov-k-menger
- moore-space
conclusion: strongly-collectionwise-normal
status: lean
lean: TopologyByExample.ForbiddenTriples.T730
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T730 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is Markov k-Menger](../properties/markov-k-menger.md) and [is a Moore space](../properties/moore-space.md), then $X$ [is strongly collectionwise normal](../properties/strongly-collectionwise-normal.md).

## Proof

$X$ [is regular Hausdorff](moore-space-implies-regular-hausdorff.md), [is regular](regular-hausdorff-implies-regular.md), and [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md). It follows that $X$ [is k-Menger](strategically-k-menger-implies-k-menger.md), [is k-Lindelöf](k-menger-implies-k-lindelof.md), and [is Lindelöf](k-lindelof-implies-lindelof.md).

It follows that $X$ [is normal](regular-lindelof-implies-normal.md), [is paracompact](regular-lindelof-implies-paracompact.md), and [is fully T₄](normal-paracompact-implies-fully-t4.md). Thus $X$ [is strongly collectionwise normal](fully-t4-implies-strongly-collectionwise-normal.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is Markov k-Menger and is a Moore space.
* [The two-limit row fan](../spaces/multi-fan/index.md) is Markov k-Menger and is not strongly collectionwise normal.
* [The Mysior plane](../spaces/mysior-plane/index.md) is a Moore space and is not strongly collectionwise normal.
