---
value: false
status: lean
lean: TopologyByExample.MysiorPlane.not_normalSpace
---
Split the axis into the sets $A$ and $B$ of points with rational and irrational
horizontal coordinates, respectively. Both are closed. Every off-axis point is
isolated, and a basic neighbourhood of any axis point meets the axis only at
that point.

Let $G$ be any open set containing $A$. By the
[closure calculation on the axis](results/closures-on-the-axis.md), the set
of $x$ with $(x,0)\in\overline G$ contains a countable intersection of
Euclidean open dense sets. The irrationals are also a countable intersection
of Euclidean open dense sets, one complement for each rational singleton.
By the Baire category theorem, some irrational $x$ satisfies
$(x,0)\in\overline G$. Thus $B$ meets $\overline G$ for every open
neighbourhood $G$ of $A$, so $A$ and $B$ have no disjoint open
neighbourhoods. $\blacksquare$
