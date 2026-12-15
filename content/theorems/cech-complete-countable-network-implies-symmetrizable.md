---
name: A space that is Čech complete and has a countable network is symmetrizable
kind: implication
hypotheses:
- cech-complete
- countable-network
conclusion: symmetrizable
status: lean
lean: TopologyByExample.ForbiddenTriples.T504
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T504 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is Čech complete](../properties/cech-complete.md) and [has a countable network](../properties/countable-network.md), then $X$ [is symmetrizable](../properties/symmetrizable.md).

## Proof

$X$ [is Tychonoff](cech-complete-implies-tychonoff-space.md), [is completely regular](tychonoff-implies-completely-regular.md), and [is regular](completely-regular-implies-regular.md). It follows that $X$ [is hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md), [is Lindelöf](hereditarily-lindelof-implies-lindelof.md), and [is paracompact](regular-lindelof-implies-paracompact.md).

It follows that $X$ [is Hausdorff](tychonoff-implies-t2.md), [is sober](t2-implies-sober.md), and [is T₀](sober-implies-t0.md). It follows that $X$ [has a separable metrizable compression](regular-t0-countable-network-implies-separable-compression.md), [is submetrizable](separable-compression-implies-submetrizable.md), and [is metrizable](cech-complete-paracompact-submetrizable-implies-metrizable.md).

It follows that $X$ [is developable](metrizable-implies-developable.md), [is T₁](t2-implies-t1.md), and [is semimetrizable](developable-t1-implies-semimetrizable.md). Thus $X$ [is symmetrizable](semimetrizable-implies-symmetrizable.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is Čech complete and has a countable network.
* [The long circle](../spaces/long-circle/index.md) is Čech complete and is not symmetrizable.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has a countable network and is not symmetrizable.
