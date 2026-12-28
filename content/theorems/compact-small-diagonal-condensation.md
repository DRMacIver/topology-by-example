---
name: Condensation points in compact spaces with a small diagonal
kind: general
concerns:
  properties: [compact, small-diagonal, countable]
status: lean
lean: TopologyByExample.SmallDiagonal.uncountable_condensation
---
## Statement

In a [compact](../properties/compact.md) space with a
[small diagonal](../properties/small-diagonal.md), each uncountable
set $A$ has uncountably many condensation points. A point is a
condensation point of $A$ if every neighbourhood of it meets $A$
in an uncountable set.

## Proof

The condensation points form a closed set $R$, since each point
outside $R$ has an open neighbourhood meeting $A$ countably.
If $B\subseteq A$ is uncountable, $\overline B$ must meet $R$.
Otherwise finitely many such neighbourhoods cover $\overline B$,
making $B$ countable.

In particular $R$ is nonempty. If it were countable, list it as
$(x_n)$, allowing repetitions. Start with $B_0=A$.
Choose [two uncountable subsets](compact-small-diagonal-splitting.md)
of each $B_n$ with disjoint closures, choosing as $B_{n+1}$
one whose closure misses $x_n$. The nested nonempty closed sets
$R\cap\overline{B_n}$ have a common point by compactness.
This point is in $R$ but differs from every $x_n$, a contradiction.
$\blacksquare$
