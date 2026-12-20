Draw a circle in a space by a continuous injection and mark one point of its image. The next circle may
cross the first, or share much of it. All we ask is that it miss the
mark. Mark the second circle too, and insist that each further circle miss all earlier marks. When does each new
circle contribute a genuinely independent homology class?

There is a reason to be careful about this question. A relation among
circle classes brings extra points of the space into play. A chain
filling a combination of loops can go anywhere. The useful restriction
is that it uses only finitely many simplices.

## Fitting a relation into a compact space

We work under either of two assumptions.

* The space is weak Hausdorff and has covering dimension at most one.
* Convergent sequences have unique limits and deleting some countable
  set leaves a totally disconnected space.

In both cases we can put the finitely many circles and the filling
chain into one compact Hausdorff space of dimension at most one which
maps continuously and injectively to the original space. There we can
measure one winding at a time. Start at the first circle with nonzero
coefficient, wind once near its mark, and keep the later circles still.
The resulting map to the circle extends over the compact space. It
detects the chosen coefficient, contradicting the relation.

Any linear order satisfying the mark condition works, since we need it only on a finite list
at a time. In particular we can run it backwards on the natural numbers.
Now each circle needs a point missed by its **predecessors**. This is
just what one gets by building a graph.

## Where the topology comes in

Assume in addition that the space is connected and locally path connected,
has at least two points and has no cut point. Begin with an injective
path. As long as the part already drawn misses a point, we can attach a
further simple path between two distinct points of the drawing, with
its interior outside. The new path completes an injective circle map with the required
mark. The construction makes no reference to coefficients.

Finite rank of first homology over a single nonzero commutative ring
therefore forces the drawing to fill the space in finitely many steps.
There is one last difficulty. A continuous bijection from a compact
graph need not give a homeomorphism without a separation argument.

Make the two points we want to separate vertices, and remove every
edge midpoint. A path in what remains can visit the half-edges at
only one vertex. The reason is again compactness, now applied to that
path and the finitely many edges. Local path connectedness turns the
different path components into disjoint open neighbourhoods. Thus
Hausdorff separation itself follows from the construction.

If the rank is at most one the entire space is a circle. The paper
also gives a second route to this conclusion, using commutation of
loops and a map to a figure eight.
