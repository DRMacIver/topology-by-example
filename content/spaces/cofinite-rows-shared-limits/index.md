---
name: Cofinite rows with shared limits
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RowLimits.Shared
  module: TopologyByExample.Spaces.CofiniteRowExamples
forms:
  subject: the cofinite rows with shared limits
---
## Definition

Put $I=\mathcal P(\mathcal P(\mathbb R))$. Take the sum of copies
$R_i=\{i\}\times\mathbb N$ of the
[cofinite natural numbers](../cofinite-naturals/index.md) for $i\in I$.
Adjoin a point $p_j$ for each $j\in I$, with basic neighbourhoods
$$
\{p_j\}\cup\{(i,n):i\in I,\ n\ge k\},\qquad k\in\mathbb N.
$$
The traces on rows are cofinite and the larger of two thresholds
gives the intersection at the same point.

## Description

The rows give an [uncountable disjoint family of open sets](countable-chain-condition.md),
but every neighbourhood of an added point is dense. This makes the
space [quasi-H-closed](quasi-h-closed.md). It is also
[compact-bounded](compact-bounded.md) and
[$\sigma$-closed-discrete](sigma-closed-discrete.md).
