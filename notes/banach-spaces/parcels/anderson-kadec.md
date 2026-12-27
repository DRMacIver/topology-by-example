# A compact model for Anderson–Kadec

The proof is formalised in `Banach.CompactConvex`, `Banach.CompactModel`,
`Banach.BoundaryMatch` and `Banach.AndersonKadec`. The
[space results](../../../content/spaces/real-power/results/convex-bodies.md)
include the extension to unbounded convex bodies.

1. An infinite-dimensional compact convex set in a countable product of
   lines is a Hilbert cube. Choose independent measurements. For consecutive
   projections truncate the larger convex body over a slightly contracted
   copy of the smaller one. The new fibres are nondegenerate intervals
   with continuous endpoints by convexity. Radial rescaling takes the
   truncated body back to the original body, moving the projected points
   arbitrarily little. Iterate with summable errors, preserving separation
   at each earlier scale. Compactness supplies surjectivity of the limit.
2. On a separable Banach space take a countable norming set of linear
   functionals. Add one convex function, a positively weighted sum of
   distances to a dense sequence, with finite first moment. Coordinate
   convergence makes each distance lower semicontinuous. Convergence of
   the sum therefore gives convergence of every distance, hence convergence
   in norm. Take the part of the graph strictly below a fixed high level.
   The domain is a bounded open convex neighbourhood of zero, hence
   homeomorphic to the whole space.
3. In the product topology take the compact closure of the strict
   epigraph below the same level. Its complement of the graph is a
   countable union of compacta by complete metrizability. Each such
   compactum is a Z-set. Indeed one can approximate the identity on
   finitely many measurements by a continuous map into the strict
   epigraph, using convex selection. The implementation weights the
   measurements to form a compact operator into ℓ². Move along a unit
   vector with sufficiently small image until the height agrees with
   the convex function. The length of this move is bounded by twice
   the height bound, so the additional error is arbitrarily small.
4. To embed the compact model into that complement, fixing a prescribed
   compact subset there, use a variable error smaller than the distance
   to the fixed set. On the remaining open set choose a continuous lift
   to the strict epigraph within that error. Choose the lift injective by
   Baire category. Two disjoint compact pieces of the domain can be
   separated by adding an arbitrarily small vector to the map on one
   of them, since the compact set of differences has empty interior in
   the infinite-dimensional Banach space. Let the perturbation go to
   zero at the fixed set.
5. For the ordinary cube and its pseudo-boundary use fresh tail coordinates
   for a relative embedding, recording both a boundary coordinate and a
   copy of the input. Controlled Z-set unknotting and a back-and-forth
   construction now match the two complements by an ambient homeomorphism.
   The pseudo-interior is the countable product of lines.

This brief was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
