---
name: A space that is metrizable and strategically Menger is σ-compact
kind: implication
hypotheses:
- metrizable
- strategically-menger
conclusion: sigma-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T016
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T016 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is metrizable](../properties/metrizable.md) and [is strategically Menger](../properties/strategically-menger.md), then $X$ [is σ-compact](../properties/sigma-compact.md).

## Proof

$X$ [is regular](metrizable-implies-regular.md), [is perfectly normal](metrizable-implies-perfectly-normal.md), and [is a $G_\delta$ space](perfectly-normal-implies-gdelta-space.md). It follows that $X$ [is Menger](strategically-menger-implies-menger.md), [is Lindelöf](menger-implies-lindelof.md), and [is hereditarily Lindelöf](gdelta-space-lindelof-implies-hereditarily-lindelof.md).

Thus $X$ [is σ-compact](regular-hereditarily-lindelof-strategically-menger-implies-sigma-compact.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is metrizable and is not σ-compact.
* [The circle](../spaces/circle/index.md) is metrizable and is strategically Menger.
* [The Dieudonné plank on the reals](../spaces/dieudonne-plank/index.md) is not σ-compact and is strategically Menger.
