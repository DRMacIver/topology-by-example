---
name: A space that has a countable $k$-network and is linearly orderable has a separable metrizable compression
kind: implication
hypotheses:
- countable-k-network
- linearly-orderable
conclusion: separable-compression
status: lean
lean: TopologyByExample.ForbiddenTriples.T166
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T166 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [has a countable $k$-network](../properties/countable-k-network.md) and [is linearly orderable](../properties/linearly-orderable.md), then $X$ [has a separable metrizable compression](../properties/separable-compression.md).

## Proof

$X$ [is Hausdorff](linearly-orderable-implies-t2.md), [is T₁](t2-implies-t1.md), and [is completely normal](linearly-orderable-implies-completely-normal.md). It follows that $X$ [is normal](completely-normal-implies-normal.md), [is pseudonormal](normal-implies-pseudonormal.md), and [is regular](t1-pseudonormal-implies-regular.md).

It follows that $X$ [is sober](t2-implies-sober.md), [is T₀](sober-implies-t0.md), and [has a countable network](countable-k-network-implies-countable-network.md). Thus $X$ [has a separable metrizable compression](regular-t0-countable-network-implies-separable-compression.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) has a countable $k$-network and is linearly orderable.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has a countable $k$-network and does not have a separable metrizable compression.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is linearly orderable and does not have a separable metrizable compression.
