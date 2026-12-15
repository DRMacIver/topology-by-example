---
name: A space that is a CW-complex and ultraparacompact is homogeneous
kind: implication
hypotheses:
- cw-complex
- ultraparacompact
conclusion: homogeneous
status: lean
lean: TopologyByExample.ForbiddenTriples.T596
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T596 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is a CW-complex](../properties/cw-complex.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is homogeneous](../properties/homogeneous.md).

## Proof

$X$ [is locally connected](cw-complex-implies-locally-connected.md), [is paracompact](cw-complex-implies-paracompact.md), and [is Hausdorff](cw-complex-implies-t2.md). It follows that $X$ [is normal](paracompact-t2-implies-normal.md), [is perfectly normal](cw-complex-implies-perfectly-normal.md), and [is R₀](perfectly-normal-implies-r0.md).

It follows that $X$ [is completely regular](normal-r0-implies-completely-regular.md), [is ultranormal](ultraparacompact-implies-ultranormal.md), and [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md). It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), [is Alexandrov](locally-connected-zero-dimensional-implies-alexandrov.md), and [is T₁](t2-implies-t1.md).

It follows that $X$ [is discrete](alexandrov-t1-implies-discrete.md), [is strongly 2-homogeneous](discrete-implies-strongly-2-homogeneous.md), and [is bihomogeneous](strongly-2-homogeneous-implies-bihomogeneous.md). Thus $X$ [is homogeneous](bihomogeneous-implies-homogeneous.md). $\blacksquare$

## Examples

* [The unit interval](../spaces/unit-interval/index.md) is a CW-complex and is not homogeneous.
* [The empty space](../spaces/empty-space/index.md) is a CW-complex and is ultraparacompact.
* [The Sierpiński space](../spaces/sierpinski-space/index.md) is not homogeneous and is ultraparacompact.
