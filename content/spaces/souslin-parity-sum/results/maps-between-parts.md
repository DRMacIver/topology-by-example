---
name: Continuous maps between different projections
status: lean
lean: TopologyByExample.ProjectiveParity.Family.mixed_maps
order: 60
---
## Statement

For $i\ne j$ and any $S\subseteq X_i$, every continuous
map $f:S\to X_j$ has countable range.

## Proof

Write the open complement of the graph of $f$ in $S\times X_j$
as the restriction of an open set $U\subseteq X_i\times X_j$.
Apply the claim in the proof of the
[mixed product theorem](mixed-products.md) to the family consisting only
of $U$. It gives a level $\alpha$ such that every pair in $U$ with both
heights at least $\alpha$ lies in a product of cones contained in
$U$, with both roots of height below $\alpha$.
Thus both coordinates can be replaced by arbitrary predecessors
of height at least $\alpha$.

Suppose $x,f(x)$ both have height at least $\alpha$. Take a
strict extension $z$ of $f(x)$. Then $(x,z)\in U$, so
$(x,f(x))\in U$, a contradiction. Thus each image value
either lies below $\alpha$ or comes from an argument below
$\alpha$. Both possibilities give only countably many values. $\blacksquare$
