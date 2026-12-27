/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.NormHull
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.Projection

/-!
# Independent subspaces with vanishing norm

One can select any finite number of annihilating subspaces, with a
projection onto each that kills all the others. When adding a new
subspace, compose the previous projections with the complementary
projection of the new one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Moment

/-- A system of coordinate projections for the finite subspaces. -/
def Splits (s : Finset ℕ) (W : ℕ → Window) (p : ℕ → V →ₗ[Scalar] V) : Prop :=
  ∀ j ∈ s, ∀ x ∈ (W j).val, ∀ i ∈ s, p i x = if i = j then x else 0

theorem exists_next {f : Full} (hf : f ∈ fullHull) (U : Window) :
    ∃ T : Window, T.norm f = 0 ∧ ∃ q : V →ₗ[Scalar] V,
      (∀ x ∈ T.val, q x = x) ∧ ∀ x ∈ U.val, q x = 0 := by
  let D := (U.val : Set V) \ {0}
  obtain ⟨T, hd, ht⟩ := mem_fullHull.mp hf D U.property.sdiff (fun h ↦ h.2 rfl)
  have h : Disjoint U.val T.val := Submodule.disjoint_def.mpr fun x hu hv ↦
    Classical.byContradiction fun hn ↦ Set.disjoint_left.mp hd hv ⟨hu, hn⟩
  obtain ⟨L, hl, hc⟩ := h.exists_isCompl
  refine ⟨T, ht, T.val.projection L hc.symm, ?_, ?_⟩
  · exact fun _ hx ↦ Submodule.projection_apply_of_mem_left hc.symm hx
  · exact fun _ hx ↦ Submodule.projection_apply_of_mem_right hc.symm (hl hx)

theorem exists_split_norms {f : Full} (hf : f ∈ fullHull) (s : Finset ℕ) :
    ∃ (U : Window) (W : ℕ → Window) (p : ℕ → V →ₗ[Scalar] V),
      Splits s W p ∧ (∀ i ∈ s, (W i).val ≤ U.val) ∧ ∀ i ∈ s, (W i).norm f = 0 := by
  induction s using Finset.induction_on with
  | empty =>
    exact ⟨Window.trivial, fun _ ↦ Window.trivial, fun _ ↦ 0, by simp [Splits]⟩
  | @insert a s ha ih =>
    obtain ⟨U, W, p, hs, hu, hw⟩ := ih
    obtain ⟨T, ht, q, hq, hq'⟩ := exists_next hf U
    let W' := fun i ↦ if i = a then T else W i
    let p' := fun i ↦ if i = a then q else (p i).comp (LinearMap.id - q)
    have hne : ∀ i ∈ s, i ≠ a := fun i hi e ↦ ha (e ▸ hi)
    refine ⟨U.join T, W', p', ?_, ?_, ?_⟩
    · intro j hj x hx i hi
      rcases Finset.mem_insert.mp hj with rfl | hj'
      · simp only [W', ite_true] at hx
        by_cases h : i = j
        · simp only [p', ite_eq_left h, hq x hx]
        · simp only [p', ite_eq_right h, LinearMap.comp_apply, LinearMap.sub_apply,
            LinearMap.id_apply, hq x hx, sub_self, map_zero]
      · simp only [W', ite_eq_right (hne j hj')] at hx
        have hx' := hq' x (hu j hj' hx)
        rcases Finset.mem_insert.mp hi with rfl | hi
        · simp only [p', ite_true, hx', ite_eq_right (hne j hj').symm]
        · simp only [p', ite_eq_right (hne i hi), LinearMap.comp_apply, LinearMap.sub_apply,
            LinearMap.id_apply, hx', sub_zero, hs j hj' x hx i hi]
    · intro i hi
      rcases Finset.mem_insert.mp hi with rfl | hi
      · simp only [W', ite_true]
        exact le_sup_right
      · simp only [W', ite_eq_right (hne i hi)]
        exact le_trans (hu i hi) le_sup_left
    · intro i hi
      rcases Finset.mem_insert.mp hi with rfl | hi
      · simpa only [W', ite_true] using ht
      · simpa only [W', ite_eq_right (hne i hi)] using hw i hi

end Moment

end TopologyByExample.ConnectedCuts.Boolean
