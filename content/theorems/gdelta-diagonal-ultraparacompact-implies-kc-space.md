---
name: A space that has a $G_\delta$-diagonal and is ultraparacompact is KC
kind: implication
hypotheses:
- gdelta-diagonal
- ultraparacompact
conclusion: kc-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T279
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T279 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [has a $G_\delta$-diagonal](../properties/gdelta-diagonal.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is KC](../properties/kc-space.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [has $G_\delta$ points](gdelta-diagonal-implies-gdelta-points.md). It follows that $X$ [is T₁](gdelta-points-implies-t1.md), [is R₀](t1-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), and [is T₀](t1-implies-t0.md). It follows that $X$ [is totally separated](zero-dimensional-t0-implies-totally-separated.md) and [is Hausdorff](totally-separated-implies-t2.md).

Thus $X$ [is KC](t2-implies-kc.md). $\blacksquare$

## Examples

* [The two-limit row fan](../spaces/multi-fan/index.md) has a $G_\delta$-diagonal and is not KC.
* [The space of rational numbers](../spaces/rationals/index.md) has a $G_\delta$-diagonal and is ultraparacompact.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not KC and is ultraparacompact.
