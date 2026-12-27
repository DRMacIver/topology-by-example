---
name: 'Clopen copies of the fibre'
order: 1
status: lean
lean: TopologyByExample.SplitSequences.Data.cell
---
## Statement

Each cell is a clopen copy of $F$.

## Proof

A set supported on one cell is open if its trace there is
open in $F$. The cell inclusion is also continuous by the
definition of the topology, so is an open embedding. To avoid
the entire cell at level $n$, use a cutoff $n+1$ at every
special point. Other cells are open, so the complement is open. $\blacksquare$
