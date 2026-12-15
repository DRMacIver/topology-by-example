---
name: A space that is an $\aleph_0$-space and Čech complete embeds in a topological $W$-group
kind: implication
hypotheses:
- aleph-zero-space
- cech-complete
conclusion: embeds-in-w-group
status: lean
lean: TopologyByExample.ForbiddenTriples.T651
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T651 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is an $\aleph_0$-space](../properties/aleph-zero-space.md) and [is Čech complete](../properties/cech-complete.md), then $X$ [embeds in a topological $W$-group](../properties/embeds-in-w-group.md).

## Proof

$X$ [has a countable $k$-network](aleph-zero-space-implies-countable-k-network.md), [has a countable network](countable-k-network-implies-countable-network.md), and [is hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md). It follows that $X$ [is regular Hausdorff](aleph-zero-space-implies-regular-hausdorff.md), [is regular](regular-hausdorff-implies-regular.md), and [is hereditarily paracompact](hereditarily-lindelof-regular-implies-hereditarily-paracompact.md).

It follows that $X$ [is paracompact](hereditarily-paracompact-implies-paracompact.md), [is Hausdorff](regular-hausdorff-implies-t2.md), and [is sober](t2-implies-sober.md). It follows that $X$ [is T₀](sober-implies-t0.md), [has a separable metrizable compression](regular-t0-countable-network-implies-separable-compression.md), and [is submetrizable](separable-compression-implies-submetrizable.md).

It follows that $X$ [is metrizable](cech-complete-paracompact-submetrizable-implies-metrizable.md) and [is pseudometrizable](metrizable-implies-pseudometrizable.md). Thus $X$ [embeds in a topological $W$-group](pseudometrizable-implies-embeds-in-w-group.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is an $\aleph_0$-space and is Čech complete.
* [Arens space](../spaces/arens-space/index.md) is an $\aleph_0$-space and does not embed in a topological $W$-group.
* [The long circle](../spaces/long-circle/index.md) is Čech complete and does not embed in a topological $W$-group.
