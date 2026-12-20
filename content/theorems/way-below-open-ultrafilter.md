---
name: The ultrafilter test for a way-below pair
kind: general
concerns:
  properties: [core-compact, compact]
status: lean
lean: TopologyByExample.wayBelowOpen_iff_ultrafilter
---
## Statement

For subsets $V\subseteq U$ of any space $X$, every open cover of $U$
has a finite subfamily covering $V$ if and only if every [ultrafilter](../glossary/filter-and-ultrafilter.md)
on $X$ containing $V$ has a limit in $U$. For open sets this is the
[way-below relation](../properties/core-compact.md) $V\ll U$.

## Proof

*From finite subcovers to limits.* Let $p$ be an ultrafilter containing
$V$. If $p$ has no limit in $U$, the open sets outside $p$ cover $U$.
A finite subfamily covers $V$. Its union belongs to $p$, so one of the
chosen open sets belongs to $p$, a contradiction.

*From limits to finite subcovers.* Suppose an open cover of $U$ has
no finite subfamily covering $V$. For each finite subfamily $F$ choose
$x_F\in V\setminus\bigcup F$. Order the finite subfamilies by inclusion
and take an ultrafilter containing every tail. Its image under
$F\mapsto x_F$ contains $V$ and misses every member of the cover.
Consequently it has no limit in $U$. This ultrafilter is free since
a principal ultrafilter containing $V$ converges to its generating
point in $V\subseteq U$. Thus it suffices to test free ultrafilters. $\blacksquare$
