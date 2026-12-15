---
name: A space that is completely metrizable and ultraparacompact is totally disconnected
kind: implication
hypotheses:
- completely-metrizable
- ultraparacompact
conclusion: totally-disconnected
status: lean
lean: TopologyByExample.ForbiddenTriples.T503
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T503 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is completely metrizable](../properties/completely-metrizable.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is totally disconnected](../properties/totally-disconnected.md).

## Proof

$X$ [is Dieudonné complete](completely-metrizable-implies-dieudonne-complete.md), [is completely regular](dieudonne-complete-implies-completely-regular.md), and [is ultranormal](ultraparacompact-implies-ultranormal.md). It follows that $X$ [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), and [is metrizable](completely-metrizable-implies-metrizable.md).

It follows that $X$ [is monotonically normal](metrizable-implies-monotonically-normal.md), [is T₁](monotonically-normal-implies-t1.md), and [is T₀](t1-implies-t0.md). It follows that $X$ [is totally separated](zero-dimensional-t0-implies-totally-separated.md).

Thus $X$ [is totally disconnected](totally-separated-implies-totally-disconnected.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is completely metrizable and is not totally disconnected.
* [The Cantor set](../spaces/cantor-set/index.md) is completely metrizable and is ultraparacompact.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not totally disconnected and is ultraparacompact.
