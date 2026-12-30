---
name: Compact sets of limits in finite dimension
kind: general
concerns:
  properties: [finite-dimensional, compact]
status: lean
lean: TopologyByExample.TailDimension.compact_limits
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md)
and suppose that the closure of each point is
[compact](../properties/compact.md).
For every proper [filter](../glossary/filter-and-ultrafilter.md) on $X$
the set of all its limits is compact.

## Proof

Let $\mathcal F$ be such a filter and $L$ its set of limits.
For $x\in L$, every neighbourhood of a point of $\overline{\{x\}}$
is also a neighbourhood of $x$, so $\overline{\{x\}}\subseteq L$.
Choose a maximal disjoint family of such closures.

If $\dim X\le d$, the family has at most $d+1$ members.
Indeed, given $d+2$ of them, take the cover whose $i$th member
is the complement of the union of the other $d+1$ closed sets.
Shrink it to an open cover of order at most $d+1$. The $i$th open
set must still contain the $i$th closure, so it belongs to
$\mathcal F$. The common intersection would be nonempty,
contradicting the order bound.

The union of the chosen closures is therefore compact. From any
cover of $L$ by open sets of $X$ take finitely many covering this
union. They cover $L$ as well, since the closure of any missed
point of $L$ would be disjoint from all the chosen closures.
$\blacksquare$
