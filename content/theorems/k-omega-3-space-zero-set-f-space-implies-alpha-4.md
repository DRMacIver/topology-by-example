---
name: A space that is a $k_{\omega,3}$-space and an F-space in the zero-set sense is $\alpha_{4}$
kind: implication
hypotheses:
- k-omega-3-space
- zero-set-f-space
conclusion: alpha-4
status: lean
lean: TopologyByExample.ForbiddenTriples.T064
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T064 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [is an F-space in the zero-set sense](../properties/zero-set-f-space.md), then $X$ [is $\alpha_{4}$](../properties/alpha-4.md).

## Proof

$X$ [is an F-space](zero-set-f-space-implies-f-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is normal](normal-hausdorff-implies-normal.md). It follows that $X$ [is Hausdorff](normal-hausdorff-implies-t2.md), [is R₁](t2-implies-r1.md), and [is R₀](r1-implies-r0.md).

It follows that $X$ [is completely regular](normal-r0-implies-completely-regular.md), [has no nontrivial convergent sequence](f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence.md), and [is $\alpha_{1}$](not-has-nontrivial-convergent-sequence-implies-alpha-1.md). It follows that $X$ [is $\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md), [is $\alpha_{2}$](alpha-1-5-implies-alpha-2.md), and [is $\alpha_{3}$](alpha-2-implies-alpha-3.md).

Thus $X$ [is $\alpha_{4}$](alpha-3-implies-alpha-4.md). $\blacksquare$

## Examples

* [The continuum cube](../spaces/continuum-cube/index.md) is not $\alpha_{4}$ and is a $k_{\omega,3}$-space.
* [The one-point compactification of the rationals](../spaces/opc-rationals/index.md) is not $\alpha_{4}$ and is an F-space in the zero-set sense.
* [The empty space](../spaces/empty-space/index.md) is a $k_{\omega,3}$-space and is an F-space in the zero-set sense.
