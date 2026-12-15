---
name: A space that is an $\aleph_0$-space and core-compact is Polish
kind: implication
hypotheses:
- aleph-zero-space
- core-compact
conclusion: polish
status: lean
lean: TopologyByExample.ForbiddenTriples.T106
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T106 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is an $\aleph_0$-space](../properties/aleph-zero-space.md) and [is core-compact](../properties/core-compact.md), then $X$ [is Polish](../properties/polish.md).

## Proof

$X$ [has a countable $k$-network](aleph-zero-space-implies-countable-k-network.md), [has a countable network](countable-k-network-implies-countable-network.md), and [is hereditarily separable](countable-network-implies-hereditarily-separable.md). It follows that $X$ [is separable](hereditarily-separable-implies-separable.md), [is regular Hausdorff](aleph-zero-space-implies-regular-hausdorff.md), and [is regular](regular-hausdorff-implies-regular.md).

It follows that $X$ [is well-filtered](regular-implies-well-filtered.md), [is locally compact](well-filtered-core-compact-implies-locally-compact.md), and [is weakly locally compact](locally-compact-implies-weakly-locally-compact.md). It follows that $X$ [is Hausdorff](regular-hausdorff-implies-t2.md), [is Čech complete](weakly-locally-compact-t2-implies-cech-complete.md), and [is hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md).

It follows that $X$ [is hereditarily paracompact](hereditarily-lindelof-regular-implies-hereditarily-paracompact.md), [is paracompact](hereditarily-paracompact-implies-paracompact.md), and [is sober](t2-implies-sober.md). It follows that $X$ [is T₀](sober-implies-t0.md), [has a separable metrizable compression](regular-t0-countable-network-implies-separable-compression.md), and [is submetrizable](separable-compression-implies-submetrizable.md).

It follows that $X$ [is metrizable](cech-complete-paracompact-submetrizable-implies-metrizable.md) and [is completely metrizable](metrizable-weakly-locally-compact-implies-completely-metrizable.md). Thus $X$ [is Polish](conditions-imply-polish.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is an $\aleph_0$-space and is core-compact.
* [The space of rational numbers](../spaces/rationals/index.md) is an $\aleph_0$-space and is not Polish.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is core-compact and is not Polish.
