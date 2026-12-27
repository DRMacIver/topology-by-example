/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Weights
import Mathlib.Tactic.Linarith

/-!
# The mass outside a largest edge

Compute the smallest mass left over when we keep at most
two coordinates. It varies continuously and dominates every
coordinate outside a maximizing edge.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

namespace Weights

variable {P : Type*} [Fintype P] {s : Finset P} {x : Weights P}

theorem On.mass_on (hx : On s x) : ∑ i ∈ s, x i = 1 :=
  (Finset.sum_subset (Finset.subset_univ s) fun _ _ hi ↦ hx.zero hi).trans hx.mass

theorem On.mass_le (hx : On s x) (u : Finset P) : ∑ i ∈ u, x i ≤ 1 :=
  (Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ u)
    fun i _ _ ↦ hx.nonneg i).trans_eq hx.mass

theorem large_weight (hx : x ∈ Skel 3 s) : ∃ i, 1 / 6 < x i := by
  obtain ⟨u, _, hu, he⟩ := hx
  by_contra! h
  have hl : ∑ i ∈ u, x i ≤ ∑ _i ∈ u, (1 / 6 : ℝ) := Finset.sum_le_sum fun _ _ ↦ h _
  rw [he.mass_on, Finset.sum_const, nsmul_eq_mul] at hl
  have hc : (u.card : ℝ) ≤ 3 := by exact_mod_cast hu
  linarith

open Classical in
/-- All possible supports for the union of edges. -/
def pairs (P : Type*) [Fintype P] : Finset (Finset P) :=
  Finset.univ.filter fun u ↦ u.card ≤ 2

theorem mem_pairs {u : Finset P} : u ∈ pairs P ↔ u.card ≤ 2 := by
  classical
  simp [pairs]

theorem pairs_nonempty (P : Type*) [Fintype P] : (pairs P).Nonempty :=
  ⟨∅, mem_pairs.mpr (by simp)⟩

/-- The mass outside an edge of maximal mass. -/
def residual (x : Weights P) : ℝ :=
  1 - (pairs P).sup' (pairs_nonempty P) (fun u ↦ ∑ i ∈ u, x i)

@[fun_prop]
theorem continuous_residual : Continuous (residual (P := P)) :=
  continuous_const.sub (Continuous.finset_sup'_apply (f := fun u (x : Weights P) ↦
    ∑ i ∈ u, x i) (pairs_nonempty P) fun _ _ ↦ by fun_prop)

theorem residual_nonneg (hx : On s x) : 0 ≤ residual x :=
  sub_nonneg.mpr (Finset.sup'_le _ _ fun u _ ↦ hx.mass_le u)

theorem residual_zero (hx : x ∈ Skel 2 s) : residual x = 0 := by
  obtain ⟨u, _, hu, h⟩ := hx
  refine le_antisymm (sub_nonpos.mpr ?_) (residual_nonneg h)
  exact h.mass_on.ge.trans (Finset.le_sup' (fun v ↦ ∑ i ∈ v, x i) (mem_pairs.mpr hu))

theorem residual_bounds (hx : On s x) :
    ∃ u : Finset P, u.card ≤ 2 ∧ ∀ i ∉ u, x i ≤ residual x := by
  classical
  obtain ⟨u, hu, e⟩ := Finset.exists_mem_eq_sup' (pairs_nonempty P) (fun u ↦ ∑ i ∈ u, x i)
  refine ⟨u, mem_pairs.mp hu, ?_⟩
  intro i hi
  rw [residual, e, le_sub_iff_add_le, ← Finset.sum_insert hi]
  exact hx.mass_le _

end Weights

end TopologyByExample.CellLike
