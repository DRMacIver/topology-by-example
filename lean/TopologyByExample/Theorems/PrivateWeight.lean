/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.PrivateSize
import TopologyByExample.Cardinals.StandardCompact
import TopologyByExample.Cardinals.Inequalities

/-!
# Weight of a private extension

Expand the members of a basis and adjoin the isolated singletons. The
original subspace and its leaves give the matching lower bounds.

This file was written by Codex (OpenAI's GPT-6) working under the direction of
Evgenii Pavlov.
-/

public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.PrivateExtension

open Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Weight of the private extension is the larger of the original weight and size. -/
theorem weight_le_iff {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ) :
    weight (PrivateExtension X) ≤ κ ↔ weight X ≤ κ ∧ #X ≤ κ := by
  constructor
  · intro h
    exact ⟨(Cardinals.Standard.weight_le_of_embedding embedding.isEmbedding).trans h,
      (density_le_iff hk).mp ((Cardinals.density_le_weight _).trans h)⟩
  rintro ⟨hw, hc⟩
  obtain ⟨B, hb, hB⟩ := (Cardinals.weight_le_iff hk).mp hw
  let F : B ⊕ X ⊕ X → Set (PrivateExtension X) :=
    Sum.elim (fun V ↦ expand V.val) (Sum.elim (fun x ↦ {leaf x false}) fun x ↦ {leaf x true})
  refine (Cardinals.weight_le_iff hk).mpr
    ⟨range F, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨(v | x | x), rfl⟩
    · exact open_expand (hb.isOpen v.property)
    · exact open_leaf x false
    · exact open_leaf x true
  · rintro (x | ⟨x, i⟩) U hx hU
    · obtain ⟨V, hv, hy, hsub⟩ := hb.isOpen_iff.mp hU.1 x hx
      exact ⟨_, mem_range_self (f := F) (.inl ⟨V, hv⟩), hy,
        (preimage_mono hsub).trans (expand_subset hU)⟩
    · cases i
      · exact ⟨_, mem_range_self (f := F) (.inr (.inl x)), rfl, singleton_subset_iff.mpr hx⟩
      · exact ⟨_, mem_range_self (f := F) (.inr (.inr x)), rfl, singleton_subset_iff.mpr hx⟩
  · simp only [mk_sum, lift_id]
    exact add_le_of_le hk hB (add_le_of_le hk hc hc)

/-- Characterization at the continuum. -/
theorem weightAtMostContinuum_iff :
    WeightAtMostContinuum (PrivateExtension X) ↔ WeightAtMostContinuum X ∧ #X ≤ 𝔠 := by
  rw [← weight_le_continuum_iff, ← weight_le_continuum_iff]
  exact weight_le_iff aleph0_le_continuum

end TopologyByExample.PrivateExtension
