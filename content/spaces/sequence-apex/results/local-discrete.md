---
name: 'Every nonempty open set contains a closed discrete set of size continuum'
order: 5
status: lean
lean: TopologyByExample.SequenceApex.inside
---
## Statement

Every nonempty open subset of $X$ contains a set of cardinality
$\mathfrak c$ that is closed in $X$ and discrete.

## Proof

Let $t\in\mathbb R\setminus H$. The set $C\times\{t\}$ is compact and so closed
in $Z$, and its trace on the graph is closed in $X$. The trace is discrete,
since the complement of $C\times\{t\}$ in $Z$ contains
all assigned sequences and thus gives a neighbourhood of each
point of the trace meeting it only there.

Every nonempty open set of $X$ contains the trace of a nonempty open set
of $Z$, one containing tails of the sequences assigned to a point.
The latter contains a nonempty open rectangle in the strip.
Choose $t$ in its height interval outside $H$. The part of the
graph in this rectangle at height $t$ has cardinality
$\mathfrak c$ by [large projections](large-projections.md).
It is a subset of a closed discrete space so is itself closed
and discrete in $X$. $\blacksquare$
