---
name: A space that is Čech complete and has a countable $k$-network has a $G_\delta$-diagonal
kind: implication
hypotheses:
- cech-complete
- countable-k-network
conclusion: gdelta-diagonal
status: lean
lean: TopologyByExample.ForbiddenTriples.T787
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T787 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is Čech complete](../properties/cech-complete.md) and [has a countable $k$-network](../properties/countable-k-network.md), then $X$ [has a $G_\delta$-diagonal](../properties/gdelta-diagonal.md).

## Proof

$X$ [is Tychonoff](cech-complete-implies-tychonoff-space.md), [is completely regular](tychonoff-implies-completely-regular.md), and [is regular](completely-regular-implies-regular.md). It follows that $X$ [is Hausdorff](tychonoff-implies-t2.md), [is sober](t2-implies-sober.md), and [is T₀](sober-implies-t0.md).

It follows that $X$ [has a countable network](countable-k-network-implies-countable-network.md), [has a separable metrizable compression](regular-t0-countable-network-implies-separable-compression.md), and [is submetrizable](separable-compression-implies-submetrizable.md). Thus $X$ [has a $G_\delta$-diagonal](submetrizable-implies-gdelta-diagonal.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is Čech complete and has a countable $k$-network.
* [The long circle](../spaces/long-circle/index.md) is Čech complete and does not have a $G_\delta$-diagonal.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has a countable $k$-network and does not have a $G_\delta$-diagonal.
