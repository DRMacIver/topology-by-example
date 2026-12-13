---
value: true
status: lean
lean: TopologyByExample.RudinDowker.strongCollectionwise
---
Let $R$ be a neighbourhood of the diagonal. We adapt the [open partition argument for collectionwise normality](results/collectionwise-normality.md), now calling a set $V$ good when $V\times V\subseteq R$.

For a nonempty open set $W$, write $t(n)=\sup\{x(n):x\in W\}$. If some $t(n)$ has countable cofinality, partition $W$ into open strips using a countable sequence cofinal in $t(n)$. Every strip has strictly smaller supremum at coordinate $n$, since no point attains $t(n)$. Otherwise the [cone separation theorem](results/cone-separation.md) applied to the complement of $R$ gives $f(n)<t(n)$ for all $n$ with $(f,t]$ good. Partition $W$ according to the set of coordinates where $x(n)\le f(n)$. These pieces are open since the coordinate cuts are clopen and the space is a P-space. The piece with no such coordinates is good, and every other piece has a strictly smaller supremum in at least one coordinate.

Iterate this refinement through the countable ordinals, taking common refinements at limit stages. The cells remain open by the P-space property. Along the cells containing a given point, each coordinate supremum eventually stabilizes, hence all stabilize by a common countable stage. Some cell containing the point must therefore be good. The first good cells form an open partition, since any two intersecting cells are nested and the first good cell stops the search for all points in it. The relation of belonging to the same piece is a neighbourhood of the diagonal contained in $R$ and equals its own relational square. $\blacksquare$
