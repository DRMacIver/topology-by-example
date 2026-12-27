# Two disjoint closed shore sets

Informal argument for a negative answer to TBE-OP-3336. Here a shore set
can be missed by subcontinua arbitrarily close to the whole space in
Hausdorff distance.

Start with the fan on $C=\{0,1\}^{\mathbb N}$, parametrizing each spoke
by $[0,4]$ and taking $0$ as the common vertex. Label the eventually
zero sequences by $1$ and the eventually one sequences by $3$. These two
countable dense sets are disjoint. At each labelled parameter $k$ fold
a small interval symmetrically about its label $a(k)$, identifying
$t$ with $2a(k)-t$ when $|t-a(k)|\le r(k)$. Use positive radii bounded by
$1/2$ such that for each positive lower bound only finitely many radii
exceed it. On unlabelled spokes use radius zero.

These extra identifications form a closed relation together with the
diagonal and the vertex relation. Away from the diagonal in the height
coordinates only finitely many spokes have to be checked. The quotient
is compact metrizable. Each spoke is a triod, with a possibly degenerate
third arm. Its three arms are given by $[0,a-r]$, $[a+r,4]$ and
$[a-r,a]$, meeting at the common image of $a-r$ and $a+r$.

For the dendroid property, a continuum away from the vertex lies on one
spoke, by clopen partitions of $C$. A continuum through the vertex meets
each spoke in a continuum. First cut along a clopen partition of $C$.
The two closed sides meet only at the vertex, so intersecting the given
continuum with either side leaves it connected. Shrink the clopen
neighbourhoods down to a single parameter and use compactness. On a
single spoke the same cutting argument applies to each arm, where
connected compact subsets are intervals. Thus intersections of
subcontinua are connected when nonempty. Paths along the spokes join
every point to the vertex.

Let $A,B$ be the compact images of heights $1,3$. They are disjoint.
On a spoke folded at $1$, the two closed parts of the spoke outside
the fold meet, and their union misses $A$. These connected sets have
a common vertex and dense union, since the parameters are dense even
after excluding finitely many large folds. Taking finite unions gives
arbitrarily dense subcontinua. Likewise for $B$.

However, any continuum containing a point near the top and another
near the vertex must contain a point of $A\cup B$. On the spoke of
the high point the other distinguished level is unfolded. Either the
continuum also contains the vertex, or it is entirely on that spoke.
Its intersection with the spoke is connected and crosses the unfolded
level. The high and low regions are nonempty open sets (their thresholds
can be taken at $7/2$ and $1/2$), so all sufficiently dense sets meet
both. This rules out the shore property for $A\cup B$.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
