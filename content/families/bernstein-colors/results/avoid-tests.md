---
name: 'Simultaneous avoidance of small sets'
order: 23
status: lean
lean: TopologyByExample.BernsteinGroup.avoid_tests
---
## Statement

Let $P$ be a nonempty completely metrizable space, $Y$ Hausdorff
and $(f_i)_{i\in I}$ a nonempty countable family of continuous maps
$P\to Y$. Suppose no $f_i$ is constant on a nonempty open subset.
If $A\subseteq Y$ has size less than $\mathfrak c$, there is a point
$p\in P$ with $f_i(p)\notin A$ for all $i$.

## Proof

We find $\mathfrak c$ points on which each map is injective.
The hypothesis excludes isolated points. For each $i$ the set
$\{(u,v)\mid f_i(u)=f_i(v)\}$ is closed in $P^2$ by Hausdorffness,
and has empty interior, since a nonempty open rectangle in this set
would force constancy on its first factor.

*Choosing the points.* Fix a complete metric and list the maps
with repetitions as needed. Starting from $P$, recursively choose
two nonempty open subsets of each current open set, with disjoint
closures contained in their parent and diameter at most $2^{-n}$ at
level $n$. Shrink them so the product of the closures of any two
distinct sets at this level avoids each of the first $n$ coincidence
sets. For each of the finitely many requirements, the open dense
complement meets the current rectangle, and smaller open rectangles
with closures in that complement preserve all earlier requirements.

*Avoiding the values.* Completeness supplies a unique point along
each infinite binary branch. Distinct branches give distinct values
for every map, by going beyond their first split and the index of the
map. Each map therefore excludes at most $|A|$ branches. Their union
excludes at most $\max(\aleph_0,|A|)<\mathfrak c$ branches. $\blacksquare$
