/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleFamilies

/-!
# Detecting the bounding number with isolated enumerations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics

namespace Family

variable {A : Family}

/-- Pointwise and eventual bounds give the same countability criterion. -/
theorem countable_of_eventual (h : LindelofSpace A.space) (g : ℕ → ℕ) :
    {f ∈ A.members | f ≤ᶠ[atTop] g}.Countable := by
  have hc := A.lindelof_iff_bounds.mp h
  refine (countable_iUnion (fun m : ℕ ↦ hc (fun n ↦ max m (g n)))).mono ?_
  rintro f ⟨hf, hfg⟩
  obtain ⟨N, hN⟩ := eventually_atTop.1 hfg
  refine mem_iUnion.mpr ⟨f N, hf, fun n ↦ ?_⟩
  rcases le_total n N with hn | hn
  · exact le_max_of_le_left ((A.increasing f hf).monotone hn)
  · exact le_max_of_le_right (hN n hn)

/-- An uncountable Lindelöf example forces the bounding number down to ℵ₁. -/
theorem bounding_eq (hu : ¬A.members.Countable) (h : LindelofSpace A.space) :
    boundingNumber = ℵ₁ := by
  have hs : #OmegaOne ≤ #A.members := by
    rw [OrdinalCardinalities.omegaOne, aleph_one_le_iff]
    exact not_le.mp fun hc ↦ hu (le_aleph0_iff_set_countable.mp hc)
  obtain ⟨e⟩ := hs
  refine boundingNumber_eq_aleph_one_iff.mpr ⟨fun a ↦ (e a).val, ?_⟩
  rintro ⟨g, hg⟩
  have hi : Function.Injective (fun a ↦ (e a).val) :=
    Subtype.val_injective.comp e.injective
  have hc : (range fun a ↦ (e a).val).Countable := by
    refine (countable_of_eventual h g).mono ?_
    rintro _ ⟨a, rfl⟩
    exact ⟨(e a).property, hg _ (mem_range_self a)⟩
  have hl := le_aleph0_iff_set_countable.mpr hc
  rw [mk_range_eq _ hi, OrdinalCardinalities.omegaOne] at hl
  exact aleph0_lt_aleph_one.not_ge hl

end Family

end TopologyByExample.MichaelScale
