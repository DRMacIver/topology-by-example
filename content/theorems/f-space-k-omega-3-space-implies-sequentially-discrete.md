---
name: A space that is an F-space and a $k_{\omega,3}$-space is sequentially discrete
kind: implication
hypotheses:
- f-space
- k-omega-3-space
conclusion: sequentially-discrete
status: lean
lean: TopologyByExample.ForbiddenTriples.T717
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T717 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is an F-space](../properties/f-space.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [is sequentially discrete](../properties/sequentially-discrete.md).

## Proof

$X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), [is Hausdorff](normal-hausdorff-implies-t2.md), and [is T₁](t2-implies-t1.md). It follows that $X$ [is normal](normal-hausdorff-implies-normal.md), [is R₁](t2-implies-r1.md), and [is R₀](r1-implies-r0.md).

It follows that $X$ [is completely regular](normal-r0-implies-completely-regular.md) and [has no nontrivial convergent sequence](f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence.md). Thus $X$ [is sequentially discrete](not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is an F-space and is a $k_{\omega,3}$-space.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is an F-space and is not sequentially discrete.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,3}$-space and is not sequentially discrete.
