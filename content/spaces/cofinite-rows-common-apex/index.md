---
name: Cofinite rows with one common limit
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RowLimits.Apex
  module: TopologyByExample.Spaces.CofiniteRowsApex
forms:
  subject: the space of cofinite rows with one common limit
---
## Definition

Let $I=\mathcal P(\mathcal P(\mathbb R))$. Start with the
topological sum of copies $R_i=\{i\}\times\mathbb N$ of the
[cofinite natural numbers](../cofinite-naturals/index.md)
for $i\in I$. Adjoin one point $p$ with basic neighbourhoods
$$
T_n=\{p\}\cup\{(i,k):i\in I,\ k\ge n\},\qquad n\in\mathbb N.
$$
These neighbourhoods are nested and their traces on each row
are open.

## Description

With only one common limit, the space admits a
[σ-disjoint base](sigma-disjoint-base.md). Every neighbourhood of
$p$ is dense, so the space is [quasi-H-closed](quasi-h-closed.md).
But a point selection whose star covers the space for the cover
by $T_1$ and the rows must meet every row. This prevents
[strong star-Lindelöfness](strongly-star-lindelof.md).

Compare the space with
[many points sharing all the rows](../cofinite-rows-shared-limits/index.md).
