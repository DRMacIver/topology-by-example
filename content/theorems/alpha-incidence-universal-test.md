---
name: 'One family of labels tests the entire incidence rank'
kind: general
status: lean
lean: TopologyByExample.Alpha.Overlap.Universal.onFamily
---
## Statement

Let $\mathcal U$ be
[universal at $\kappa$](alpha-incidence-universal.md). An array
has [incidence rank](alpha-incidence-compact-rank.md) at most
$\kappa$ if and only if it
[admits labels in $\mathcal U$](alpha-incidence-labels.md).

## Proof

*From the rank to labels.* The array's
[nerve has rank at most $\kappa$](alpha-incidence-nerve.md).
Its faces can therefore be [mapped increasingly](alpha-incidence-embedding.md)
into $\mathcal U$, since the latter has rank $\kappa$ on every
infinite restriction.

*From labels to the rank.* Pull a ranking of $\mathcal U$ back to
the nerve along the given map of labels. The map is injective, so
proper extensions remain proper. Apply the
[nerve theorem](alpha-incidence-nerve.md) again. $\blacksquare$
