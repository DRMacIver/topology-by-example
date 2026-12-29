/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointIsotopy

/-!
# Combining isotopies on disjoint sets

Isotopies with disjoint supports can be performed simultaneously.
Two isotopies without coincidences at positive times give an isotopy
without fixed points at positive times by composing with an inverse.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.FixedPointIndex.Isotopy

open scoped unitInterval

variable {ι X : Type*} [TopologicalSpace X]

/-- Combine a finite family of isotopies which are stationary off
pairwise disjoint sets, preserving all the prescribed point tracks. -/
theorem combine_on {W : ι → Set X} (hd : ∀ i j, i ≠ j → Disjoint (W i) (W j))
    {F : ι → Isotopy X} (hf : ∀ i t x, x ∉ W i → (F i).map t x = x) (s : Finset ι) :
    ∃ H : Isotopy X, (∀ t x, (∀ i ∈ s, x ∉ W i) → H.map t x = x) ∧
      ∀ i ∈ s, ∀ t x, x ∈ W i → H.map t x = (F i).map t x := by
  classical
  have hmap (i t) : MapsTo ((F i).map t) (W i) (W i) := by
    intro x hx
    by_contra he
    exact he ((((F i).map t).injective (hf i t _ he)).symm ▸ hx)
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
      · exact h₀ t _ (fun j hj ↦ hd' j hj (hmap _ t hx))
      rw [hf i t x fun h ↦ hd' j hj h hx]
      exact h₁ j hj t x hx

/-- Two motions that have no coincidences after time zero give an
isotopy with no fixed points after time zero. -/
theorem of_no_coincidences (F G : Isotopy X)
    (h : ∀ t : I, 0 < t → ∀ x, F.map t x ≠ G.map t x) :
    ∃ H : Isotopy X, ∀ t : I, 0 < t → ∀ x, H.map t x ≠ x := by
  let J : Isotopy X :=
    ⟨fun t ↦ (G.map t).symm, fun x ↦ (G.map 0).symm_apply_eq.mpr (G.start x).symm,
      G.continuous_symm, G.continuous⟩
  exact ⟨F.trans J, fun t ht x hx ↦ h t ht x ((G.map t).symm_apply_eq.mp hx)⟩

end TopologyByExample.FixedPointIndex.Isotopy
