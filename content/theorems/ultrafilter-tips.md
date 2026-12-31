---
name: Each ultrafilter tip and the nodes form an open copy of its single ultrafilter space
kind: general
concerns: {properties: [separable, dense-isolated-points, locally-countable]}
status: lean
lean: TopologyByExample.TipExtension.embedding
---
## Statement

Take a family $(U_i)_{i\in I}$ of [ultrafilters](../glossary/filter-and-ultrafilter.md)
on $\mathbb N$. Form a space $X$ from the isolated nodes $\mathbb N$
by adjoining a tip $b_i$ for each $i$. A set $W$ is open exactly when
$$
b_i\in W\quad\Longrightarrow\quad W\cap\mathbb N\in U_i.
$$
This is the *extension by the ultrafilter tips* $(U_i)_{i\in I}$.
For each $i$, the nodes together with $b_i$ form an open subspace. In it
a set is open exactly when it misses $b_i$ or its trace on $\mathbb N$
belongs to $U_i$. For free $U_i$ this is the
[single ultrafilter space](../spaces/single-ultrafilter/index.md) of $U_i$.

## Proof

Give $\mathbb N\cup\{q\}$ the topology described for $U_i$, with $q$ in
the role of $b_i$. Map $q$ to $b_i$ and each node to itself.
For an open set of $X$ containing $b_i$, the trace on the nodes
belongs to $U_i$, proving continuity there.
Conversely the image of an open set can contain no other tip, so the same test shows the image
is open. $\blacksquare$

It follows that the space is [locally countable](../properties/locally-countable.md).
Every member of an ultrafilter is nonempty, so every neighbourhood of a
tip meets the nodes, and the nodes are dense. In particular the space is
[separable](../properties/separable.md). Every set of tips is closed,
since its complement contains all the nodes.
