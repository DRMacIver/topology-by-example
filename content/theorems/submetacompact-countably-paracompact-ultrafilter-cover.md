---
name: 'Countable open covers missing a nonconvergent ultrafilter on countably paracompact submetacompact spaces'
kind: general
concerns:
  properties: [countably-paracompact, submetacompact, t1, below-measurable]
status: lean
lean: TopologyByExample.SubmetaCover.of_nonlimit
---
## Statement

Suppose $X$ is [countably paracompact](../properties/countably-paracompact.md)
and [submetacompact](../properties/submetacompact.md). Let $p$ be an
[ultrafilter](../glossary/filter-and-ultrafilter.md) on $X$ converging
to no point. Call a set small if its cardinality is
[below every measurable cardinal](../properties/below-measurable.md).

If $p$ contains a small set, or if $X$ is [$T_1$](../properties/t1.md)
with small closed discrete subspaces, there is a countable open cover
of $X$ with no member in $p$.

## Proof

Call a set *covered* if it is contained in a countable union of open sets
outside $p$. Every point has an open neighbourhood outside $p$. By the
[discrete family test](submetacompact-discrete-family-cover.md) it suffices
to treat a discrete family of nonempty closed sets $C_i$, $i\in I$, with
$C_i\subseteq U_i$ for some open $U_i\notin p$.

First, if closed sets $F_n$ decrease to the empty set, some $F_n$ is
covered. By the
[closed sequence criterion](countably-paracompact-closed-sequence-criterion.md) choose open $G_n\supseteq F_n$
whose closures have empty intersection. If any $G_n$ lies outside $p$
we are done. Otherwise the complements of their closures cover $X$
and all lie outside $p$.

Suppose $\bigcup_i C_i$ is not covered. The sets of indices $J$ for which
$\bigcup_{i\in J}C_i$ is covered form a proper ideal. Extend the dual filter
to an ultrafilter $q$ on $I$. Every decreasing sequence in $q$ has nonempty
intersection. Otherwise the corresponding subunions would be closed sets
decreasing to the empty set, none of them covered. Hence $q$ is countably
complete, since a failure of countable completeness would give such a
sequence by intersecting successive finite intersections with the
complement of the full intersection.

The ultrafilter $q$ contains no singleton. In the $T_1$ case with small
closed discrete subspaces this is impossible, since choosing a point from
each $C_i$ exhibits a closed discrete copy of $I$.

In the other case fix a small $D\in p$. The power set of $D$ is also
small, since measurable cardinals are strong limits. The image of $q$
under $i\mapsto U_i\cap D$ is therefore principal. On some $J\in q$
all these traces agree. The open union of the $U_i$ for $i\in J$ has
the same trace on $D$ as each one, so lies outside $p$. This covers
the corresponding subunion, a contradiction. $\blacksquare$
