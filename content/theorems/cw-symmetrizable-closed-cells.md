---
name: Symmetrizability of a CW-complex in terms of its closed cells
kind: general
concerns:
  properties: [cw-complex, symmetrizable, weakly-first-countable]
status: lean
lean: TopologyByExample.CWComplexes.cw_symmetrizable_iff_pointFinite_closedCells
---
## Statement

A [CW-complex](../properties/cw-complex.md) is
[symmetrizable](../properties/symmetrizable.md) exactly when each
point belongs to only finitely many closed cells.

## Proof

If the closed cells form a point-finite family, the quotient map
from the disjoint sum of the characteristic balls has compact
fibres. Each fibre is a finite union of closed subsets of compact
balls. The disjoint sum is metrizable, so
[the quotient is symmetrizable](symmetrizable-metric-compact-fibres.md).

Conversely symmetrizability implies
[weak first countability](symmetrizable-implies-weakly-first-countable.md).
In a Hausdorff space with decreasing weak bases $V_n(x)$, each
$V_n(x)$ contains the tail of every sequence converging to $x$.
Indeed, otherwise a subsequence outside $V_n(x)$ has a range $D$
with $D\cup\{x\}$ compact and closed. The complement of $D$
passes the weak base test at $x$ by $V_n(x)$ and elsewhere by
openness of the complement of $D\cup\{x\}$. This contradicts
convergence.

Every point of a closed cell is a sequential limit from the open
cell, by the characteristic map. If $x$ belonged to infinitely
many closed cells, we could choose $x_n\in V_n(x)$ from distinct
open cells. Then $x_n\to x$, and this sequence with its limit is
a compact set meeting infinitely many open cells, a contradiction.
$\blacksquare$
