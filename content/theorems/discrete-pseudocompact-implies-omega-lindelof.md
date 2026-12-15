---
name: A space that is discrete and pseudocompact is ω-Lindelöf
kind: implication
hypotheses:
- discrete
- pseudocompact
conclusion: omega-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T840
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T840 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is discrete](../properties/discrete.md) and [is pseudocompact](../properties/pseudocompact.md), then $X$ [is ω-Lindelöf](../properties/omega-lindelof.md).

## Proof

$X$ [is a CW-complex](discrete-implies-cw-complex.md), [is paracompact](cw-complex-implies-paracompact.md), and [is metacompact](paracompact-implies-metacompact.md). It follows that $X$ [is metrizable](discrete-implies-metrizable.md), [is regular](metrizable-implies-regular.md), and [is weakly locally compact](discrete-implies-weakly-locally-compact.md).

It follows that $X$ [is completely regular](regular-weakly-locally-compact-implies-completely-regular.md), [is fully T₄](discrete-implies-fully-t4.md), and [is countably paracompact](fully-t4-implies-countably-paracompact.md). It follows that $X$ [is countably compact](pseudocompact-countably-paracompact-countably-compact.md), [is compact](metacompact-countably-compact-implies-compact.md), and [is Hausdorff](cw-complex-implies-t2.md).

It follows that $X$ [is scattered](discrete-implies-scattered.md), [is perfectly normal](cw-complex-implies-perfectly-normal.md), and [is linearly orderable](discrete-implies-linearly-orderable.md). It follows that $X$ [is first countable](linearly-orderable-perfectly-normal-implies-first-countable.md), [is countable](compact-t2-scattered-first-countable-implies-countable.md), and [is ω-Rothberger](countable-implies-omega-rothberger.md).

It follows that $X$ [is ω-Menger](omega-rothberger-implies-omega-menger.md). Thus $X$ [is ω-Lindelöf](omega-menger-implies-omega-lindelof.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is discrete and is not ω-Lindelöf.
* [The empty space](../spaces/empty-space/index.md) is discrete and is pseudocompact.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not ω-Lindelöf and is pseudocompact.
