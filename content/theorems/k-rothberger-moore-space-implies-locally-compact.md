---
name: A space that is k-Rothberger and a Moore space is locally compact
kind: implication
hypotheses:
- k-rothberger
- moore-space
conclusion: locally-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T345
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T345 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is k-Rothberger](../properties/k-rothberger.md) and [is a Moore space](../properties/moore-space.md), then $X$ [is locally compact](../properties/locally-compact.md).

## Proof

$X$ [is regular Hausdorff](moore-space-implies-regular-hausdorff.md), [is regular](regular-hausdorff-implies-regular.md), and [is developable](moore-space-implies-developable.md). It follows that $X$ [is first countable](developable-implies-first-countable.md), [is k-Menger](k-rothberger-implies-k-menger.md), and [is k-Lindelöf](k-menger-implies-k-lindelof.md).

It follows that $X$ [is Lindelöf](k-lindelof-implies-lindelof.md), [is normal](regular-lindelof-implies-normal.md), and [is paracompact](regular-lindelof-implies-paracompact.md). It follows that $X$ [is fully T₄](normal-paracompact-implies-fully-t4.md), [is strongly collectionwise normal](fully-t4-implies-strongly-collectionwise-normal.md), and [is collectionwise normal](strongly-collectionwise-normal-implies-collectionwise-normal.md).

It follows that $X$ [is Hausdorff](regular-hausdorff-implies-t2.md), [is T₁](t2-implies-t1.md), and [is metrizable](collectionwise-normal-t1-developable-implies-metrizable.md). It follows that $X$ [is pseudometrizable](metrizable-implies-pseudometrizable.md), [is hemicompact](pseudometrizable-k-menger-implies-hemicompact.md), and [is weakly locally compact](first-countable-hemicompact-implies-weakly-locally-compact.md).

Thus $X$ [is locally compact](regular-weakly-locally-compact-implies-locally-compact.md). $\blacksquare$

## Examples

* [Chen's core-compact dcpo](../spaces/chen-dcpo/index.md) is k-Rothberger and is not locally compact.
* [The circle](../spaces/circle/index.md) is k-Rothberger and is a Moore space.
* [The space of rational numbers](../spaces/rationals/index.md) is not locally compact and is a Moore space.
