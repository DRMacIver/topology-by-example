---
name: A space that is a CW-complex and ultraparacompact is developable
kind: implication
hypotheses:
- cw-complex
- ultraparacompact
conclusion: developable
status: lean
lean: TopologyByExample.ForbiddenTriples.T733
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T733 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is a CW-complex](../properties/cw-complex.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is developable](../properties/developable.md).

## Proof

$X$ [is locally connected](cw-complex-implies-locally-connected.md), [is paracompact](cw-complex-implies-paracompact.md), and [is Hausdorff](cw-complex-implies-t2.md). It follows that $X$ [is normal](paracompact-t2-implies-normal.md), [is perfectly normal](cw-complex-implies-perfectly-normal.md), and [is R₀](perfectly-normal-implies-r0.md).

It follows that $X$ [is completely regular](normal-r0-implies-completely-regular.md), [is ultranormal](ultraparacompact-implies-ultranormal.md), and [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md). It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), [is Alexandrov](locally-connected-zero-dimensional-implies-alexandrov.md), and [is T₁](t2-implies-t1.md).

It follows that $X$ [is discrete](alexandrov-t1-implies-discrete.md) and [is metrizable](discrete-implies-metrizable.md). Thus $X$ [is developable](metrizable-implies-developable.md). $\blacksquare$

## Examples

* [The countable star](../spaces/countable-star/index.md) is a CW-complex and is not developable.
* [The empty space](../spaces/empty-space/index.md) is a CW-complex and is ultraparacompact.
* [Arens space](../spaces/arens-space/index.md) is not developable and is ultraparacompact.
