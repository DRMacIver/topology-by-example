---
name: 'Closed discrete sets in every open set'
order: 5
status: lean
lean: TopologyByExample.SequenceApex.inside
---
## Statement

Every nonempty open subset of $X$ contains a set of cardinality
$\mathfrak c$ that is closed in $X$ and discrete.

## Proof

For $t\notin H$ the trace of $C\times\{t\}$ on the graph is
closed in $X$ since the whole line is compact in $Z$.
It is discrete. The ambient complement of the line contains
all assigned sequences and thus gives a neighbourhood of each
point of the trace meeting it only there.

Every nonempty refined open set contains the trace of a nonempty
ambient open set since the designated sequences have nonempty tails.
The latter contains a nonempty open rectangle in the strip.
Choose $t$ in its height interval outside $H$. The part of the
graph in this rectangle at height $t$ has cardinality
$\mathfrak c$ by [large projections](large-projections.md).
It is a subset of a closed discrete space so is itself closed
and discrete in $X$. $\blacksquare$
