---
name: A space that is semimetrizable and ultraparacompact is sober
kind: implication
hypotheses:
- semimetrizable
- ultraparacompact
conclusion: sober
status: lean
lean: TopologyByExample.ForbiddenTriples.T393
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T393 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is semimetrizable](../properties/semimetrizable.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is sober](../properties/sober.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is symmetrizable](semimetrizable-implies-symmetrizable.md). It follows that $X$ [is T₁](symmetrizable-implies-t1.md), [is R₀](t1-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), and [is T₀](t1-implies-t0.md). It follows that $X$ [is totally separated](zero-dimensional-t0-implies-totally-separated.md) and [is Hausdorff](totally-separated-implies-t2.md).

Thus $X$ [is sober](t2-implies-sober.md). $\blacksquare$

## Examples

* [The coherent row fan](../spaces/coherent-fan/index.md) is semimetrizable and is not sober.
* [The space of rational numbers](../spaces/rationals/index.md) is semimetrizable and is ultraparacompact.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not sober and is ultraparacompact.
