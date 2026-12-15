---
name: A space that is cosmic and a $k_3$-space is sequential
kind: implication
hypotheses:
- cosmic
- k3-space
conclusion: sequential
status: lean
lean: TopologyByExample.ForbiddenTriples.T075
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T075 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is cosmic](../properties/cosmic.md) and [is a $k_3$-space](../properties/k3-space.md), then $X$ [is sequential](../properties/sequential.md).

## Proof

$X$ [is compactly generated](k3-space-implies-k2-space.md), [is a $k_1$-space](k2-space-implies-k1-space.md), and [is regular Hausdorff](cosmic-implies-regular-hausdorff.md). It follows that $X$ [is regular](regular-hausdorff-implies-regular.md), [is Hausdorff](regular-hausdorff-implies-t2.md), and [is sober](t2-implies-sober.md).

It follows that $X$ [is T₀](sober-implies-t0.md), [has a countable network](cosmic-implies-countable-network.md), and [has a separable metrizable compression](regular-t0-countable-network-implies-separable-compression.md). It follows that $X$ [is submetrizable](separable-compression-implies-submetrizable.md).

Thus $X$ [is sequential](k1-space-submetrizable-implies-sequential.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is cosmic and is a $k_3$-space.
* [Appert space](../spaces/appert-space/index.md) is cosmic and is not sequential.
* [The long circle](../spaces/long-circle/index.md) is a $k_3$-space and is not sequential.
