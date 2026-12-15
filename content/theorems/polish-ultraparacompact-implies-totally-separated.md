---
name: A space that is Polish and ultraparacompact is totally separated
kind: implication
hypotheses:
- polish
- ultraparacompact
conclusion: totally-separated
status: lean
lean: TopologyByExample.ForbiddenTriples.T500
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T500 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is Polish](../properties/polish.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is totally separated](../properties/totally-separated.md).

## Proof

$X$ [is completely metrizable](polish-implies-completely-metrizable.md), [is Dieudonné complete](completely-metrizable-implies-dieudonne-complete.md), and [is completely regular](dieudonne-complete-implies-completely-regular.md). It follows that $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), and [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md).

It follows that $X$ [is metrizable](completely-metrizable-implies-metrizable.md), [is monotonically normal](metrizable-implies-monotonically-normal.md), and [is T₁](monotonically-normal-implies-t1.md). It follows that $X$ [is T₀](t1-implies-t0.md).

Thus $X$ [is totally separated](zero-dimensional-t0-implies-totally-separated.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is Polish and is not totally separated.
* [The Cantor set](../spaces/cantor-set/index.md) is Polish and is ultraparacompact.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not totally separated and is ultraparacompact.
