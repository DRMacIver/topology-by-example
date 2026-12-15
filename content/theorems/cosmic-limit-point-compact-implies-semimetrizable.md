---
name: A space that is cosmic and limit point compact is semimetrizable
kind: implication
hypotheses:
- cosmic
- limit-point-compact
conclusion: semimetrizable
status: lean
lean: TopologyByExample.ForbiddenTriples.T118
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T118 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [is cosmic](../properties/cosmic.md) and [is limit point compact](../properties/limit-point-compact.md), then $X$ [is semimetrizable](../properties/semimetrizable.md).

## Proof

$X$ [is regular Hausdorff](cosmic-implies-regular-hausdorff.md), [is Hausdorff](regular-hausdorff-implies-t2.md), and [is T₁](t2-implies-t1.md). It follows that $X$ [is countably compact](t1-limit-point-compact-implies-countably-compact.md), [is regular](regular-hausdorff-implies-regular.md), and [has a countable network](cosmic-implies-countable-network.md).

It follows that $X$ [is hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md), [is Lindelöf](hereditarily-lindelof-implies-lindelof.md), and [is normal](regular-lindelof-implies-normal.md). It follows that $X$ [is paracompact](regular-lindelof-implies-paracompact.md), [is fully T₄](normal-paracompact-implies-fully-t4.md), and [is compact](countably-compact-fully-t4-implies-compact.md).

It follows that $X$ [is weakly locally compact](compact-implies-weakly-locally-compact.md), [is Čech complete](weakly-locally-compact-t2-implies-cech-complete.md), and [is sober](t2-implies-sober.md). It follows that $X$ [is T₀](sober-implies-t0.md), [has a separable metrizable compression](regular-t0-countable-network-implies-separable-compression.md), and [is submetrizable](separable-compression-implies-submetrizable.md).

It follows that $X$ [is metrizable](cech-complete-paracompact-submetrizable-implies-metrizable.md) and [is developable](metrizable-implies-developable.md). Thus $X$ [is semimetrizable](developable-t1-implies-semimetrizable.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is cosmic and is limit point compact.
* [Arens space](../spaces/arens-space/index.md) is cosmic and is not semimetrizable.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is limit point compact and is not semimetrizable.
