# External formal mathematics review, 12 December 2026

I screened the public result indexes and source trees for statements that connect
to existing definitions, then checked the closest matches against the Lean library
and open-problem catalogue. This was a relevance review, not a verification of
the upstream projects. The local adaptations and their licences are recorded in
[LICENSING.md](../LICENSING.md).

## Mira

The [distance-colouring argument](https://github.com/Mira-Cult/math/tree/f2954b0fe94cafe25e3cf38589cd565d60e69d44/notes/set-theory/z-ramsey-ultrafilters)
fits the existing theory of selective ultrafilters. I wrote [an independent proof](../lean/TopologyByExample/Theorems/DistanceRamsey.lean).
For a free ultrafilter on ℕ, testing binary colourings of distances suffices
for selectivity. Thus the hypothesis gives both the P-point conclusion and the
hypothesis of [Mathias's analytic partition theorem](../lean/TopologyByExample/Theorems/MathiasAnalytic.lean).
On ℤ, passing to the half-line selected by the ultrafilter makes absolute
value injective and distance-preserving. No existence assumption is discharged.

The [MIT release](https://github.com/Mira-Cult/math/blob/f2954b0fe94cafe25e3cf38589cd565d60e69d44/LICENSE.md)
also enabled a direct port of the tall ideal proof. In
[SelectiveAvoidance](../lean/TopologyByExample/Theorems/SelectiveAvoidance.lean)
we apply it to any nonempty nowhere dense family of selective points in ℕ*.
The sets of naturals belonging to none of those ultrafilters form a nonanalytic
ideal. Nowhere density lets us refine any nonempty basic clopen to miss the
family. For a positive set, choosing one ultrafilter containing it lets us apply
diagonal selection inside that set.

Two distinctions matter for the open-problem catalogue.

- The [two-point set paper](https://github.com/Mira-Cult/math/tree/f2954b0fe94cafe25e3cf38589cd565d60e69d44/notes/geometry/borel-two-point-sets)
  restricts the Hausdorff measure of a hypothetical Borel example. Neither
  Mauldin existence question in the catalogue follows from this restriction.
- The [tall analytic ideal theorem](https://github.com/Mira-Cult/math/tree/f2954b0fe94cafe25e3cf38589cd565d60e69d44/notes/set-theory/tall-analytic-ideals)
  concerns homogeneous positive subsets inside **every** positive set.
  A positive branch through a tree and preservation of ultrafilters by a forcing
  are different conclusions. No matching catalogue question was identified.

## OpenAI

Three small [topology modules](https://github.com/openai/math/tree/231fff3d84657fd4e36282e32c099d048bbe6b68/lean/OAI/Topology)
supply the imported proofs. [ChartedParacompact](../lean/TopologyByExample/Theorems/ChartedParacompact.lean)
uses our open-subspace criterion. [FiniteKrullDimension](../lean/TopologyByExample/Theorems/FiniteKrullDimension.lean)
combines the sober-space comparison with our finite specialization-order
lemmas. The resulting singleton tests concern Krull dimension. The finite
study's covering dimension has its own minimal-element formula.

The [nonexpansive mapping proof](../lean/OAI/README.md) already comes from this
revision. We also already have a [Hilbert–Smith development](../lean/HilbertSmith/README.md).
The [separable quotient formalization](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/lean/docs/323.md)
rules out certain bounded linear surjections under CH. Our question about
a quotient of the additive group homeomorphic to ℝ^ω allows a nonlinear
homeomorphism and a nonnormable target. The [Partition Principle model](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/lean/docs/244.md)
targets failure of Choice, outside our current ZFC model certificates.

## Anthropic

Of the [six projects](https://github.com/anthropics/formal-math/tree/6bb031d7ecd6f25331359cd20e5d4333f389da9b),
the [Hilbert space result](https://github.com/anthropics/formal-math/blob/6bb031d7ecd6f25331359cd20e5d4333f389da9b/isp-hilbert-spaces/Statement.lean)
was closest. Its invariant subspaces are closed complex linear subspaces
of ℓ². The assertion does not exclude invariant closed subsets in general,
and the operator is not required to be a homeomorphism. I found no direct
application in the current studies. The lattices project treats computational
lattice problems, unrelated to the order structures in the domain study.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
