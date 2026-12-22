---
name: Infinite closed sets of labels
order: 2
status: lean
lean: TopologyByExample.CylinderHeights.labels_large
---
## Statement

Every infinite closed subset of the [label space](../index.md) $H$
has cardinality at least $2^{\mathfrak c}$.

## Proof

Choose countably many distinct points of the closed set other than
$\infty$. Each of these ultrafilters contains a countable set, so
all contain the countable union $A$ of the chosen sets. Necessarily
$A$ is infinite. Restriction of ultrafilters to $A$ identifies $[A]$
with $\beta A$, a copy of $\beta\mathbb N$, since membership of any
set is determined by its intersection with $A$.

The trace of the closed set on this copy is infinite and closed, so
it [contains another such copy](../../../theorems/stone-cech-infinite-closed-copy.md)
of [cardinality $2^{\mathfrak c}$](../../stone-cech-naturals/cardinality-2-to-c.md).
$\blacksquare$
