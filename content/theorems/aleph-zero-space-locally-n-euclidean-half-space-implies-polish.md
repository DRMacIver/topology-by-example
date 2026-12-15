---
name: A space that is an $\aleph_0$-space and locally an $n$-dimensional Euclidean half-space is Polish
kind: implication
hypotheses:
- aleph-zero-space
- locally-n-euclidean-half-space
conclusion: polish
status: lean
lean: TopologyByExample.ForbiddenTriples.T760
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T760 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [is an $\aleph_0$-space](../properties/aleph-zero-space.md) and [is locally an $n$-dimensional Euclidean half-space](../properties/locally-n-euclidean-half-space.md), then $X$ [is Polish](../properties/polish.md).

## Proof

$X$ [has a countable $k$-network](aleph-zero-space-implies-countable-k-network.md), [has a countable network](countable-k-network-implies-countable-network.md), and [is hereditarily separable](countable-network-implies-hereditarily-separable.md). It follows that $X$ [is separable](hereditarily-separable-implies-separable.md), [is regular Hausdorff](aleph-zero-space-implies-regular-hausdorff.md), and [is regular](regular-hausdorff-implies-regular.md).

It follows that $X$ [is Hausdorff](regular-hausdorff-implies-t2.md), [is hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md), and [is Lindelöf](hereditarily-lindelof-implies-lindelof.md). It follows that $X$ [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md), [is locally metrizable](locally-euclidean-half-space-implies-locally-metrizable.md), and [is second countable](lindelof-separable-locally-metrizable-implies-second-countable.md).

It follows that $X$ [is metrizable](regular-t2-second-countable-implies-metrizable.md), [is weakly locally compact](locally-euclidean-half-space-implies-weakly-locally-compact.md), and [is completely metrizable](metrizable-weakly-locally-compact-implies-completely-metrizable.md). Thus $X$ [is Polish](conditions-imply-polish.md). $\blacksquare$

## Examples

* [The unit interval](../spaces/unit-interval/index.md) is an $\aleph_0$-space and is locally an $n$-dimensional Euclidean half-space.
* [The space of rational numbers](../spaces/rationals/index.md) is an $\aleph_0$-space and is not Polish.
* [The long ray](../spaces/long-ray/index.md) is locally an $n$-dimensional Euclidean half-space and is not Polish.
