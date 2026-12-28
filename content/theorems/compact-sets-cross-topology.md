---
name: Compact sets in the cross topology
kind: general
concerns:
  properties: [compact, t1]
status: lean
lean: TopologyByExample.CrossTopology.isCompact_iff
references:
  - source: karlova-mykhaylyuk-2016-cross
    locator: '§2, Propositions 2.1–2.4'
---
## Statement

Let $X$ and $Y$ be [$T_1$ spaces](../properties/t1.md). In the **cross topology**
on $X\times Y$, a set is open if and only if every section along a coordinate
line is open in the corresponding factor.

A set $K$ is compact in the cross topology if and only if it is compact
in the product topology and finitely many coordinate lines cover $K$.

## Proof

*Compactness on finitely many lines gives compactness in the cross topology.*
Each line is closed in the product. Hence the trace of a
product-compact $K$ on a line is compact there, and remains compact in
the cross topology since the parametrisation of the line is continuous.
Take the union of the finitely many traces covering $K$.

*Compactness in the cross topology gives both conditions.*
The coordinate projections are continuous, so compactness in the cross topology
implies compactness in the product. If finitely many lines did not suffice,
one could choose a sequence of points of $K$, at each step avoiding every
row and column already used. Every subset of this sequence's range is closed
in the cross topology, since each of its sections has at most one point.
This gives an infinite closed discrete subset of a compact space.
$\blacksquare$
