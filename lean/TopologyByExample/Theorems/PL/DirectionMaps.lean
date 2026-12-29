/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.DirectionSection

/-!
# Changing the allowed set of directions

Enlarging the allowed set preserves all ambient weights. On a unit
section this identifies a smaller order complex with the corresponding
closed subspace of the larger one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologyByExample.McCord

namespace TopologyByExample.PL.Directions

variable {P : Type*} [PartialOrder P] {s t : Set P}

/-- Regard the same weights as a point of a different cone. -/
def recast (x : Directions s) (h : x.Over t) : Directions t := ⟨x.wt, x.chain, h⟩

@[simp]
theorem recast_wt (x : Directions s) (h : x.Over t) (i : P) : (x.recast h).wt i = x.wt i :=
  rfl

theorem continuous_recast {Z : Type*} [TopologicalSpace Z] {x : Z → Directions s}
    (hx : Continuous x) (h : ∀ z, (x z).Over t) :
    Continuous fun z ↦ (x z).recast (h z) :=
  continuous_of_wt fun i ↦ (continuous_wt (s := s) i).comp hx

theorem over_of_subset (x : Directions s) (ht : s ⊆ t) : x.Over t :=
  fun _ hi ↦ ht (x.mem hi)

/-- Forget the mass at a specified vertex. -/
def erase (x : Directions s) (a : P) : Directions (s \ {a}) := cut _ x.wt x.chain

theorem continuous_erase (a : P) : Continuous (fun x : Directions s ↦ x.erase a) :=
  continuous_cut _ (fun x ↦ x.chain) fun i ↦ continuous_wt i

@[simp]
theorem erase_self (x : Directions s) (a : P) : (x.erase a).wt a = 0 :=
  (x.erase a).off (by simp)

theorem erase_wt (x : Directions s) {a i : P} (hi : i ≠ a) :
    (x.erase a).wt i = x.wt i := by
  by_cases h : i ∈ s
  · exact cut_wt x.chain (show i ∈ s \ {a} from ⟨h, hi⟩)
  rw [x.off h, (x.erase a).off (fun h' ↦ h h'.1)]

theorem eq_of_erase_eq {x y : Directions s} {a : P} (ha : x.wt a = y.wt a)
    (he : x.erase a = y.erase a) : x = y := by
  ext i
  by_cases h : i = a
  · exact h.symm ▸ ha
  rw [← erase_wt x h, ← erase_wt y h, he]

variable [Fintype P]

@[simp]
theorem recast_mass (x : Directions s) (h : x.Over t) : (x.recast h).mass = x.mass := rfl

theorem erase_mass (x : Directions s) (a : P) : (x.erase a).mass + x.wt a = x.mass := by
  classical
  have he (i) : (x.erase a).wt i + ChainMass.point a (x.wt a) i = x.wt i := by
    by_cases hi : i = a
    · simp [hi]
    · rw [erase_wt _ hi, ChainMass.point, ite_eq_right hi, add_zero]
  simpa only [mass, Finset.sum_add_distrib, ChainMass.sum_point] using
    Finset.sum_congr (s₁ := Finset.univ) rfl (fun i _ ↦ he i)

/-- The part supported over a smaller set is another unit section. -/
def partHomeomorph (h : t ⊆ s) : part s t ≃ₜ level t where
  toFun x := ⟨x.val.val.recast x.property, x.val.property⟩
  invFun y := ⟨⟨y.val.recast (y.val.over_of_subset h), y.property⟩, fun _ hi ↦ y.val.mem hi⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_recast (t := t)
    (continuous_subtypeVal.comp continuous_subtypeVal) fun x : part s t ↦ x.property).subtype_mk _
  continuous_invFun := ((continuous_recast
    (x := fun y : level t ↦ y.val) continuous_subtypeVal
    fun y ↦ y.val.over_of_subset h).subtype_mk _).subtype_mk _

theorem partHomeomorph_wt (h : t ⊆ s) (x : part s t) (i : P) :
    (partHomeomorph h x).val.wt i = x.val.val.wt i := rfl

omit [Fintype P] in
/-- Add a nonnegative weight at a vertex comparable with the support.
The remaining coordinates are unchanged. -/
theorem exists_adjoin {a : P} (ha : a ∈ s) (x : Directions (s \ {a}))
    (hc : ∀ ⦃i⦄, 0 < x.wt i → a ≤ i ∨ i ≤ a) {r : ℝ} (hr : 0 ≤ r) :
    ∃ y : Directions s, y.wt a = r ∧ y.erase a = x := by
  let f := x.wt + ChainMass.point a r
  have h (i : P) (hi : i ≠ a) : f i = x.wt i := by
    simp [f, ChainMass.point, hi]
  have he : f a = r := by
    simp [f, x.off (i := a) (by simp)]
  have h' (i) (hi : 0 < f i) : i = a ∨ 0 < x.wt i :=
    or_iff_not_imp_left.mpr fun hn ↦ h i hn ▸ hi
  have hw : ChainMass f := by
    refine ⟨fun i ↦ add_nonneg (x.nonneg i) (ChainMass.point_nonneg hr a i), ?_⟩
    intro i j hi hj
    rcases h' i hi with rfl | h₁ <;> rcases h' j hj with rfl | h₂
    · exact Or.inl le_rfl
    · exact hc h₂
    · exact (hc h₁).symm
    · exact x.chain.comparable h₁ h₂
  let y : Directions s := ⟨f, hw, fun i hi ↦
    (h' i hi).elim (fun e ↦ e.symm ▸ ha) fun hp ↦ (x.mem hp).1⟩
  refine ⟨y, he, ext fun i ↦ ?_⟩
  by_cases hi : i = a
  · subst i
    rw [erase_self, x.off (by simp)]
  · rw [erase_wt _ hi]
    exact h _ hi

end TopologyByExample.PL.Directions
