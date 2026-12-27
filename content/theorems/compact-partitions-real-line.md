---
name: Compact partitions of the real line
kind: general
concerns: {properties: [compact], spaces: [baire-space]}
status: lean
lean: TopologyByExample.CompactPartitions.exists_real
---
## Statement

Let $Y$ be a set of cardinality at least the
[compact partition number](compact-partition-number.md). There is a
function $p:\mathbb R\to Y$ all of whose fibres are compact.

## Proof

The irrationals form a nonempty $G_\delta$ in $\mathbb R$ and
are therefore Polish. Intervals with rational endpoints cut out
a clopen base. Every compact set of irrationals has empty relative
interior, since otherwise its closure in $\mathbb R$ would meet
the rationals. By the [Alexandroff–Urysohn characterisation](alexandroff-urysohn-baire-characterisation.md)
the irrationals are homeomorphic to Baire space.

Transport a compact partition of Baire space of minimum size to the
irrationals and assign distinct labels in $Y$ to its parts.
The set $Y$ is uncountable, so the rationals can also be labelled
injectively by members of $Y$. Each fibre of the resulting function
is the union of at most one compact part and at most one rational
singleton. $\blacksquare$
