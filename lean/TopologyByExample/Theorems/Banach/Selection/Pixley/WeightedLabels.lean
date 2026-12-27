/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Pixley.Weighted
public import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.PartitionOfUnity
import Mathlib.Tactic.Linarith

/-!
# Weighted shells and low multiplicity covers

A bump covering supplies continuous weights with at least one
unit entry at each point. Smallness of the selection on just the
labelled coordinates still recovers a shrinking of low multiplicity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped lp unitInterval

namespace TopologyByExample.Banach.Pixley

variable {ι J K : Type*} [TopologicalSpace K] {U : J → Set K}

/-- Continuous weights subordinate to a cover, including a unit
weight at every point. -/
theorem exists_weights [NormalSpace K] [ParacompactSpace K] (ho : ∀ i, IsOpen (U i))
    (hc : ⋃ i, U i = univ) :
    ∃ w : K → J → I, (∀ i, Continuous fun x ↦ w x i) ∧
      (∀ x i, 0 < (w x i : ℝ) → x ∈ U i) ∧ ∀ x, ∃ i, w x i = 1 := by
  obtain ⟨f, hf⟩ := BumpCovering.exists_isSubordinate isClosed_univ U ho hc.ge
  refine ⟨fun x i ↦ ⟨f i x, f.nonneg i x, f.le_one i x⟩, fun i ↦
    (f i).continuous.subtype_mk _, fun x i hi ↦ hf i (subset_tsupport _ hi.ne'), fun x ↦ ?_⟩
  obtain ⟨i, hi⟩ := f.eventuallyEq_one' x (mem_univ _)
  exact ⟨i, Subtype.ext hi.eq_of_nhds⟩

variable [Fintype J] {e : J ↪ ι} {w : J → I} {a : ℝ} {z : ℓ¹(ι, ℝ)}

/-- There must be a large entry of positive weight. -/
theorem exists_large_weighted_entry (hp : 0 < a) (hz : z ∈ weightedShell e w a)
    (hn : ∑ i, ‖z (e i)‖ < 1) : ∃ i, 0 < (w i : ℝ) ∧ a < z (e i) := by
  by_contra! h
  have hle : weighted e w z ≤ a * ∑ i, ‖z (e i)‖ := by
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun i _ ↦ ?_
    rcases (w i).property.1.eq_or_lt with he | hi
    · rw [← he, zero_mul]
      positivity
    apply le_trans (mul_le_of_le_one_left (sq_nonneg _) (w i).property.2)
    rw [Real.norm_eq_abs, abs_of_nonneg (hz.1 (e i)).1, sq]
    exact mul_le_mul_of_nonneg_right (h i hi) (hz.1 (e i)).1
  exact (show a ≤ weighted e w z from hz.2).not_gt (hle.trans_lt
    ((mul_lt_mul_of_pos_left hn hp).trans_eq (mul_one a)))

/-- Bound the size of any set of labels carrying large entries. -/
theorem ncard_large_block {s : Set J} (n : ℕ) (hn : ∑ i, ‖z (e i)‖ < 1)
    (hs : ∀ i ∈ s, 1 / ((n : ℝ) + 1) < z (e i)) : s.ncard ≤ n + 1 := by
  classical
  let t := s.toFinite.toFinset
  have h : t.card * (1 / ((n : ℝ) + 1)) ≤ ∑ i, ‖z (e i)‖ := by
    refine le_trans ?_ (Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ t)
      (fun i _ _ ↦ norm_nonneg _))
    rw [← nsmul_eq_mul, ← Finset.sum_const]
    exact Finset.sum_le_sum fun i hi ↦
      (hs i (s.toFinite.mem_toFinset.mp hi)).le.trans (Real.le_norm_self _)
  have hlt := h.trans_lt hn
  rw [← mul_div_assoc, mul_one, div_lt_one (by positivity)] at hlt
  rw [ncard_eq_toFinset_card s]
  exact_mod_cast hlt.le

/-- Threshold the labelled entries of positive weight to obtain
an open shrinking. -/
theorem shrinking_of_weighted_selection {n : ℕ} {f : K → ℓ¹(ι, ℝ)} {W : K → J → I}
    (hw : ∀ i, Continuous fun x ↦ W x i) (hu : ∀ x i, 0 < (W x i : ℝ) → x ∈ U i)
    (hf : Continuous f) (hm : ∀ x, f x ∈ weightedShell e (W x) (1 / ((n : ℝ) + 1)))
    (hn : ∀ x, ∑ i, ‖f x (e i)‖ < 1) :
    ∃ V : J → Set K, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧ (⋃ i, V i) = univ ∧
      ∀ x, {i : J | x ∈ V i}.ncard ≤ n + 1 := by
  let V (i : J) := {x | 0 < (W x i : ℝ)} ∩ {x | 1 / ((n : ℝ) + 1) < f x (e i)}
  refine ⟨V, fun i ↦ (isOpen_lt continuous_const (hw i).subtypeVal).inter
    (isOpen_lt continuous_const ((continuous_entry (e i)).comp hf)), fun i x hx ↦
      hu x i hx.1, iUnion_eq_univ_iff.mpr fun x ↦ ?_, fun x ↦
      ncard_large_block _ (hn x) (fun _ hi ↦ hi.2)⟩
  exact exists_large_weighted_entry (by positivity) (hm x) (hn x)

end TopologyByExample.Banach.Pixley
