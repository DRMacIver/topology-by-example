# Algebraic topology survey and working questions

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
- **Expected.** A closed point below an open subspace contracts the whole
  space and forces any two nonempty closed subsets to meet. It preserves
  failure of a local contraction condition at a point of the open part.
  The dual construction, adding a generic point, preserves failures of
  covering games on the original closed subspace.

The [CW and category](parcels/category.md), [fixed-point constructions](parcels/wedges.md)
and [homotopy](parcels/homotopy.md) briefs specify independent tasks.
All proposed arguments require checking before any mathematical result
is recorded as proved. Workers keep their own notes in `work/` and use
the shared build lock for targeted Lake builds.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
