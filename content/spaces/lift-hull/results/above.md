---
name: Compact sets containing a generator
order: 5
status: lean
lean: TopologyByExample.LiftHull.uncountable_above
---
## Statement

If a compact set $K$ contains a generator $A$ of the chosen family,
then uncountably many points of $K$ have height above $t_A$.

## Proof

Each ultrafilter $p$ on $A$ has a limit $x_p$ in $K$ under the
inclusion of $A$. For each $B\in p$ this limit belongs to $H(B)$.
Indeed $H(B)$ is closed, since every infinite subset of $A$ is a
generator and the hull of a finite set is that finite set, closed by
[the $T_1$ property](../t1.md).

Two distinct ultrafilters contain complementary subsets of $A$.
Their [hulls are disjoint](disjoint-hulls.md), so the chosen limits
are different. There are
[$2^{\mathfrak c}$ ultrafilters](../../stone-cech-naturals/results/cardinality.md)
on the countably infinite set $A$. Only countably many limits can be in
$A$. All others lie in $D(A)$ and hence
[have height above $t_A$](height.md). $\blacksquare$
