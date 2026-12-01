/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HartModifiedCocountable

/-!
# The two pieces of Hart's modified cocountable topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.HartModifiedCocountable

/-- Inclusion of the real line with its cocountable topology. -/
def cocountableInclusion : CocountableTopology ℝ → HartModifiedCocountable :=
  left ∘ CocountableTopology.of.symm

/-- The real-part inclusion is injective. -/
theorem cocountableInclusion_injective : Function.Injective cocountableInclusion :=
  Sum.inl_injective.comp CocountableTopology.of.symm.injective

/-- The real-part inclusion is continuous. -/
theorem continuous_cocountableInclusion : Continuous cocountableInclusion :=
  continuous_def.mpr fun s hs ↦ CocountableTopology.isOpen_iff.mpr fun hne ↦ by
    have hsn : s.Nonempty := by
      obtain ⟨x, hx⟩ := hne
      exact ⟨cocountableInclusion x, hx⟩
    exact ((hs hsn).1).preimage cocountableInclusion_injective

/-- The real-part inclusion is open. -/
theorem isOpenMap_cocountableInclusion : IsOpenMap cocountableInclusion := by
  intro s hs hne
  have hsn : s.Nonempty := by
    obtain ⟨_, a, ha, _⟩ := hne
    exact ⟨a, ha⟩
  have hc := CocountableTopology.isOpen_iff.mp hs hsn
  let : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  refine ⟨((hc.image cocountableInclusion).union (countable_range right)).mono ?_, ?_⟩
  · intro x hx
    cases x with
    | inl a =>
      apply Or.inl
      refine ⟨CocountableTopology.of a, ?_, rfl⟩
      intro ha
      exact hx ⟨CocountableTopology.of a, ha, rfl⟩
    | inr b => exact Or.inr ⟨b, rfl⟩
  · have he : right ⁻¹' (cocountableInclusion '' s) = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      rintro x ⟨a, _, ha⟩
      exact Sum.inl_ne_inr ha
    rw [he]
    exact isOpen_empty

/-- The cocountable real part is an open subspace with exactly its original topology. -/
theorem isOpenEmbedding_cocountableInclusion : IsOpenEmbedding cocountableInclusion :=
  .of_continuous_injective_isOpenMap continuous_cocountableInclusion
    cocountableInclusion_injective isOpenMap_cocountableInclusion

/-- Closed subsets of the attached sequence remain closed in the whole space. -/
theorem isClosedMap_right : IsClosedMap right := by
  intro s hs
  apply isOpen_compl_iff.mp
  intro _
  let : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  refine ⟨by simpa using (countable_univ.mono (subset_univ s)).image right, ?_⟩
  have he : right ⁻¹' (right '' s)ᶜ = sᶜ := by
    rw [preimage_compl, preimage_image_eq _ (show Function.Injective right from Sum.inr_injective)]
  rw [he]
  exact hs.isOpen_compl

/-- The attached sequence is a closed subspace with exactly its original topology. -/
theorem isClosedEmbedding_right : IsClosedEmbedding right :=
  .of_continuous_injective_isClosedMap continuous_right Sum.inr_injective isClosedMap_right

end TopologyByExample.HartModifiedCocountable
