---
name: A space that is countable and a $k_{\omega,3}$-space is sequential
kind: implication
hypotheses:
- countable
- k-omega-3-space
conclusion: sequential
status: lean
lean: TopologyByExample.ForbiddenTriples.T670
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T670 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is countable](../properties/countable.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [is sequential](../properties/sequential.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is a $k_1$-space](k-omega-1-space-implies-k1-space.md), and [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md). It follows that $X$ [is normal](normal-hausdorff-implies-normal.md), [is Hausdorff](normal-hausdorff-implies-t2.md), and [is R₁](t2-implies-r1.md).

It follows that $X$ [is R₀](r1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is sober](t2-implies-sober.md). It follows that $X$ [is T₀](sober-implies-t0.md), [is functionally Hausdorff](completely-regular-t0-implies-functionally-hausdorff.md), and [is submetrizable](countable-functionally-hausdorff-implies-submetrizable.md).

Thus $X$ [is sequential](k1-space-submetrizable-implies-sequential.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is countable and is a $k_{\omega,3}$-space.
* [Appert space](../spaces/appert-space/index.md) is countable and is not sequential.
* [The long circle](../spaces/long-circle/index.md) is a $k_{\omega,3}$-space and is not sequential.
