---
name: 'Separating all columns from the tips'
order: 9
status: lean
lean: TopologyByExample.ColumnSequences.Data.bottom_separated_iff
---
## Statement

The sets $Q$ and $Y$ have disjoint open neighbourhoods if and only if
the heights have a common eventual bound.

## Proof

*Sufficiency.* Use the bound as the cutoff function and take
$U_n=K_n$ in the [compact selection criterion](compact-selection.md).

*Necessity.* Taking $D_n=K_n$ in that criterion forces $U_n=K_n$,
so avoidance says exactly that each height function is eventually
bounded by the chosen cutoff function. $\blacksquare$
