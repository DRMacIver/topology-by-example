---
name: 'A discrete family of compact sets'
order: 12
status: lean
lean: TopologyByExample.ColumnSequences.Data.compactExpansions
---
## Statement

The compact columns $K_n$ and the singletons $\{y_i\}$ form a
discrete family of compact sets. It has pairwise disjoint open
expansions if and only if the heights have a common eventual bound.

## Proof

Each [column](columns.md) and each singleton is compact. A band
meets only its own column among the listed sets. Each $T_i(0)$
meets only $\{y_i\}$, so every point has a neighbourhood meeting
at most one member.

*Sufficiency.* A bound gives [disjoint open sets](bound.md) $W,V$
containing $Q,Y$, respectively. Take $B_n(K_n,0)\cap W$ for each
column and $T_i(0)\cap V$ for each singleton.

*Necessity.* Given pairwise disjoint open expansions, unite those
covering columns and separately those covering tips. The resulting
[separation of $Q$ from $Y$](bound.md) yields a common bound. $\blacksquare$
