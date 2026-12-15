---
name: A space that is metrizable and strategically Rothberger is σ-compact
kind: implication
hypotheses:
- metrizable
- strategically-rothberger
conclusion: sigma-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T676
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T676 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is metrizable](../properties/metrizable.md) and [is strategically Rothberger](../properties/strategically-rothberger.md), then $X$ [is σ-compact](../properties/sigma-compact.md).

## Proof

$X$ [is regular](metrizable-implies-regular.md), [is perfectly normal](metrizable-implies-perfectly-normal.md), and [is a $G_\delta$ space](perfectly-normal-implies-gdelta-space.md). It follows that $X$ [is Rothberger](strategically-rothberger-implies-rothberger.md), [is Menger](rothberger-implies-menger.md), and [is Lindelöf](menger-implies-lindelof.md).

It follows that $X$ [is hereditarily Lindelöf](gdelta-space-lindelof-implies-hereditarily-lindelof.md) and [is strategically Menger](strategically-rothberger-implies-strategically-menger.md). Thus $X$ [is σ-compact](regular-hereditarily-lindelof-strategically-menger-implies-sigma-compact.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is metrizable and is not σ-compact.
* [The space of rational numbers](../spaces/rationals/index.md) is metrizable and is strategically Rothberger.
* [The Dieudonné plank on the reals](../spaces/dieudonne-plank/index.md) is not σ-compact and is strategically Rothberger.
