---
name: 'Listing coded families of clopen events when $\mathfrak b=\mathfrak c$'
kind: general
status: lean
lean: TopologyByExample.Alpha.Transversal.Readings.coded_list
---
## Statement

Assume the [bounding number](bounding-dominating-splitting-numbers.md)
satisfies $\mathfrak b=\mathfrak c$. Let
$D\subseteq\mathcal P(\mathbb N)$ have
[arithmetic closure](transversal-directed-events.md).
Use an index set $I$ with [natural number codes](transversal-reading-levels.md).

Let $P$ be any property of families $(E_i)_{i\in I}$ of subsets
of $2^{\mathbb N}$ which holds for the family with every $E_i$
empty. There is a list indexed by $\xi<\mathfrak b$ consisting
exactly of the [families of clopen events coded in $D$](transversal-reading-levels.md)
that satisfy $P$, allowing repetitions.

## Proof

A family is determined by the pairs $(i,s)$ for which the binary
word $s$ continued by zeros belongs to $E_i$. Indeed, suppose two
families have the same pairs. For each $i$ take a length sufficient
to determine both events at $i$. Replacing every digit beyond that
length by zero preserves both membership decisions, which therefore
agree on all binary sequences.

There are only countably many possible pairs. Thus there are at most
$\mathfrak c=\mathfrak b$ families. The family of empty events is
coded in $D$ since the constantly false relation is arithmetic and
zero digits suffice to decide membership. This family satisfies
$P$. Assign the desired families distinct indices below $\mathfrak b$
and fill unused positions with this one. $\blacksquare$
