---
name: A space that is pseudometrizable and strategically Rothberger is σ-relatively compact
kind: implication
hypotheses:
- pseudometrizable
- strategically-rothberger
conclusion: sigma-relatively-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T169
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T169 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is pseudometrizable](../properties/pseudometrizable.md) and [is strategically Rothberger](../properties/strategically-rothberger.md), then $X$ [is σ-relatively compact](../properties/sigma-relatively-compact.md).

## Proof

$X$ [is regular](pseudometrizable-implies-regular.md), [is perfectly normal](pseudometrizable-implies-perfectly-normal.md), and [is a $G_\delta$ space](perfectly-normal-implies-gdelta-space.md). It follows that $X$ [is Rothberger](strategically-rothberger-implies-rothberger.md), [is Menger](rothberger-implies-menger.md), and [is Lindelöf](menger-implies-lindelof.md).

It follows that $X$ [is hereditarily Lindelöf](gdelta-space-lindelof-implies-hereditarily-lindelof.md), [is strategically Menger](strategically-rothberger-implies-strategically-menger.md), and [is σ-compact](regular-hereditarily-lindelof-strategically-menger-implies-sigma-compact.md). Thus $X$ [is σ-relatively compact](sigma-compact-implies-sigma-relatively-compact.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is pseudometrizable and is not σ-relatively compact.
* [The space of rational numbers](../spaces/rationals/index.md) is pseudometrizable and is strategically Rothberger.
* [The cocountable topology on $\mathbb{R}$](../spaces/cocountable-reals/index.md) is not σ-relatively compact and is strategically Rothberger.
