/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.DimensionGap.Code

import Mathlib.Topology.Algebra.Order.Archimedean
import Mathlib.NumberTheory.Real.Irrational

/-!
# Coding pieces of the cube

On each coordinate, record the comparisons with a dense sequence of cuts that
the coordinate avoids. Among `k + 1` disjoint translates of the rationals, at
least one is missed by all `k` coordinates of any given point.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.DimensionGap

private theorem hasCode_avoiding {k : ℕ} (S : Set (Fin k → unitInterval))
    (D : Set ℝ) (hd : Dense D)
    (ha : ∀ x : S, ∀ i, (x.val i : ℝ) ∉ D) : HasCode S := by
  classical
  have : Nonempty D := hd.nonempty.to_subtype
  let c : ℕ → ℝ := Subtype.val ∘ denseSeq D
  have hc : Dense (range c) :=
    hd.denseRange_subtypeVal.comp (denseRange_denseSeq D) continuous_subtypeVal
  let f (x : S) (n : ℕ) (i : Fin k) := decide ((x.val i : ℝ) < c n)
  have hf : Continuous f := by
    refine continuous_pi fun n ↦ continuous_pi fun i ↦ continuous_iff_continuousAt.mpr fun x ↦ ?_
    have hi : Continuous (fun y : S ↦ (y.val i : ℝ)) :=
      continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal)
    have hne : (x.val i : ℝ) ≠ c n :=
      fun h ↦ ha x i (h.symm ▸ (denseSeq D n).property)
    rcases hne.lt_or_gt with h | h
    · apply (continuousAt_const (y := true)).congr
      filter_upwards [(isOpen_lt hi continuous_const).mem_nhds h] with y hy
      exact (decide_eq_true hy).symm
    · apply (continuousAt_const (y := false)).congr
      filter_upwards [(isOpen_lt continuous_const hi).mem_nhds h] with y hy
      exact (decide_eq_false (not_lt.mpr (le_of_lt hy))).symm
  refine ⟨Fin k → Bool, inferInstance, inferInstance, f, IsInducing.isEmbedding ?_⟩
  refine isInducing_iff_nhds.mpr fun x ↦ le_antisymm
    (tendsto_iff_comap.mp (hf.tendsto x)) ?_
  let L := comap f (𝓝 (f x))
  have ht : Tendsto f L (𝓝 (f x)) := tendsto_comap
  change Tendsto id L (𝓝 x)
  refine IsInducing.subtypeVal.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun i ↦
    IsInducing.subtypeVal.tendsto_nhds_iff.mpr ?_)
  have he (n : ℕ) : ∀ᶠ y in L, f y n i = f x n i := by
    have h := tendsto_pi_nhds.mp (tendsto_pi_nhds.mp ht n) i
    rwa [nhds_discrete, tendsto_pure] at h
  refine tendsto_order.mpr ⟨fun a h ↦ ?_, fun a h ↦ ?_⟩
  · obtain ⟨_, ⟨n, rfl⟩, hl, hu⟩ := hc.exists_between h
    filter_upwards [he n] with y hy
    exact hl.trans_le (le_of_not_gt (of_decide_eq_false
      (hy.trans (decide_eq_false (not_lt.mpr hu.le)))))
  · obtain ⟨_, ⟨n, rfl⟩, hl, hu⟩ := hc.exists_between h
    filter_upwards [he n] with y hy
    exact lt_trans (of_decide_eq_true (hy.trans (decide_eq_true hl))) hu

/-- Each finite cube has a cover by one more coded piece than its dimension. -/
theorem cube_pieces (k : ℕ) : CodedCover (Fin k → unitInterval) (k + 1) := by
  let D (j : Fin (k + 1)) := range (fun q : ℚ ↦ (q : ℝ) + j.val * √2)
  have hd (j : Fin (k + 1)) : Dense (D j) := by
    have h : Function.Surjective (fun y : ℝ ↦ y + j.val * √2) :=
      fun y ↦ ⟨y - j.val * √2, sub_add_cancel ..⟩
    exact h.denseRange.comp Rat.denseRange_cast (continuous_id.add continuous_const)
  have hu {i j : Fin (k + 1)} {y : ℝ} (hi : y ∈ D i) (hj : y ∈ D j) : i = j := by
    obtain ⟨p, rfl⟩ := hi
    obtain ⟨q, h⟩ := hj
    by_contra hne
    have hn : (i.val : ℤ) - j.val ≠ 0 :=
      sub_ne_zero.mpr (by exact_mod_cast (show i.val ≠ j.val from mt Fin.ext hne))
    apply (irrational_sqrt_two.intCast_mul hn).ne_rat (q - p)
    rw [Int.cast_sub, Int.cast_natCast, Int.cast_natCast, sub_mul, Rat.cast_sub]
    exact sub_eq_sub_iff_add_eq_add.mpr (by rw [add_comm]; exact h.symm)
  let S (j : Fin (k + 1)) := {x : Fin k → unitInterval | ∀ i, (x i : ℝ) ∉ D j}
  refine ⟨S, fun x ↦ ?_, fun j ↦ hasCode_avoiding (S j) (D j) (hd j) (fun x ↦ x.property)⟩
  by_contra! h
  have hhit (j : Fin (k + 1)) : ∃ i, (x i : ℝ) ∈ D j := by
    by_contra! hmiss
    exact h j hmiss
  choose f hf using hhit
  apply Fintype.not_injective_of_card_lt f (by simp)
  intro i j hij
  exact hu (hf i) (by rw [hij]; exact hf j)

end TopologyByExample.OpenProblems.DimensionGap
