---
name: A space that has closed retracts and is ultraparacompact is Tychonoff
kind: implication
hypotheses:
- closed-retracts
- ultraparacompact
conclusion: tychonoff-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T492
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T492 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has closed retracts](../properties/closed-retracts.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is Tychonoff](../properties/tychonoff-space.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is T₁](closed-retracts-implies-t1.md). It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is T₀](t1-implies-t0.md).

It follows that $X$ [is functionally Hausdorff](completely-regular-t0-implies-functionally-hausdorff.md), [is Urysohn](functionally-hausdorff-implies-urysohn.md), and [is Hausdorff](urysohn-implies-t2.md). Thus $X$ [is Tychonoff](conditions-imply-tychonoff.md). $\blacksquare$

## Examples

* [Misra’s $E_0$](../spaces/misra-e0/index.md) has closed retracts and is not Tychonoff.
* [The space of rational numbers](../spaces/rationals/index.md) has closed retracts and is ultraparacompact.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not Tychonoff and is ultraparacompact.
