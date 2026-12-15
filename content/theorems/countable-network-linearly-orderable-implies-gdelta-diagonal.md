---
name: A space that has a countable network and is linearly orderable has a $G_\delta$-diagonal
kind: implication
hypotheses:
- countable-network
- linearly-orderable
conclusion: gdelta-diagonal
status: lean
lean: TopologyByExample.ForbiddenTriples.T495
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T495 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [has a countable network](../properties/countable-network.md) and [is linearly orderable](../properties/linearly-orderable.md), then $X$ [has a $G_\delta$-diagonal](../properties/gdelta-diagonal.md).

## Proof

$X$ [is Hausdorff](linearly-orderable-implies-t2.md), [is T₁](t2-implies-t1.md), and [is completely normal](linearly-orderable-implies-completely-normal.md). It follows that $X$ [is normal](completely-normal-implies-normal.md), [is pseudonormal](normal-implies-pseudonormal.md), and [is regular](t1-pseudonormal-implies-regular.md).

It follows that $X$ [is sober](t2-implies-sober.md), [is T₀](sober-implies-t0.md), and [has a separable metrizable compression](regular-t0-countable-network-implies-separable-compression.md). It follows that $X$ [is submetrizable](separable-compression-implies-submetrizable.md).

Thus $X$ [has a $G_\delta$-diagonal](submetrizable-implies-gdelta-diagonal.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has a countable network and does not have a $G_\delta$-diagonal.
* [The space of rational numbers](../spaces/rationals/index.md) has a countable network and is linearly orderable.
* [The closed long ray](../spaces/closed-long-ray/index.md) does not have a $G_\delta$-diagonal and is linearly orderable.
