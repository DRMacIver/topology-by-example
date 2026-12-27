---
name: 'Cantor squares in uncountable closed sets'
order: 1
status: lean
lean: TopologyByExample.CDHBernstein.two_cantor
---
## Statement

Every uncountable closed subset $F$ of a [Polish space](../../../properties/polish.md)
contains the image of a continuous injection from $2^{\mathbb N}\times 2^{\mathbb N}$.

## Proof

Take a countable base of $F$. The union $U$ of all countable
members of the base is countable. Therefore $F\setminus U$ is nonempty
and closed. It has no isolated point, since every basic neighbourhood
of any of its points is uncountable. Thus $F\setminus U$ contains a
[copy of Cantor space](../../../theorems/perfect-complete-metric-cantor-injection.md).
Interleave the two binary sequences to identify the square with Cantor space. $\blacksquare$
