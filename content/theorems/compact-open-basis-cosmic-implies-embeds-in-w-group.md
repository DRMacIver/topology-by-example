---
name: A space that has a basis of compact open sets and is cosmic embeds in a topological $W$-group
kind: implication
hypotheses:
- compact-open-basis
- cosmic
conclusion: embeds-in-w-group
status: lean
lean: TopologyByExample.ForbiddenTriples.T329
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T329 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [has a basis of compact open sets](../properties/compact-open-basis.md) and [is cosmic](../properties/cosmic.md), then $X$ [embeds in a topological $W$-group](../properties/embeds-in-w-group.md).

## Proof

$X$ [is locally compact](compact-open-basis-implies-locally-compact.md), [is weakly locally compact](locally-compact-implies-weakly-locally-compact.md), and [is regular Hausdorff](cosmic-implies-regular-hausdorff.md). It follows that $X$ [is Hausdorff](regular-hausdorff-implies-t2.md), [is Čech complete](weakly-locally-compact-t2-implies-cech-complete.md), and [is regular](regular-hausdorff-implies-regular.md).

It follows that $X$ [has a countable network](cosmic-implies-countable-network.md), [is hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md), and [is Lindelöf](hereditarily-lindelof-implies-lindelof.md). It follows that $X$ [is paracompact](regular-lindelof-implies-paracompact.md), [is sober](t2-implies-sober.md), and [is T₀](sober-implies-t0.md).

It follows that $X$ [has a separable metrizable compression](regular-t0-countable-network-implies-separable-compression.md), [is submetrizable](separable-compression-implies-submetrizable.md), and [is metrizable](cech-complete-paracompact-submetrizable-implies-metrizable.md). It follows that $X$ [is pseudometrizable](metrizable-implies-pseudometrizable.md).

Thus $X$ [embeds in a topological $W$-group](pseudometrizable-implies-embeds-in-w-group.md). $\blacksquare$

## Examples

* [The Cantor set](../spaces/cantor-set/index.md) has a basis of compact open sets and is cosmic.
* [The Sierpiński space](../spaces/sierpinski-space/index.md) has a basis of compact open sets and does not embed in a topological $W$-group.
* [Arens space](../spaces/arens-space/index.md) is cosmic and does not embed in a topological $W$-group.
