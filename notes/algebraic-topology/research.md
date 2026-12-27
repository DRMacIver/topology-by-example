# Algebraic topology survey and working questions

This is the original plan. The [survey](README.md) records the results
after checking the proposed arguments, including changes of example and
cases where a separate solution reached the catalogue first. In
particular the sphere product used in the example has a three-sphere
as its second factor.

The starting revision is `bc1c08a36`. The catalogue records 11,689 questions.
The compact CW study at this revision lists 320 witnesses among 443 candidates.
The counts and mathematical statements in older notes need comparison with
the current sources, the solution ledger and the study replay.

The coordinator will survey the library, its uses and its missing interfaces,
work on path components, real images, homology in low degrees and examples
outside the Hausdorff setting, integrate the parcels below and verify the batch.
The initial catalogue targets include TBE-OP-11328, 11407, 11421, 11428,
11441 and 11451. Check the original types and all side conditions.

- **Expected.** Finite generation of degree zero over a nontrivial ring
  makes the set of path components finite. In an extremally disconnected
  space the closures of disjoint opens are disjoint clopens, so every
  pairwise disjoint family of nonempty opens is finite. In a locally
  countable space real functions are constant on paths by compactness of
  path images. Each real function therefore has finite range.
- **Expected.** Replace the limit point of an ultrafilter space by a
  prescribed Hausdorff space. Every neighbourhood of a point in this fibre
  meets the isolated part in a filter member. This should give a sober
  extremally disconnected space with all the loops and homology in
  positive degree of the fibre. The fibre need not be a retract.
- **Correction.** Adjoining a closed point below an open subspace contracts
  the whole space. This fails for TBE-OP-11451 because the whole space
  is an admissible contractible neighbourhood. The dual construction,
  adding a generic point, still looks useful for TBE-OP-11428. It leaves
  the old space closed. A Menger space on which the second player has
  no winning strategy should retain both properties after this extension
  and multiplication by a circle. The product has the homotopy type of
  the circle.
- **Checked.** In the finite support extension of an infinite compact
  totally separated space every compact connected subset is finite.
  A compact set lies in a chart indexed by a finite set of points. Each
  original point outside the index is separated from all the vertices in
  the chart, and from any other specified original point, by a relatively
  clopen set. Each sphere map consequently has image with a common
  specialisation, using finiteness of the zero-sphere in degree zero.
  Yet a contraction would carry the entire original compactum into
  one point through a single chart, impossible by the same separation
  argument. Take the countable power. It remains ultraconnected and weakly
  contractible, but no neighbourhood contracts even in the ambient space
  since some coordinate is unrestricted. The proof of TBE-OP-11451 uses
  the one-point compactification of the discrete natural numbers.
- **Expected.** Sequential equivalence preserves maps and homotopies on
  metrizable domains and all the algebraic properties calculated from
  homotopy groups and singular homology. Keep the cocountable opens of
  a sequential Hausdorff space. On an uncountable input the resulting
  space is hyperconnected and has the ω-Rothberger property. If the input
  is strongly locally homogeneous and deletion of a countable set leaves
  it connected, supported homeomorphisms of each surviving open set
  act transitively, and they descend through the coarsening. Products of
  two nontrivial connected Tychonoff spaces have this deletion property.
  The horizontal and vertical lines missing the countable set form a dense
  connected subset. Try the circle times the two-sphere for TBE-OP-11436
  and 11457, and two copies of a coarsened circle for TBE-OP-11423.
- **Expected.** For TBE-OP-11370, add two isolated points to a nondiscrete
  zero-dimensional Hausdorff P-space and require every neighbourhood of
  every original point to contain both additions. This remains a P-space
  and has a dense pair. A neighbourhood at a nonisolated original point
  contains two original points. A clopen partition separating them retracts
  the whole extension onto the four-point finite circle in the neighbourhood.
- **Expected.** For TBE-OP-11637 and 11639, a homeomorphism acts by a sign
  in each degree with rational Betti number one on a compact CW complex.
  The rational scalar of the induced map preserves the image of the finitely
  generated integral group. This nonzero invariant lattice proves integrality
  of the scalar. The inverse gives its reciprocal in the integers, so it is
  a unit. In degree zero the augmentation suffices. When every Betti number
  is at most one, the Lefschetz number thus agrees modulo two with the
  Euler characteristic. An odd Euler characteristic forces a fixed point.
  Look for a homogeneous example with these hypotheses and a circle retract.

The [CW and category](parcels/category.md), [fixed-point constructions](parcels/wedges.md)
and [homotopy](parcels/homotopy.md) briefs specify independent tasks.
All proposed arguments require checking before any mathematical result
is recorded as proved. Workers keep their own notes in `work/` and use
the shared build lock for targeted Lake builds.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
