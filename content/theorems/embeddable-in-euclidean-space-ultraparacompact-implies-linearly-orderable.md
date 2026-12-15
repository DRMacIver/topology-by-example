---
name: A space that is embeddable in Euclidean space and ultraparacompact is linearly orderable
kind: implication
hypotheses:
- embeddable-in-euclidean-space
- ultraparacompact
conclusion: linearly-orderable
status: lean
lean: TopologyByExample.ForbiddenTriples.T497
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T497 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is embeddable in Euclidean space](../properties/embeddable-in-euclidean-space.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is linearly orderable](../properties/linearly-orderable.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is metrizable](embeddable-in-euclidean-space-implies-metrizable.md). It follows that $X$ [is perfectly normal](metrizable-implies-perfectly-normal.md), [is R₀](perfectly-normal-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), and [is second countable](embeddable-in-euclidean-space-implies-second-countable.md). It follows that $X$ [is monotonically normal](metrizable-implies-monotonically-normal.md) and [is T₁](monotonically-normal-implies-t1.md).

Thus $X$ [is linearly orderable](zero-dimensional-second-countable-t1-implies-linearly-orderable.md). $\blacksquare$

## Examples

* [The Euclidean plane](../spaces/plane/index.md) is embeddable in Euclidean space and is not linearly orderable.
* [The space of rational numbers](../spaces/rationals/index.md) is embeddable in Euclidean space and is ultraparacompact.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not linearly orderable and is ultraparacompact.
