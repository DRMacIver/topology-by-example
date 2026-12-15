---
name: A space that is locally orderable and ultraparacompact is KC
kind: implication
hypotheses:
- locally-orderable
- ultraparacompact
conclusion: kc-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T599
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T599 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is locally orderable](../properties/locally-orderable.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is KC](../properties/kc-space.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is locally Hausdorff](locally-orderable-implies-locally-hausdorff.md). It follows that $X$ [is T₁](locally-hausdorff-implies-t1.md), [is R₀](t1-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), and [is T₀](t1-implies-t0.md). It follows that $X$ [is totally separated](zero-dimensional-t0-implies-totally-separated.md) and [is Hausdorff](totally-separated-implies-t2.md).

Thus $X$ [is KC](t2-implies-kc.md). $\blacksquare$

## Examples

* [Lattice with two limit points](../spaces/two-limit-lattice/index.md) is not KC and is locally orderable.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not KC and is ultraparacompact.
* [The space of rational numbers](../spaces/rationals/index.md) is locally orderable and is ultraparacompact.
