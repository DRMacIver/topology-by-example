# Miller non-completeness foundation

This parcel proves an unconditional obstruction for subsets of the actual
`MillerPlane.carrier`. It does not construct Miller's selected subset, does
not discharge the separator or recursion obligations, and does not change
any current study count.

## Exact endpoint

Import `TopologyByExample.Wip.A3MillerNoncomplete` and use
`TopologyByExample.MillerPlane.not_isCompletelyMetrizableSpace_of_dense_countable_composant_intersections`:

```lean
{S : Set MillerPlane.carrier}
(hSd : Dense S)
(hSc : ∀ p : MillerPlane.carrier, (S ∩ composant p).Countable) :
¬ TopologicalSpace.IsCompletelyMetrizableSpace S
```

The subtype has its existing induced topology. The stronger intermediate
`not_isGδ_of_dense_countable_composant_intersections` has the same two
hypotheses and concludes `¬ IsGδ S`.

## Files and proof route

- `Wip/A3MillerBaireSections.lean` proves a product Baire-section theorem
  with independent universes for the factors. For Baire factors and a
  second-countable second factor, a dense G-delta has densely many dense
  sections. A nonempty perfect T1 Baire second factor makes those sections
  uncountable.
- `Wip/A3MillerNoncomplete.lean` constructs the literal open embedding
  `cantorSet × Ioo (-1) 1 → MillerPlane.carrier`, identifies its exact
  range, and pulls back density and the G-delta property. Each section
  injects into a single actual composant, using the existing vertical-path
  theorem. The canonical dense-completely-metrizable G-delta theorem gives
  the final obstruction.

The generic module needs no continuum or CH input. The concrete module
reuses the existing Wip plane-carrier/composant foundations; those earlier
files are not part of this parcel and must not be swept into a checkpoint
merely because they are dependencies.

## Validation

The final warm `lake build TopologyByExample.Wip.A3MillerNoncomplete`
passed without warnings. Targeted environment lint passed for both new
modules. A separate client checked the generic theorem with independent
universes, checked the concrete carrier endpoint, and asserted standard
axioms for the four generic theorems, the strip embedding, and both final
obstructions. No full build, full lint, Python tests, cache deletion or git
operation was run for this parcel.

Machine-readable hashes and check evidence are in
`work/miller-noncomplete/validation.json`; the independent reader's review
is in `work/miller-noncomplete/review.json`.

## Promotion obligations

The four theorem records in this directory are staged only. Their general
theorem statements match the exact declarations. The three generic pages
are self-contained. Before publishing the concrete Miller theorem, link
its named polygonal-arch continuum to the actual carrier definition and
its proved bucket-handle homeomorphism as part of the eventual Miller
parcel. The link to `dense-completely-metrizable-gdelta.md` targets the
existing canonical theorem; the other relative links target this parcel's
pages after they move together into `content/theorems/`.

This handoff was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
