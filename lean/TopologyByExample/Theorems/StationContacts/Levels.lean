/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StationContacts.Patches
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Assigning separate stations to finitely many crossings

Move each member of a finite family to a distinct nearby station. The
two endpoints of a crossing undergo the same translation, so their
equal-station equation and its linear part do not change.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.StationContacts

variable {ι : Type*}

private theorem assign (s r : ι → ℝ) (hr : ∀ i, 0 < r i) {S : Set ι} (h : S.Finite) :
    ∃ t : ι → ℝ, InjOn t S ∧ ∀ i ∈ S, t i ∈ Ioo (s i - r i) (s i) := by
  classical
  induction S, h using Set.Finite.induction_on with
  | empty => exact ⟨s, injOn_empty _, fun _ hx ↦ hx.elim⟩
  | @insert i S hi hs ih =>
    obtain ⟨t, ht, ht'⟩ := ih
    obtain ⟨a, ha, hb⟩ := not_subset.mp
      (show ¬ Ioo (s i - r i) (s i) ⊆ t '' S from fun hsub ↦
        Ioo_infinite (sub_lt_self _ (hr i)) ((hs.image t).subset hsub))
    let u := Function.update t i a
    have hu : u i = a := Function.update_self ..
    have hu' (j) (hj : j ∈ S) : u j = t j :=
      Function.update_of_ne (show j ≠ i from fun e ↦ hi (e ▸ hj)) _ _
    refine ⟨u, fun x hx y hy e ↦ ?_, fun j hj ↦ ?_⟩
    · rcases mem_insert_iff.mp hx with rfl | hx₁ <;>
        rcases mem_insert_iff.mp hy with rfl | hy₁
      · rfl
      · exact (hb ⟨_, hy₁, (hu' _ hy₁).symm.trans (e.symm.trans hu)⟩).elim
      · exact (hb ⟨_, hx₁, (hu' _ hx₁).symm.trans (e.trans hu)⟩).elim
      · exact ht hx₁ hy₁ ((hu' _ hx₁).symm.trans (e.trans (hu' _ hy₁)))
    rcases mem_insert_iff.mp hj with rfl | hj
    · rwa [hu]
    rw [hu' _ hj]
    exact ht' _ hj
/-- Small horizontal changes placing the first coordinates at distinct levels. -/
theorem levels [Finite ι] (s r : ι → ℝ) (hr : ∀ i, 0 < r i) :
    ∃ t : ι → ℝ, Injective t ∧ ∀ i, ‖(s i - t i, (0 : ℝ), (0 : ℝ))‖ < r i := by
  obtain ⟨t, ht, hm⟩ := assign s r hr finite_univ
  refine ⟨t, injOn_univ.mp ht, fun i ↦ ?_⟩
  obtain ⟨h₁, h₂⟩ := hm i (mem_univ _)
  rw [Prod.norm_def, Prod.norm_def, norm_zero, max_self, max_eq_left (norm_nonneg _),
    Real.norm_eq_abs, abs_of_pos (sub_pos.mpr h₂)]
  linarith

assert_standard_axioms levels

end TopologyByExample.FixedPointIndex.StationContacts
