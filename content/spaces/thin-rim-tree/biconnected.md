---
value: true
status: lean
lean: instance
---
First consider the union $Y$ of the retained bridges. Every nonempty
clopen subset of $Y$ contains a point $w\in P$, by density of the chosen points
in each retained bridge. The inverse image under the attachment at
this point is clopen in $H$ and contains its lower port. By the
[bridge argument](../bridge-tree-point/biconnected.md) it contains
the upper ports for a set of indices in the free ultrafilter. Thus two
complementary nonempty clopen sets would share an apex, proving
connectedness of $Y$.

A nonempty clopen set in $X$ disjoint from $Y$ would restrict to a
nonempty clopen set in $Z$. The endpoint legs are dense in $Z$, and a
[clopen set meeting one of them contains the entire leg](../punctured-knaster-kuratowski-fan/results/quasi-components.md).
In particular the set meets $R\subseteq Y$, a contradiction. Thus $X$
is connected. The [ambient tree argument](../bridge-tree-point/biconnected.md)
applies since $Z$ is totally disconnected, so any two nondegenerate
connected subsets meet. $\blacksquare$
