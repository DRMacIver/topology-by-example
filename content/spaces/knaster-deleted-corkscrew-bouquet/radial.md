---
value: false
status: lean
lean: TopologyByExample.BouquetClassical.deleted_cork_not_radial
---
## Proof

As in the [tightness argument](countable-tightness.md), the index space $D$
fails countable tightness. Choose $A\subseteq D$ and $x\in\overline A$ such
that no countable subset of $A$ has $x$ in its closure. Let $S$ be the union
of the open petals indexed by $A$. Every collar at the foot over $x$ meets $S$,
since its index neighbourhood meets $A$ and each petal comes arbitrarily close
to its foot.

Suppose a well-ordered net in $S$ converges to that foot. For each positive
integer $n$ choose an index $t_n$ from which all terms are within distance
$1/n$ of their respective feet in their copies of the fan. This is possible
by taking collars over all of $D$. These indices are cofinal. Given a term,
choose $n$ with $1/n$ smaller than its positive distance from its foot.
Then $t_n$ must come later. The petal labels of the terms at the $t_n$ form a
countable subset of $A$ meeting every neighbourhood of $x$, by convergence
in the corresponding collars. This is a contradiction. $\blacksquare$
