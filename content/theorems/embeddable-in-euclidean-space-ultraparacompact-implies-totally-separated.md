---
name: A space that is embeddable in Euclidean space and ultraparacompact is totally separated
kind: implication
hypotheses:
- embeddable-in-euclidean-space
- ultraparacompact
conclusion: totally-separated
status: lean
lean: TopologyByExample.ForbiddenTriples.T338
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T338 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is embeddable in Euclidean space](../properties/embeddable-in-euclidean-space.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is totally separated](../properties/totally-separated.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is metrizable](embeddable-in-euclidean-space-implies-metrizable.md). It follows that $X$ [is perfectly normal](metrizable-implies-perfectly-normal.md), [is R₀](perfectly-normal-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), and [is monotonically normal](metrizable-implies-monotonically-normal.md). It follows that $X$ [is T₁](monotonically-normal-implies-t1.md) and [is T₀](t1-implies-t0.md).

Thus $X$ [is totally separated](zero-dimensional-t0-implies-totally-separated.md). $\blacksquare$

## Examples

* [The real line](../spaces/real-line/index.md) is embeddable in Euclidean space and is not totally separated.
* [The space of rational numbers](../spaces/rationals/index.md) is embeddable in Euclidean space and is ultraparacompact.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not totally separated and is ultraparacompact.
