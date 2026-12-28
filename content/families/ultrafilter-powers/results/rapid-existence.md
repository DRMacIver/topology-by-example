---
name: 'Rapid $P$-points from towers'
order: 10
status: lean
lean: TopologyByExample.Canjar.exists_rapid
---
## Statement

If [the tower number equals the continuum](../../../axioms/tower-number-continuum.md),
there is a rapid free $P$-point on $\mathbb N$.

## Proof

Index both the subsets $D_\alpha$ of $\mathbb N$ and the functions
$g_\alpha:\mathbb N\to\mathbb N$ by the initial ordinal of
$\mathfrak c$. Recursively choose infinite $A_\alpha$ strictly decreasing
modulo finite sets.

At stage $\alpha$ the earlier sets have an infinite
pseudointersection $B$ by the definition of the
[tower number](../../../axioms/tower-number-aleph-one.md). Take an infinite
part of $B$ lying inside $D_\alpha$ or its complement. Split this
part into two infinite sets. From one choose the increasing
enumeration of $A_\alpha$, picking its $n$th term above $g_\alpha(n)$.
The other part makes the decrease strict.

A set belongs to $p$ if it almost contains some $A_\alpha$. This
defines a proper filter containing all cofinite sets. Each $D_\alpha$
has been decided, so $p$ is an ultrafilter, and the enumeration
bounds give [rapidity](rapid.md). For countably many members of $p$,
the witnessing indices have a common upper bound $\beta$ by
[regularity of the tower number](../../../theorems/tower-number-regular.md).
Then $A_\beta$ is a pseudointersection in $p$. $\blacksquare$
