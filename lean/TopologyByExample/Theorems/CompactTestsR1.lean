/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace

/-!
# Compact generation of compactly coherent R₁ spaces

A set that passes all the compact Hausdorff tests is saturated under
inseparability. On each compact subspace the separation quotient therefore
provides a compact Hausdorff test for relative closedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set SeparationQuotient

namespace TopologyByExample.CompactTests

/-- Compact coherence suffices for compact generation in a preregular space. -/
theorem two_of_coherent_r1 {X : Type*} [TopologicalSpace X] [R1Space X]
    [CompactlyCoherentSpace X] : CompactlyGeneratedSpace X := by
  refine compactlyGeneratedSpace_of_isClosed fun A ha ↦ ?_
  have sat (x y : X) (h : Inseparable x y) : x ∈ A ↔ y ∈ A := by
    let D : Set X := {x, y}
    have : Finite D := ((finite_singleton y).insert x).to_subtype
    have hd : IsClosed ((Subtype.val : D → X) ⁻¹' A) :=
      CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦
        ha K _ (continuous_subtypeVal.comp hf)
    have hxy : Inseparable (⟨x, by simp [D]⟩ : D) (⟨y, by simp [D]⟩ : D) :=
      (subtype_inseparable_iff _ _).mpr h
    exact hxy.mem_closed_iff hd
  refine (CompactlyCoherentSpace.isClosed_iff A).mpr fun K hK ↦ ?_
  have := isCompact_iff_compactSpace.mp hK
  have : CompactSpace (SeparationQuotient K) := surjective_mk.compactSpace continuous_mk
  let s : SeparationQuotient K → K := Function.surjInv surjective_mk
  have hs : Function.RightInverse s mk := Function.surjInv_eq surjective_mk
  have hc : Continuous s := isInducing_mk.continuous_iff.mpr
    (show Continuous (mk ∘ s) from hs.comp_eq_id.symm ▸ continuous_id)
  have ht := (ha _ _ (continuous_subtypeVal.comp hc)).preimage continuous_mk
  convert ht using 1
  ext z
  exact (sat _ _ ((mk_eq_mk.mp (hs (mk z))).map continuous_subtypeVal)).symm

end TopologyByExample.CompactTests
