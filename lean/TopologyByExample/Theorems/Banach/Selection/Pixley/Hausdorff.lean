/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Pixley.HausdorffLevels
public import TopologyByExample.Theorems.Banach.Selection.Pixley.WeightedLabels
public import TopologyByExample.Theorems.Banach.Selection.Pixley.Cubes
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith

/-!
# A Hausdorff-continuous field of retracts with no selection

Place the weights at level n in ℓ¹ coordinates with indices at least
n. Any continuous selection would have small mass on those coordinates
on all sufficiently late levels by continuity at infinity. This would
give forbidden low-multiplicity open shrinkings on those levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology OnePoint
open scoped lp unitInterval

namespace TopologyByExample.Banach.Pixley

variable {K : ℕ → Type*} [∀ n, TopologicalSpace (K n)]

/-- A block of m consecutive indices beginning at n. -/
def block (n m : ℕ) : Fin m ↪ ℕ :=
  ⟨fun i ↦ n + i.val, fun _ _ he ↦ Fin.ext (Nat.add_left_cancel he)⟩

/-- A sequence of late blocks captures arbitrarily little ℓ¹ mass
uniformly on each level. The lengths are unconstrained. -/
theorem eventually_small_blocks {f : OnePoint (Σ n, K n) → ℓ¹(ℕ, ℝ)} (hf : Continuous f)
    {ε : ℝ} (hp : 0 < ε) :
    ∀ᶠ n in atTop, ∀ x m, ∑ i, ‖f (sumLevel K n x) (block n m i)‖ < ε := by
  have ht : Tendsto (fun t : Finset ℕ ↦ ∑ i ∈ t, ‖f ∞ i‖) atTop (𝓝 ‖f ∞‖) :=
    hasSum_norm_one _
  obtain ⟨t, ht⟩ := (ht.eventually_const_lt (sub_lt_self _ hp)).exists
  have ho : IsOpen {x | ‖f x‖ - ∑ i ∈ t, ‖f x i‖ < ε} := isOpen_lt
    (hf.norm.sub (continuous_finsetSum _ fun i _ ↦ ((continuous_entry i).comp hf).norm))
    continuous_const
  have hin : ∞ ∈ {x | ‖f x‖ - ∑ i ∈ t, ‖f x i‖ < ε} := sub_lt_comm.mp ht
  obtain ⟨N, hn⟩ := t.finite_toSet.bddAbove
  filter_upwards [eventually_levels_of_mem_nhds_infty (ho.mem_nhds hin),
    eventually_gt_atTop N] with n hsmall hgt x m
  let z := f (sumLevel K n x)
  let b := Finset.univ.map (block n m)
  have hd : Disjoint t b := by
    rw [Finset.disjoint_left]
    intro i hi hj
    obtain ⟨j, _, rfl⟩ := Finset.mem_map.mp hj
    exact hgt.not_ge (le_trans (Nat.le_add_right n j.val) (hn hi))
  have hb := sum_le_hasSum (t ∪ b) (fun _ _ ↦ norm_nonneg _) (hasSum_norm_one z)
  rw [Finset.sum_union hd, show b = _ from rfl, Finset.sum_map] at hb
  have he : ‖z‖ - ∑ i ∈ t, ‖z i‖ < ε := hsmall x
  exact (le_sub_iff_add_le'.mpr hb).trans_lt he

variable [∀ n, CompactSpace (K n)] [∀ n, T2Space (K n)]

/-- A Hausdorff-continuous field of closed controlled retracts on
the compactified sum of compact spaces with increasing dimension. -/
theorem exists_hausdorff_field (h : ∀ n, ¬ CoveringDimLe (K n) n) :
    ∃ F : OnePoint (Σ n, K n) → Set ℓ¹(ℕ, ℝ), HausdorffContinuous F ∧
      (∀ x, (F x).Nonempty ∧ IsClosed (F x) ∧ Nonempty (ControlledRetraction (F x))) ∧
      ¬ ∃ f, Continuous f ∧ ∀ x, f x ∈ F x := by
  classical
  have hex (n) : ∃ m, ∃ U : Fin m → Set (K n),
      (∀ i, IsOpen (U i)) ∧ (⋃ i, U i) = univ ∧
      ¬ ∃ V : Fin m → Set (K n),
        (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧ (⋃ i, V i) = univ ∧
          ∀ x, {i : Fin m | x ∈ V i}.ncard ≤ n + 1 := by
    by_contra! hn
    exact h n hn
  choose m U ho huv hno using hex
  choose w hw hs hi using (fun n ↦ exists_weights (ho n) (huv n))
  let a (n : ℕ) := 1 / ((n : ℝ) + 1)
  have ha (n) : a n ≤ 1 := div_le_one_of_le₀ (by simp) (by positivity)
  have ht : Tendsto a atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  let e (n) := block n (m n)
  refine ⟨weightedField e w a, hausdorffContinuous_weightedField e ha ht hw hi,
    weightedField_properties e ha hi, ?_⟩
  rintro ⟨f, hf, hm⟩
  obtain ⟨n, hn⟩ := (eventually_small_blocks hf zero_lt_one).exists
  exact hno n (shrinking_of_weighted_selection (e := e n) (hw n) (hs n)
    (hf.comp (isOpenEmbedding_sumLevel n).continuous)
    (fun x ↦ hm (sumLevel K n x)) (fun x ↦ hn x (m n)))

/-- The compact C-space of finite cubes gives a concrete domain. -/
theorem exists_hausdorff_field_cubes :
    ∃ F : Cubes → Set ℓ¹(ℕ, ℝ), HausdorffContinuous F ∧
      (∀ x, (F x).Nonempty ∧ IsClosed (F x) ∧ Nonempty (ControlledRetraction (F x))) ∧
      ¬ ∃ f, Continuous f ∧ ∀ x, f x ∈ F x :=
  exists_hausdorff_field (K := Cube) PolishSpaces.not_coveringDimLe_fin_unitInterval

end TopologyByExample.Banach.Pixley
