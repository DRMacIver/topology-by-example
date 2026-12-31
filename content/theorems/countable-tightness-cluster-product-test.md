---
name: 'Preserving countable tightness by a filter condition'
kind: general
concerns:
  properties: [countable-tightness]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.CompactProducts.tight
---
## Statement

Suppose $X$ and $Y$ have [countable tightness](../properties/countable-tightness.md).
Assume that for each $x$ in an open subset $U$ of $X$ there are
decreasing neighbourhoods $V_n$ of $x$ such that every proper [filter](../glossary/filter-and-ultrafilter.md)
on $X$ containing all $V_n$ and having a countable member has a
cluster point in $U$. Then $X\times Y$ has countable tightness.

## Proof

Call a set *countably closed* if it contains the closure of every
countable subset of itself. It suffices to show that all such sets
are closed. Indeed, for any set $E$ the union of the closures of its
countable subsets is countably closed, by taking a countable union
of witnessing sets.

Let $A\subseteq X\times Y$ be countably closed and take
$(x,y)\in\overline A\setminus A$. The section at $y$ is countably
closed, hence closed in $X$. Let $U$ be its complement and choose
$V_n$ as above. The projection of $A\cap(V_n\times Y)$ to $Y$
has $y$ in its closure. Choose countably many projected points
witnessing this and lift them to $A\cap(V_n\times Y)$.
Let $C$ be the countable union of the sets of lifts.

The sets $C\cap(V_n\times W)$, with $n\in\mathbb{N}$ and $W$ a
neighbourhood of $y$, generate a proper filter. Indeed they are
nonempty and directed downwards. Its projection to $X$ contains
every $V_n$ and the countable set $\pi_X(C)$. Take a cluster point
$z\in U$ of this projected filter. Every neighbourhood of $z$
therefore meets the projection of $C\cap(V_0\times W)$ for each
such $W$. This gives $(z,y)\in\overline C\subseteq A$, contrary
to the choice of $U$. $\blacksquare$
