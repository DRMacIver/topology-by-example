---
name: A space that is CGWH and ultraparacompact is totally path disconnected
kind: implication
hypotheses:
- cgwh
- ultraparacompact
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.ForbiddenTriples.T846
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T846 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is CGWH](../properties/cgwh.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is weak Hausdorff](cgwh-implies-weak-hausdorff.md). It follows that $X$ [is T₁](weak-hausdorff-implies-t1.md), [is R₀](t1-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), and [is T₀](t1-implies-t0.md). It follows that $X$ [is totally separated](zero-dimensional-t0-implies-totally-separated.md) and [is totally disconnected](totally-separated-implies-totally-disconnected.md).

Thus $X$ [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is CGWH and is not totally path disconnected.
* [The space of rational numbers](../spaces/rationals/index.md) is CGWH and is ultraparacompact.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not totally path disconnected and is ultraparacompact.
