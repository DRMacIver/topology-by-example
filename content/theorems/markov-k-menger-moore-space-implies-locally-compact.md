---
name: A space that is Markov k-Menger and a Moore space is locally compact
kind: implication
hypotheses:
- markov-k-menger
- moore-space
conclusion: locally-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T060
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T060 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is Markov k-Menger](../properties/markov-k-menger.md) and [is a Moore space](../properties/moore-space.md), then $X$ [is locally compact](../properties/locally-compact.md).

## Proof

$X$ [is regular Hausdorff](moore-space-implies-regular-hausdorff.md), [is regular](regular-hausdorff-implies-regular.md), and [is developable](moore-space-implies-developable.md). It follows that $X$ [is first countable](developable-implies-first-countable.md), [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md), and [is k-Menger](strategically-k-menger-implies-k-menger.md).

It follows that $X$ [is k-Lindelöf](k-menger-implies-k-lindelof.md), [is Lindelöf](k-lindelof-implies-lindelof.md), and [is normal](regular-lindelof-implies-normal.md). It follows that $X$ [is paracompact](regular-lindelof-implies-paracompact.md), [is fully T₄](normal-paracompact-implies-fully-t4.md), and [is strongly collectionwise normal](fully-t4-implies-strongly-collectionwise-normal.md).

It follows that $X$ [is collectionwise normal](strongly-collectionwise-normal-implies-collectionwise-normal.md), [is Hausdorff](regular-hausdorff-implies-t2.md), and [is T₁](t2-implies-t1.md). It follows that $X$ [is metrizable](collectionwise-normal-t1-developable-implies-metrizable.md), [is pseudometrizable](metrizable-implies-pseudometrizable.md), and [is hemicompact](pseudometrizable-k-menger-implies-hemicompact.md).

It follows that $X$ [is weakly locally compact](first-countable-hemicompact-implies-weakly-locally-compact.md). Thus $X$ [is locally compact](regular-weakly-locally-compact-implies-locally-compact.md). $\blacksquare$

## Examples

* [Chen's core-compact dcpo](../spaces/chen-dcpo/index.md) is not locally compact and is Markov k-Menger.
* [The space of rational numbers](../spaces/rationals/index.md) is not locally compact and is a Moore space.
* [The circle](../spaces/circle/index.md) is Markov k-Menger and is a Moore space.
