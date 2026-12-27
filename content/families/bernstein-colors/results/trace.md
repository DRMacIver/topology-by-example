---
name: 'Size of the trace on a closed set'
order: 2
status: lean
lean: TopologyByExample.CDHBernstein.Bernstein.trace
---
## Statement

For any Bernstein set $X$ in a Polish space and any uncountable closed
subset $F$ of that space, $|F\cap X|=\mathfrak c$.

## Proof

In a [Cantor square](two-cantor.md) inside $F$, fix the first
coordinate and vary the second. Each such fibre is uncountable and
compact, hence closed, so it meets $X$. The $\mathfrak c$ disjoint
fibres give the lower bound. The ambient space has size at most
$\mathfrak c$ since each point is determined by the members of a
countable base containing it. $\blacksquare$
