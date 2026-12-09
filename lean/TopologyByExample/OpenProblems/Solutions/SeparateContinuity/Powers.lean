/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SeparateContinuity.ProductDeltaNonmeager
public import TopologyByExample.OpenProblems.Solutions.SeparateContinuity.GroupContinuity

/-!
# Paratopological groups homeomorphic to products of complete metric spaces

A paratopological group whose underlying space is homeomorphic to a product of complete metric
spaces is a topological group. In particular this holds for spaces homeomorphic to `ℝ^I` or to
`ℤ^I` (with `ℤ` discrete), for any index type `I`; no cardinality assumption on `I` is needed.

The proof combines three facts proved in this directory: products of complete metric spaces are
`Δ`-nonmeager (`deltaNonmeager_pi`), being `Δ`-nonmeager and being regular are preserved by
homeomorphisms, and regular `Δ`-nonmeager paratopological groups are topological groups
(`isTopologicalGroup_of_deltaNonmeager_of_continuousMul`).

The theorem is a special case of W. B. Moors, *Any semitopological group that is homeomorphic to
a product of Čech-complete spaces is a topological group*, Set-Valued Var. Anal. 21 (2013)
627–633 (read directly), and of E. Reznichenko, *Continuity of the inverse*, Moscow Univ. Math.
Bull. 77 (2022) 199–203, Theorems 1 and 3 (read directly). Our route follows Reznichenko's (via
`Δ`-nonmeager spaces) rather than Moors's (via the `G(D)`-game); the proof that products are
`Δ`-nonmeager is a direct argument written for this development.

## Main results

* `isTopologicalGroup_of_homeomorph_pi`: the general statement for products of complete metric
  spaces.
* `isTopologicalGroup_of_homeomorph_pi_real`, `isTopologicalGroup_of_homeomorph_pi_int`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SeparateContinuity

/-- A paratopological group homeomorphic to a regular `Δ`-nonmeager space is a topological
group. -/
theorem isTopologicalGroup_of_homeomorph {G X : Type*} [Group G] [TopologicalSpace G]
    [ContinuousMul G] [TopologicalSpace X] [RegularSpace X] (hX : DeltaNonmeager X)
    (e : G ≃ₜ X) : IsTopologicalGroup G := by
  have : RegularSpace G := e.isEmbedding.isInducing.regularSpace
  exact isTopologicalGroup_of_deltaNonmeager_of_continuousMul (hX.of_homeomorph e.symm)

/-- **Moors; Reznichenko.** A paratopological group homeomorphic to a product of complete metric
spaces is a topological group. -/
theorem isTopologicalGroup_of_homeomorph_pi {G : Type*} [Group G] [TopologicalSpace G]
    [ContinuousMul G] {ι : Type*} {M : ι → Type*} [∀ i, MetricSpace (M i)]
    [∀ i, CompleteSpace (M i)] [∀ i, Nonempty (M i)] (e : G ≃ₜ ∀ i, M i) :
    IsTopologicalGroup G :=
  isTopologicalGroup_of_homeomorph deltaNonmeager_pi e

/-- A paratopological group homeomorphic to `ℝ^I` is a topological group. -/
theorem isTopologicalGroup_of_homeomorph_pi_real {G : Type*} [Group G] [TopologicalSpace G]
    [ContinuousMul G] {I : Type*} (e : G ≃ₜ (I → ℝ)) : IsTopologicalGroup G :=
  isTopologicalGroup_of_homeomorph_pi e

/-- A paratopological group homeomorphic to `ℤ^I` (with `ℤ` discrete) is a topological group. -/
theorem isTopologicalGroup_of_homeomorph_pi_int {G : Type*} [Group G] [TopologicalSpace G]
    [ContinuousMul G] {I : Type*} (e : G ≃ₜ (I → ℤ)) : IsTopologicalGroup G :=
  isTopologicalGroup_of_homeomorph_pi e

end TopologyByExample.SeparateContinuity
