---
name: A space that is ultraparacompact and weak Hausdorff is sober
kind: implication
hypotheses:
- ultraparacompact
- weak-hausdorff
conclusion: sober
status: lean
lean: TopologyByExample.ForbiddenTriples.T229
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T229 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is ultraparacompact](../properties/ultraparacompact.md) and [is weak Hausdorff](../properties/weak-hausdorff.md), then $X$ [is sober](../properties/sober.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is T₁](weak-hausdorff-implies-t1.md). It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md).

It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), [is T₀](t1-implies-t0.md), and [is totally separated](zero-dimensional-t0-implies-totally-separated.md). It follows that $X$ [is Hausdorff](totally-separated-implies-t2.md).

Thus $X$ [is sober](t2-implies-sober.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not sober and is ultraparacompact.
* [Van Douwen's space](../spaces/van-douwen-space/index.md) is not sober and is weak Hausdorff.
* [The space of rational numbers](../spaces/rationals/index.md) is ultraparacompact and is weak Hausdorff.
