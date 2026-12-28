/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSupportedSpace

/-!
# Combining isotopies in disjoint regions

Finitely many supported isotopies in pairwise disjoint sets may be
performed simultaneously. At every point and every time the result
equals the prescribed map in that region.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.FixedPointIndex.Isotopy

variable {ι X : Type} [MetricSpace X]

/-- Combine supported isotopies, preserving all point tracks on
the disjoint supporting regions. -/
theorem combine {W : ι → Set X} (hd : ∀ i j, i ≠ j → Disjoint (W i) (W j))
    {F : ι → Isotopy X} (hf : ∀ i, F i ∈ supportedIn (W i)) (s : Finset ι) :
    ∃ H : Isotopy X, (∀ t x, (∀ i ∈ s, x ∉ W i) → H.map t x = x) ∧
      ∀ i ∈ s, ∀ t x, x ∈ W i → H.map t x = (F i).map t x := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    exact ⟨.refl X, fun _ _ _ ↦ rfl, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
  | @insert i s hi ih =>
    obtain ⟨H, h₀, h₁⟩ := ih
    have hd' (j) (hj : j ∈ s) := disjoint_left.mp (hd i j (fun he ↦ hi (he.symm ▸ hj)))
    refine ⟨(F i).trans H, fun t x hx ↦ ?_, fun j hj t x hx ↦ ?_⟩
    · change H.map t ((F i).map t x) = x
      rw [hf i t x (hx _ (Finset.mem_insert_self ..))]
      exact h₀ t x (fun _ h ↦ hx _ (Finset.mem_insert_of_mem h))
    · change H.map t ((F i).map t x) = _
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact h₀ t _ (fun j hj ↦ hd' j hj (mapsTo_supportedIn (hf _) t hx))
      rw [hf i t x fun h ↦ hd' j hj h hx]
      exact h₁ j hj t x hx

end TopologyByExample.FixedPointIndex.Isotopy
