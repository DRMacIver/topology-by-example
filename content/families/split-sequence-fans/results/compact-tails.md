---
name: 'Compact cells and tails'
order: 8
when: [compact-fibre]
status: lean
lean: TopologyByExample.SplitSequences.Data.compact_tails
---
## Statement

If $F$ is compact then each cell, each row tail and each
direction tail is compact.

## Proof

Each cell is a [copy of the fibre](cells.md), and a clopen
patch in a cell is compact. In an open cover of a row tail,
choose a member containing its tip. It covers a whole smaller
tail, leaving at most finitely many cells to cover. For a
direction tail use the member containing the limit. Below the
cutoff of a smaller tail the direction uses only finitely many
cells, each contributing one compact patch. In either case a
finite subcover suffices. $\blacksquare$
