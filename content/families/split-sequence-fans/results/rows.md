---
name: 'Clopen row tails'
order: 3
status: lean
lean: TopologyByExample.SplitSequences.Data.row_clopen
---
## Statement

Each $R(x,k)$ is clopen.

## Proof

A row tail is open and its trace on each cell is either empty
or the whole cell. Other tips have disjoint rows. A direction
uses at most one cell in the given row, so at its limit choose a
cutoff past that cell. This gives a neighbourhood in the complement. $\blacksquare$
