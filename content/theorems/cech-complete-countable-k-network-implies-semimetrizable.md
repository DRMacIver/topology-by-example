---
name: A space that is Čech complete and has a countable $k$-network is semimetrizable
kind: implication
hypotheses:
- cech-complete
- countable-k-network
conclusion: semimetrizable
status: lean
lean: TopologyByExample.ForbiddenTriples.T648
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T648 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is Čech complete](../properties/cech-complete.md) and [has a countable $k$-network](../properties/countable-k-network.md), then $X$ [is semimetrizable](../properties/semimetrizable.md).

## Proof

$X$ [is Tychonoff](cech-complete-implies-tychonoff-space.md), [is completely regular](tychonoff-implies-completely-regular.md), and [is regular](completely-regular-implies-regular.md). It follows that $X$ [has a countable network](countable-k-network-implies-countable-network.md), [is hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md), and [is Lindelöf](hereditarily-lindelof-implies-lindelof.md).

It follows that $X$ [is paracompact](regular-lindelof-implies-paracompact.md), [is Hausdorff](tychonoff-implies-t2.md), and [is sober](t2-implies-sober.md). It follows that $X$ [is T₀](sober-implies-t0.md), [has a separable metrizable compression](regular-t0-countable-network-implies-separable-compression.md), and [is submetrizable](separable-compression-implies-submetrizable.md).

It follows that $X$ [is metrizable](cech-complete-paracompact-submetrizable-implies-metrizable.md), [is developable](metrizable-implies-developable.md), and [is T₁](t2-implies-t1.md). Thus $X$ [is semimetrizable](developable-t1-implies-semimetrizable.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is Čech complete and has a countable $k$-network.
* [The long circle](../spaces/long-circle/index.md) is Čech complete and is not semimetrizable.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has a countable $k$-network and is not semimetrizable.
