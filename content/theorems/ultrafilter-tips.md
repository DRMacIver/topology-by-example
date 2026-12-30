---
name: Attaching a family of ultrafilter limits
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
For each $i$, the nodes together with $b_i$ form an open copy of
the [single ultrafilter space](../spaces/single-ultrafilter/index.md)
for $U_i$. In particular the space is locally countable.
The nodes are dense.

## Proof

Map the special point to $b_i$ and each node to itself.
For an open set of $X$ containing $b_i$, the trace on the nodes
belongs to $U_i$, proving continuity there.
Conversely the image of an open set in the single ultrafilter
space can contain no other tip, so the same test shows the image
is open. Every member of an ultrafilter is nonempty, so every
neighbourhood of a tip meets the nodes. $\blacksquare$
