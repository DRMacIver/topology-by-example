---
name: A space that is CGWH and ultraparacompact is functionally Hausdorff
kind: implication
hypotheses:
- cgwh
- ultraparacompact
conclusion: functionally-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.T474
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T474 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is CGWH](../properties/cgwh.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is functionally Hausdorff](../properties/functionally-hausdorff.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is weak Hausdorff](cgwh-implies-weak-hausdorff.md). It follows that $X$ [is T₁](weak-hausdorff-implies-t1.md), [is R₀](t1-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is T₀](t1-implies-t0.md). Thus $X$ [is functionally Hausdorff](completely-regular-t0-implies-functionally-hausdorff.md). $\blacksquare$

## Examples

* [The cross fan](../spaces/cross-fan/index.md) is CGWH and is not functionally Hausdorff.
* [The space of rational numbers](../spaces/rationals/index.md) is CGWH and is ultraparacompact.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not functionally Hausdorff and is ultraparacompact.
