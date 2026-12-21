/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.SetTheory.Cardinal.Basic
import Mathlib.Tactic.TypeStar

/-!
# Nontrivial point stabilizers in strongly locally homogeneous T₁ spaces

In a strongly locally homogeneous T₁ space with at least three points, every
point is fixed by a nontrivial autohomeomorphism. If some other point is not
isolated, an open neighbourhood missing the given point supports a move of
that point; otherwise two distinct isolated points outside the given point can
be transposed.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.SlhStabilizers

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem exists_two_ne (h3 : 3 ≤ #X) (x : X) :
    ∃ y z : X, y ≠ x ∧ z ≠ x ∧ y ≠ z := by
  classical
  by_contra h
  push Not at h
  let s : Set X := if hn : ∃ y : X, y ≠ x then {hn.choose} else ∅
  have hsub : Set.univ ⊆ ({x} : Set X) ∪ s := by
    intro a _
    by_cases hax : a = x
    · exact Or.inl hax
    · have hn : ∃ y : X, y ≠ x := ⟨a, hax⟩
      have hs : s = {hn.choose} := dite_eq_left hn
      rw [hs]
      exact Or.inr (h a hn.choose hax hn.choose_spec)
  have hsle : #s ≤ 1 := by
    dsimp [s]
    split_ifs
    · exact le_of_eq (mk_singleton _)
    · rw [Cardinal.mk_eq_zero]; exact zero_le
  have hle : #X ≤ 2 := by
    calc #X = #(Set.univ : Set X) := mk_univ.symm
      _ ≤ #(({x} : Set X) ∪ s : Set X) := mk_le_mk_of_subset hsub
      _ ≤ #({x} : Set X) + #s := mk_union_le _ _
      _ ≤ 1 + 1 := add_le_add (by simp only [mk_singleton, le_refl]) hsle
      _ = 2 := by norm_num
  have hlt : (2 : Cardinal) < 3 := by norm_num
  exact hlt.not_ge (h3.trans hle)

/-- A T₁ strongly locally homogeneous space with at least three points has
nontrivial point stabilizers. -/
theorem nontrivial_point_stabilizers [StronglyLocallyHomogeneousSpace X] [T1Space X]
    (h3 : 3 ≤ #X) : ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  classical
  intro x
  by_cases hnoniso : ∃ y : X, y ≠ x ∧ ¬ IsOpen ({y} : Set X)
  · obtain ⟨y, hyx, hnotopen⟩ := hnoniso
    have hW : IsOpen ({x}ᶜ : Set X) := isClosed_singleton.isOpen_compl
    obtain ⟨U, hUo, hyU, hUW, htrans⟩ := StronglyLocallyHomogeneousSpace.out y ({x}ᶜ) hW hyx
    have hne : ∃ z ∈ U, z ≠ y := by
      by_contra hall
      push Not at hall
      have hUeq : U = {y} := subset_antisymm (fun z hz ↦ hall z hz) (singleton_subset_iff.mpr hyU)
      exact hnotopen (hUeq ▸ hUo)
    obtain ⟨z, hzU, hzy⟩ := hne
    obtain ⟨e, hey, hfix⟩ := htrans y hyU z hzU
    refine ⟨e, hfix x (fun hxU ↦ hUW hxU rfl), fun he ↦ hzy ?_⟩
    have : e y = y := by rw [he]; rfl
    exact hey.symm.trans this
  · push Not at hnoniso
    obtain ⟨y, z, hyx, hzx, hyz⟩ := exists_two_ne h3 x
    have hyo : IsOpen ({y} : Set X) := hnoniso y hyx
    have hzo : IsOpen ({z} : Set X) := hnoniso z hzx
    have hyc : IsClosed ({y} : Set X) := isClosed_singleton
    have hzc : IsClosed ({z} : Set X) := isClosed_singleton
    let f : X ≃ X := Equiv.swap y z
    have hcont : Continuous f := by
      rw [continuous_def]
      intro U hU
      have hcompl : IsOpen (({y, z} : Set X)ᶜ) := (hyc.union hzc).isOpen_compl
      have hdecomp : f ⁻¹' U = (U ∩ ({y, z} : Set X)ᶜ) ∪
          (if z ∈ U then {y} else ∅) ∪ (if y ∈ U then {z} else ∅) := by
        ext a
        by_cases hay : a = y
        · rw [hay]
          simp only [mem_preimage, f, Equiv.swap_apply_left, mem_union, mem_inter_iff,
            mem_compl_iff, mem_insert_iff, mem_singleton_iff, true_or, not_true_eq_false,
            and_false, false_or]
          by_cases hzu : z ∈ U <;> by_cases hyu : y ∈ U <;>
            simp [hzu, hyz]
        · by_cases haz : a = z
          · rw [haz]
            simp only [mem_preimage, f, Equiv.swap_apply_right, mem_union, mem_inter_iff,
              mem_compl_iff, mem_insert_iff, mem_singleton_iff, or_true, not_true_eq_false,
              and_false, false_or]
            by_cases hzu : z ∈ U <;> by_cases hyu : y ∈ U <;>
              simp [hyu, Ne.symm hyz]
          · simp only [mem_preimage, f, Equiv.swap_apply_of_ne_of_ne hay haz, mem_union,
              mem_inter_iff, mem_compl_iff, mem_insert_iff, mem_singleton_iff, hay, haz, or_self,
              not_false_eq_true, and_true]
            by_cases hzu : z ∈ U <;> by_cases hyu : y ∈ U <;>
              simp [hay, haz]
      rw [hdecomp]
      refine ((hU.inter hcompl).union ?_).union ?_
      · split_ifs
        · exact hyo
        · exact isOpen_empty
      · split_ifs
        · exact hzo
        · exact isOpen_empty
    have hinv : f.symm = f := Equiv.symm_swap y z
    let e : X ≃ₜ X :=
      { toEquiv := f
        continuous_toFun := hcont
        continuous_invFun := hinv ▸ hcont }
    refine ⟨e, Equiv.swap_apply_of_ne_of_ne hyx.symm hzx.symm, fun he ↦ hyz ?_⟩
    have : e y = y := by rw [he]; rfl
    exact (Equiv.swap_apply_left y z).symm.trans this |>.symm

end TopologyByExample.SlhStabilizers
