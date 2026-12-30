---
name: 'Approaching a common boundary from both sides'
order: 3
status: lean
lean: TopologyByExample.SequenceApex.boundary
---
## Statement

Let $U,V$ be open in $Z$, with closures covering $Z$.
Suppose a vertical line in the strip meets both.
Some graph point has one of its external sequences entirely in $U$
and the other entirely in $V$.

## Proof

The label projections of the parts of $U$ and $V$ in the strip
are open. Their intersection is nonempty, so has cardinality
$\mathfrak c$. For each label in it the two closures cover the
corresponding vertical line and each meets that line. As the line
is connected, the closures meet there.

Choose such a label outside $D$ and any prescribed set of fewer
than $\mathfrak c$ labels. At a point of the common closure on its
line, there are sequences converging to it from $U\cap(D\times H)$
and $V\cap(D\times H)$, by openness and density. Thus the first
type of choice [in the construction](../index.md) applies. $\blacksquare$
