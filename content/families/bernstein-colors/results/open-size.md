---
name: 'Size of an open set'
order: 4
status: lean
lean: TopologyByExample.CDHBernstein.Bernstein.open_card
---
## Statement

Every nonempty open subset of a Bernstein set $X$ in a Polish space
without isolated points has cardinality $\mathfrak c$.

## Proof

Write the open set as $U\cap X$ with $U$ open in the ambient space.
As in the [density argument](density.md), $U$ contains an uncountable
closed set $F$. Its [trace](trace.md) on $X$ has size $\mathfrak c$,
the upper bound for the whole ambient space. $\blacksquare$
