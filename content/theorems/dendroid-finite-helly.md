---
name: Finite Helly property in a dendroid
kind: general
concerns:
  properties: [arc-connected, connected]
status: lean
lean: TopologyByExample.Dendroids.finite_helly
---
## Statement

A subset of a [dendroid](dendroid-endpoints-exist.md) $X$ is
**arc convex** if it contains $[a,b]$ whenever it contains $a,b$.
Every finite family of nonempty pairwise intersecting arc convex
sets in $X$ has nonempty intersection.

## Proof

For three sets take one point from each pairwise intersection.
The arcs joining the three points in pairs have a common point.
Indeed, the two arcs from the first point meet in a compact
connected initial segment by hereditary unicoherence. Its final
point lies on the third arc, since the two remaining pieces
together form the unique arc joining the other points. This also
works for degenerate arcs. The common point belongs to all three
sets by arc convexity.

Now begin with $X$ and intersect successively with the members.
At each stage the current intersection is arc convex and meets
each remaining member, by the three-set argument. $\blacksquare$
