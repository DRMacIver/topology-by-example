---
name: A space with Menger countable power is compact
kind: transfer
operator: countable-power
clauses:
  - [~result.menger, arg1.compact]
status: lean
lean: TopologyByExample.CoverGames.compact_of_power
---
## Statement

If $X^{\mathbb N}$ is Menger, then $X$ is compact.

## Proof

Suppose $X$ has an open cover with no finite subcover. For each $n$ pull
this cover back along the projection onto the $n$th coordinate. From each
of these covers select finitely many sets. Choose $x_n$ outside the
corresponding finite union in $X$. Then $(x_n)_n$ belongs to none of
the selected sets. $\blacksquare$
