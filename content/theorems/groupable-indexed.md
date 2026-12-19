---
name: Grouping the labels of an indexed ω-cover
kind: general
concerns:
  properties: [omega-choose-groupable]
status: lean
lean: TopologyByExample.SelectionPrinciples.groupable_indexed
---
## Statement

Let $P$ be a property of open sets in $X$. Suppose that every open
$\omega$-cover of $X$ by sets with $P$ has a
[groupable ω-subcover](../properties/omega-choose-groupable.md).
Let $(U_i)_{i\in I}$ be such a cover, allowing repeated sets.

There are pairwise disjoint finite sets $B_n\subseteq I$ such that for
each finite $F\subseteq X$, all but finitely many $B_n$ contain an
$i$ with $F\subseteq U_i$.

## Proof

Group a subcover of the family of distinct sets $U_i$. For each selected
set choose one index representing it, using that same choice throughout.
Different sets have different representatives. Replacing each set in
each block by its representative preserves finiteness, disjointness
and the covering condition. $\blacksquare$
