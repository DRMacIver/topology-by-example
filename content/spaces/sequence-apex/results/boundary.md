---
name: 'If the closures of two open sets cover the compactified strip and both sets meet one vertical line, some graph point has a sequence in each'
order: 3
status: lean
lean: TopologyByExample.SequenceApex.boundary
---
## Statement

In the notation of the [definition](../index.md), let $U,V$ be open in $Z$,
with closures covering $Z$. Suppose a vertical line $\{q\}\times\mathbb R$
meets both. Some graph point has one of its external sequences entirely in $U$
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
and $V\cap(D\times H)$, by openness and density. Thus the choice in the first family for the pair $U,V$ is required, and
the chosen entry is as claimed. $\blacksquare$
