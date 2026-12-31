---
name: 'Isolating an ultrafilter limit at a point of countable type'
kind: general
concerns:
  properties: [pointwise-countable-type, compact]
status: lean
lean: TopologyByExample.Alpha.base_of_closed_members
---
## Statement

Let $x$ belong to a [compact](../properties/compact.md) subset $K$ of
$X$ with a countable outer base, meaning countably many open neighbourhoods of
$K$ such that each open neighbourhood of $K$ contains one of them. Such a $K$ exists for every $x$ in a space of
[pointwise countable type](../properties/pointwise-countable-type.md).
Suppose an [ultrafilter](../glossary/filter-and-ultrafilter.md) $p$
converging to $x$ contains countably many closed sets whose intersection
is contained in $\{x\}$. Then $p$ contains decreasing sets $B_n$ such
that every neighbourhood of $x$ contains some $B_n$.

## Proof

Let $(V_n)$ be a decreasing outer base at $K$. Take the successive
finite intersections $F_n$ of the given closed sets, adjoining $X$
or repeating sets if the family is finite. Set $B_n=V_n\cap F_n$.
The sets $V_n$ are neighbourhoods of $x$, so $B_n\in p$.

For any open neighbourhood $W$ of $x$, the increasing open sets
$W\cup(X\setminus F_n)$ cover $K$. By compactness one of them
contains $K$ and hence contains some $V_m$. Then $B_j\subseteq W$
for $j=\max(m,n)$. $\blacksquare$
