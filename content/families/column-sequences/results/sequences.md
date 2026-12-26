---
name: 'Compact convergent sequences'
order: 2
status: lean
lean: TopologyByExample.ColumnSequences.Data.sequences
---
## Statement

For each $i\in I$ the sequence $(x_{i,n})_n$ converges to $y_i$, and
$T_i(0)$ is compact and open.

## Proof

Every neighbourhood of $y_i$ contains a tail. Thus the sequence
converges, and in any open cover one member covers all but finitely
many terms together with the limit. The set $T_i(0)$ is open by
the tail definition and isolation of all terms. $\blacksquare$
