---
name: 'Replacing an ultrafilter that meets all countable open covers by one determined on closed sets'
kind: general
concerns:
  properties: [countably-paracompact]
status: lean
lean: TopologyByExample.SubmetaCover.maximal_obstruction
---
## Statement

Let $p$ be an [ultrafilter](../glossary/filter-and-ultrafilter.md)
on a [countably paracompact](../properties/countably-paracompact.md)
space $X$. Suppose every countable open cover of $X$ has a member
in $p$. There is an ultrafilter $q$ with the following properties.

* Every open member of $q$ belongs to $p$.
* A closed set belongs to $q$ if every open set containing it belongs
  to $q$.
* Every countable open cover of $X$ has a member in $q$.

## Proof

By Zorn’s lemma, extend the family of closed members of $p$ to a
maximal family $\mathcal M$ of closed sets with the finite intersection
property. Indeed every finite subfamily of the union of a chain is
already contained in one member of the chain. Extend $\mathcal M$ to
an ultrafilter $q$. Every open set outside $p$ has complement in
$\mathcal M$, hence lies outside $q$.

If a closed set $F$ lies outside $q$, it lies outside $\mathcal M$,
so some finite intersection of members of $\mathcal M$ misses $F$.
The complement of that intersection is open, contains $F$ and lies
outside $q$.

Finally suppose that $(U_n)$ is an open cover with no member in $q$.
Let $F_n=X\setminus\bigcup_{i\le n}U_i$. These closed members of $q$
decrease to the empty set. By the
[closed sequence criterion](countably-paracompact-closed-sequence-criterion.md)
choose open $G_n\supseteq F_n$ whose closures have empty intersection.
Each $G_n$ belongs to $q$, hence to $p$. But then the complements of
their closures form a countable open cover with no member in $p$, a
contradiction. $\blacksquare$
