---
name: 'Compact witnesses for uncountable images'
order: 1
status: lean
lean: TopologyByExample.JonesGraph.analytic_witness
---
## Statement

Suppose $C$ is an analytic subset of a space $T$, $g\colon T\to Y$
is continuous, $Y$ is Hausdorff and $g[C]$ is uncountable.
There is a compact $K\subseteq C$ on which $g$ is injective, with
$|g[K]|=\mathfrak c$.

## Proof

Write $C$ as the image of a Polish space $P$ under a continuous map
$u$. Equip $P$ with a complete metric. We construct a Cantor set in
$P$ on which $g\circ u$ is injective.

Let $F\subseteq P$ be closed with uncountable image under $g\circ u$.
Fix a countable base in $F$ and discard each basic open set with
countable image. The discarded points account for only countably many
values. Take two remaining points with distinct values. Choose disjoint
open neighbourhoods of those values. At each of the two points choose
a small closed ball relative to $F$ whose image lies in the chosen
neighbourhood. Each ball has uncountable image since it contains a
basic open neighbourhood of its centre.

Starting with $P$, repeat this construction on each ball, making the
diameters at level $n\ge 1$ at most $2^{-n}$. Completeness gives a
unique point on each infinite branch. The diameter bounds make the
branch map continuous, and the separation at each split makes its
composite with $g\circ u$ injective. Take $K$ to be the image of the
compact branch space $2^{\mathbb N}$ under the branch map followed by $u$. $\blacksquare$
