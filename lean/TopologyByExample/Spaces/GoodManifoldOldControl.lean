/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldOldPlane

/-!
# Retained controls in the glued old stage

Continuous blowdown, density of the native strip and closedness of the old
origins pass to the explicitly glued old topology. The proofs inspect its
generating open pieces, so these properties require no extra old-stage choices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold.EarlierStages

variable {a : Index} (D : EarlierStages a)

/-- Closedness in the glued topology is detected on its generating pieces. -/
theorem isClosed_old_iff (C : Set D.Old) :
    IsClosed C ↔ ∀ i, IsClosed (D.piece i ⁻¹' C) := by
  rw [← isOpen_compl_iff, D.isOpen_old_iff]
  simp only [preimage_compl, isOpen_compl_iff]

/-- Earlier continuous blowdowns give the actual continuous old-stage blowdown. -/
theorem continuous_blowdown
    (h : ∀ b : Iio a, Continuous (fun p : D.Stage b ↦ blowdown p.val)) :
    Continuous (fun p : D.Old ↦ blowdown p.val) := by
  rw [D.continuous_old_iff]
  intro i
  cases i with
  | none =>
    exact (continuous_subtypeVal.comp continuous_fst).prodMk
      ((continuous_subtypeVal.comp continuous_snd).subtype_mk _)
  | some b => exact h b

/-- Density of the retained strips in earlier stages makes the entire native strip dense. -/
theorem denseRange_strip (h : ∀ b : Iio a, DenseRange (D.strip b)) :
    DenseRange (D.piece none) := by
  intro p
  obtain ⟨i, q, rfl⟩ := D.exists_piece p
  cases i with
  | none => exact subset_closure (mem_range_self q)
  | some b =>
    have hq : D.piece (some b) q ∈ closure (D.piece (some b) '' range (D.strip b)) :=
      image_closure_subset_closure_image (D.continuous_piece (some b)) ⟨q, h b q, rfl⟩
    apply closure_mono _ hq
    rintro _ ⟨_, ⟨r, rfl⟩, rfl⟩
    exact ⟨boundedStripTransition b.property.le r, rfl⟩

/-- All old origins form a closed set if the origin sets were closed in every earlier stage. -/
theorem isClosed_originSet
    (h : ∀ b : Iio a, IsClosed {p : D.Stage b | ∃ c : PositiveIndex, p.val = origin c}) :
    IsClosed {p : D.Old | ∃ c : PositiveIndex, p.val = origin c} := by
  rw [D.isClosed_old_iff]
  intro i
  cases i with
  | none =>
    have he : D.piece none ⁻¹' {p : D.Old | ∃ c : PositiveIndex, p.val = origin c} = ∅ := by
      ext p
      simp only [mem_preimage, mem_ofPred_eq, mem_empty_iff_false, iff_false]
      rintro ⟨c, hc⟩
      change Sum.inl _ = Sum.inr _ at hc
      cases hc
    rw [he]
    exact isClosed_empty
  | some b => exact h b

end TopologyByExample.GoodManifold.EarlierStages
