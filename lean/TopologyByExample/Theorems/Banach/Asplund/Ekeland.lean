/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Cauchy
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Order.MonotoneConvergence
import Mathlib.Tactic.Linarith

/-!
# Ekeland's variational principle for continuous functions

At each step take a point whose increase in the function pays for the
distance travelled, achieving at least half the supremal such increase.
Boundedness of the function makes these distances summable, and in the
limit no further move is possible.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Banach

variable {X : Type*} [MetricSpace X]

omit [MetricSpace X] in
private theorem exists_half_step {f : X → ℝ} (hb : BddAbove (range f)) (x : X)
    (s : Set X) (hx : x ∈ s) :
    ∃ y ∈ s, ∀ z ∈ s, f z ≤ 2 * f y - f x := by
  have hB : BddAbove (f '' s) := hb.mono (image_subset_range _ _)
  have h (z) (hz : z ∈ s) : f z ≤ sSup (f '' s) := le_csSup hB (mem_image_of_mem _ hz)
  rcases (h x hx).eq_or_lt with he | hl
  · exact ⟨x, hx, fun z hz ↦ by linarith [h z hz]⟩
  obtain ⟨_, ⟨y, hy, rfl⟩, hy'⟩ := exists_lt_of_lt_csSup
    ((show s.Nonempty from ⟨x, hx⟩).image f)
    (show (f x + sSup (f '' s)) / 2 < sSup (f '' s) by linarith)
  exact ⟨y, hy, fun z hz ↦ by linarith [h z hz]⟩

/-- **Ekeland's variational principle**, maximization form for continuous functions.
Starting at any point, find a point with at least the same value where a penalty
proportional to distance makes the maximum strict. -/
theorem ekeland_max [CompleteSpace X] {f : X → ℝ} (hf : Continuous f)
    (hb : BddAbove (range f)) (x₀ : X) {ε : ℝ} (hε : 0 < ε) :
    ∃ a : X, f x₀ + ε * dist x₀ a ≤ f a ∧ ∀ y, y ≠ a → f y < f a + ε * dist a y := by
  let S (x : X) := {y : X | f x + ε * dist x y ≤ f y}
  have hS (x : X) : x ∈ S x := by simp [S]
  have htrans {x y z : X} (h : y ∈ S x) (h' : z ∈ S y) : z ∈ S x := by
    simp only [S, mem_ofPred_eq] at *
    linarith [mul_le_mul_of_nonneg_left (dist_triangle x y z) hε.le]
  choose step hs hu using fun x ↦ exists_half_step hb x (S x) (hS x)
  let u : ℕ → X := fun n ↦ step^[n] x₀
  have hsub (n m : ℕ) (hnm : n ≤ m) : u m ∈ S (u n) := by
    induction m, hnm using Nat.le_induction with
    | base => exact hS _
    | succ m _ ih =>
      rw [show u (m + 1) = step (u m) from Function.iterate_succ_apply' ..]
      exact htrans ih (hs _)
  have hm : Monotone (fun n ↦ f (u n)) :=
    fun n m h ↦ (le_add_of_nonneg_right (mul_nonneg hε.le dist_nonneg)).trans (hsub n m h)
  have hB : BddAbove (range fun n ↦ f (u n)) := hb.mono (range_comp_subset_range u f)
  let L := ⨆ n, f (u n)
  have ht : Tendsto (fun n ↦ f (u n)) atTop (𝓝 L) := tendsto_atTop_ciSup hm hB
  have hcu : CauchySeq u := by
    refine cauchySeq_of_le_tendsto_0' (fun n ↦ (L - f (u n)) / ε) (fun n m h ↦ ?_) ?_
    · rw [le_div_iff₀ hε, mul_comm, le_sub_iff_add_le']
      exact le_trans (hsub n m h) (le_ciSup hB m)
    · simpa only [sub_self, zero_div] using ((tendsto_const_nhds (x := L)).sub ht).div_const ε
  obtain ⟨a, ha⟩ := cauchySeq_tendsto_of_complete hcu
  have hmem (n : ℕ) : a ∈ S (u n) :=
    (show IsClosed (S (u n)) from isClosed_le (by fun_prop) hf).mem_of_tendsto ha
      ((eventually_ge_atTop n).mono (hsub n))
  refine ⟨a, hmem 0, fun y hy ↦ ?_⟩
  by_contra! h
  have hle (n : ℕ) : f y ≤ 2 * f (u (n + 1)) - f (u n) := by
    rw [show u (n + 1) = step (u n) from Function.iterate_succ_apply' ..]
    exact hu _ _ (htrans (hmem n) h)
  have hfa := hf.continuousAt.tendsto.comp ha
  have hfa' := hfa.comp (tendsto_add_atTop_nat 1)
  have hlo := ge_of_tendsto' ((hfa'.const_mul 2).sub hfa) hle
  linarith [mul_pos hε (dist_pos.mpr hy.symm)]

end TopologyByExample.Banach
