---
name: 'Compact sets meeting prescribed rows'
order: 11
status: lean
lean: TopologyByExample.IdealPoint.Ranked.Tree.Panel.hits_iff
---
## Statement

In either $X_0$ or $X_1$, a collection of the rows
$\{t_{\alpha,n}:n\in\mathbb N\}$ can be met by a single compact
set exactly when the collection is countable.

## Proof

From countably many rows choose entries in distinct columns.
The supports of these entries are pairwise disjoint. Each
coordinate is zero except possibly once, so the chosen set
together with the zero point is compact.

In $X_1$, a compact set meeting uncountably many rows would
contain entries from uncountably many rows in one fixed column.
Its [projection](projection-hits.md) rules this out. In $X_0$
apply the [continuous map](admission-comparison.md) fixing
the array points. $\blacksquare$
