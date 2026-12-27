# Open homogeneity of the Sierpiński carpet

TBE-OP-3639 asks whether any point can be carried to any other by a
continuous open surjection. Prajs, [*Continuous decompositions of Peano
plane continua into pseudo-arcs*](https://matwbn.icm.edu.pl/ksiazki/fm/fm158/fm15813.pdf),
Fund. Math. 158 (1998), Theorem 23 and Corollary 24, pp. 37–38, gives
the stronger monotone open homogeneity and attributes it to Seaquist.
Here is the route used for the open surjections. No monotonicity of
these particular maps is asserted.

## Reducing the problem to one collapse

A peripheral point lies on the boundary of the whole square or of
one of the omitted squares. Folding both coordinates by the ternary
tent map gives an open surjection. Each of the eight surviving first-level
squares carries a copy of the carpet mapped homeomorphically onto the
whole carpet. Openness follows by taking the union of the images of
the relative open sets in these copies. Iterating sends any given
peripheral point to the outer boundary since one coordinate is a
ternary subdivision point.

The hole matching in `Spaces/CarpetMatching` also gives
homeomorphisms taking any nonperipheral point to any other. One matches
the holes in both directions, preserving the marked point, and controls
the displacement of the maps and their inverses so that both limits
exist and are inverse. The native squares have a uniform separation
bound relative to the smaller side length. Small collars about them
let one contract unallocated images while keeping previously matched
boundaries fixed.

It therefore suffices to produce one continuous open surjection \(f\)
sending the outer boundary to a nonperipheral point \(p\), with at
least two points in every fibre and at most one peripheral point in
any fibre away from \(p\). Every point can then reach \(p\), by folding
and applying \(f\) or by a homeomorphism. For \(y\ne p\), move \(p\)
homeomorphically to a nonperipheral preimage of \(y\) and apply \(f\).
Composition gives the desired maps.

## Producing the collapse

Begin with the square annulus obtained by removing the first middle
square. Reversing the radial coordinate in the maximum norm gives a
map \(q\) onto a square, taking the outer boundary to its centre and
one-to-one elsewhere. Work with successively perforated annuli \(Y_n\)
and \(A_n\) matched by homeomorphisms \(H_n\). Auxiliary matchings
identify the limiting source and projected target with the carpet.
They preserve the outer boundary in the source and send the collapsed
point to a marked nonperipheral point in the target.

The approximation argument controls inverse images by closed lower
semicontinuous relations \(R_n\) from \(Y_n\) to \(A_n\). They contain
the graphs of \(H_n\) and have constant value on the outer boundary.
The finite motions used to refine them are built from slides in two
coordinate directions, including in half-plane charts at corners.
They allow the graph to meet a finite list of open rectangles while
staying in the prescribed relation. The successive changes in the
fibres are bounded in Hausdorff distance by \(a_n-a_{n+1}\), where
\(a_n\) decreases geometrically to zero. Meanwhile the discrepancy
between \(q(y)\) and \(q(H_n^{-1}(x))\) for \(x\in R_n(y)\) has a
summable bound.

Intersect the closed tubes of radius \(a_n\) around the fibres. The
bounds make these tubes nested. Compactness lifts every finite-stage
fibre point within \(a_n\) of a limit point, ensuring nontrivial
fibres and lower semicontinuity in the limit. The summable discrepancy
gives one value of \(q(y)\) for each source point. The resulting graph
is compact, hence gives a continuous map. Lower semicontinuity and
saturation on the outer boundary give openness via the quotient \(q\).
Inverse images of already allocated boundaries stabilize. Since \(q\)
is injective off the outer boundary, the map has the required separation
of peripheral points. The abstract limit argument is in `Theorems/OpenApproximation`,
and the application and final compositions are in `Spaces/CarpetOpen`.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
