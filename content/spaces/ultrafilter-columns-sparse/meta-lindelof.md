---
value: true
status: lean
lean: TopologyByExample.UltrafilterColumns.metaLindelof
---
Fix an ultrafilter $p\in X$. For each $i$, at most one label $a$ can
satisfy
$$
\{(n,c,z)\in D:z_i=a\}\in p .
$$
Set aside these countably many labels. If $C_a\in p$ for a remaining
label $a$, then for every $k$ the set of triples with $c(k)=a(k)$
belongs to $p$. Indeed, otherwise $p$ would contain the set of triples
in $C_a$ with $c(k)\ne a(k)$. This set lies in the finite union
of the sets given by $z_i=a$ for $i\le k$, forcing one of those sets
to belong to $p$.

At most one label can satisfy the agreement condition at every bit,
since an ultrafilter cannot contain disjoint sets. Thus $p$ lies in
only countably many columns. There are only countably many rows.
In any stage of the [partitions into open refinements](subparacompact.md),
each row and each column contributes at most one member containing $p$.
This gives a point-countable open refinement of any open cover. $\blacksquare$
