---
name: Assigning distinct coordinates to closed families
order: 1
status: lean
lean: TopologyByExample.UltraHeights.existence
---
## Statement

The [construction](../index.md) admits a choice of pairwise distinct
coordinates $x_E\in E_0$ for all the indicated families $E$.

## Proof

The basic clopen sets of $H=\beta\mathbb N$ are indexed by subsets
of $\mathbb N$, so there are at most $2^{\mathfrak c}$ closed sets.
Taking countable sequences preserves this cardinal bound.

Every infinite closed set in $H$ [contains a copy of $H$](../../../theorems/stone-cech-infinite-closed-copy.md),
which has [cardinality $2^{\mathfrak c}$](../../stone-cech-naturals/cardinality-2-to-c.md).
Thus every $E_0$ is at least as large as the collection of families.
The [distinct representatives lemma](../../../theorems/distinct-large-representatives.md)
applies. $\blacksquare$
