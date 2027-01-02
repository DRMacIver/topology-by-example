/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRowSpectrum.Visible
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Simultaneously prescribing the first four ideals of supports

Apply the three-ideal realization construction once, with the finite
groups of labels from the expansion argument. The countable power
already has strong Fréchet selection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function
open scoped Cardinal

namespace TopologyByExample.Alpha.RowSpectrum

open TopologyByExample.Alpha.Matrix CardinalCharacteristics Triple Timing

variable {W : Kind → Set (Set ℕ)}

/-- A common model for the first four ideals, at this stage allowing
the fourth property on every support. -/
theorem matrix (h : pseudoIntersectionNumber = 𝔠) (hw : Laws W) :
    ∃ T : Set (Set D), (∀ i, Avoids T (row i)) ∧ Model (Raw.origin T) ∧
      BaseOne (Raw.origin T) row ∧
      ∀ L k, L ∈ success (Raw.origin T) visible k ↔ k = .four ∨ L ∈ W k := by
  by_cases hb : firstBound W = univ
  · refine ⟨∅, fun _ _ h ↦ h.elim, Raw.full_model,
      fun _ _ _ ↦ ⟨univ, Raw.all_converge, fun _ ↦ by simp⟩, fun L k ↦ ?_⟩
    have hL := (firstBound_iff hw L).mp (hb.symm ▸ mem_univ _)
    exact iff_of_true ((Raw.all_converge.subset (subset_univ _)).selectsOn k)
      (.inr (hw.nested .one k (by cases k <;> decide) hL))
  have ht : TallIdeal.Tall univ := fun S hs ↦ ⟨S, Subset.rfl, hs, mem_univ _⟩
  obtain ⟨m, p, hm⟩ := construct h (bounds hw) ht hb
  refine ⟨m.tests, m.rows, model m, base hm, fun L k ↦ ?_⟩
  change @SelectsOn D (grid m.tests) k (0, 0) (block visible L) ↔ _
  rw [visible_block]
  exact (built_iff hm k).trans (requires_iff hw L k)

end TopologyByExample.Alpha.RowSpectrum
