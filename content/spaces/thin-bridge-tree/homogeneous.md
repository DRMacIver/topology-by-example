---
value: false
status: lean
lean: TopologyByExample.ThinProductHomogeneity.thinBridgeTree_not_homogeneousSpace
---
No sequence of points distinct from the initial point $b$ converges to $b$.
For each set $A$ in the free ultrafilter $\mathcal{U}$ defining the lower-port
neighbourhoods of the bridge $H$, the union over all finite stages of the
$A$-indexed rows above $b$ is an open neighbourhood of $b$. Any sequence
$(x_k)$ converging to $b$ with $x_k \neq b$ must eventually lie in these rows,
so its row indices $(r_k)$ are defined for all large $k$. If
$\{r_k : k \ge N\}$ is finite, its complement belongs to $\mathcal{U}$ and
excludes the tail; if it is infinite, a strictly increasing subsequence of row
indices splits into two disjoint infinite sets, one of which lies outside
$\mathcal{U}$, so its complement belongs to $\mathcal{U}$ and excludes
infinitely many terms—a contradiction in both cases.

On the other hand, the space is
[not sequentially discrete](sequentially-discrete.md), so some point is the
limit of a sequence distinct from it. No homeomorphism can carry such a point
to $b$. $\blacksquare$
