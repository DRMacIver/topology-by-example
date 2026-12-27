---
name: 'Clopen unions of opposite tails'
order: 3
status: lean
lean: TopologyByExample.IncidentTwins.Graph.rectangles_clopen
---
## Statement

For any function $n:A\to\mathbb N$, the set
$$
 R_n=\bigcup_{a\in A}\ \bigcup_{i\ne j}
 V(a,i,n(a))\times V(a,j,n(a))
$$
is clopen in $X^2$.

## Proof

It is open by [clopenness of tails](tails.md). We construct
rectangles about points of its complement.

*At least one vertex.* Fix that isolated vertex. Only its two
endpoints can occur in a rectangle containing it in that position,
so the section of $R_n$ is a finite union of closed tails.
Take the complementary open set in the other coordinate.

*Old points with different projections.* Take disjoint open sets
in Cantor space about the projections. On each side take all old
points projecting into its open set and all vertices with both
endpoints there. These are open, since around each included code
there is a cylinder inside the open set, and every edge of high
enough level at that code has both endpoints in the cylinder.
No point on one side can share an endpoint with a point on the other.

*Old points with the same projection.* Two distinct such points
already lie in $R_n$. At $(x,x)$ use the trace of the
[ambient patch at $x$](../../isolated-twin-deletions/results/cuts.md).
Its projection is injective. Every anchor code appearing in this
trace is relatively isolated in the projected patch by
[the patch homeomorphism](../../paired-cantor-patches/results/sheets.md).
Take a cylinder about each such code excluding all the others.
These cylinders are pairwise disjoint because intersecting cylinders
are nested.

To the old trace adjoin the vertices whose two endpoints lie in
cylinders of anchors in the trace and whose label agrees with
both of these anchors. This is an open neighbourhood of $x$ by
the cylinder argument above. Each endpoint occurring here has just
one possible label, so the square of this neighbourhood misses $R_n$. $\blacksquare$
