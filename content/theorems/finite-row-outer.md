---
name: Sets have countable outer character in a finite row complement topology exactly when their complements meet countably many rows
kind: general
concerns:
  properties: [countable-type, pointwise-countable-type, has-compact-set-of-countable-character, compact]
status: lean
lean: TopologyByExample.FiniteRows.Rows.outer_iff
---
## Statement

In the [topology of finite row complements](finite-row-complements.md),
let $A\subseteq X$ be nonempty. Then $A$ has *countable outer character*,
meaning that countably many open sets containing $A$ suffice for every
open set containing $A$ to contain one of them, if and only if
$X\setminus A$ meets at most countably many rows.

## Proof

Suppose $A$ has a countable outer base of open sets. Every point
outside $A$ is omitted by some base member, since its singleton is
closed. Each base member is nonempty, so the points it misses lie
in finitely many rows. Taking the union over the base gives the bound.

Conversely let $J$ be the countable set of rows meeting the complement.
For each finite $F\subseteq J$, take $A$ together with all rows
outside $F$. This gives a countable family of open sets containing
$A$. For any open superset $U$ of $A$, taking $F$ to be the rows
meeting $X\setminus U$ produces a member contained in $U$. $\blacksquare$
