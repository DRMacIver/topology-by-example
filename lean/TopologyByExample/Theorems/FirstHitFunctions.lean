/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Sequences detecting first hits in a binary image

For each threshold the functions marking the first later hit of a
coordinate converge pointwise to zero. Different thresholds and
coordinates receive different nonzero values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter

namespace TopologyByExample.FirstHit

variable {X : Type*} [TopologicalSpace X] (c : C(X, ℕ → Bool))

/-- The binary support of a point. -/
def support (x : X) := {i | c x i = true}

/-- The first hit after `n` occurs at `m`, when `n < m`. -/
def event (n m : ℕ) : Set X :=
  {x | c x m = true} ∩ ⋂ k ∈ Finset.Ioo n m, {x | c x k = true}ᶜ

theorem mem_event {n m : ℕ} {x : X} :
    x ∈ event c n m ↔ m ∈ support c x ∧ ∀ k ∈ support c x, ¬ (n < k ∧ k < m) := by
  simp only [event, support, mem_inter_iff, mem_ofPred_eq, mem_iInter, mem_compl_iff,
    Finset.mem_Ioo]
  grind

theorem clopen (n m : ℕ) : IsClopen (event c n m) := by
  have h (i) : IsClopen {x | c x i = true} :=
    (isClopen_discrete ({true} : Set Bool)).preimage ((continuous_apply i).comp c.continuous)
  exact (h m).inter (isClopen_biInter_finset fun i _ ↦ (h i).compl)

/-- Labels distinguish the tests even when their underlying supports coincide. -/
def label (n m : ℕ) : ℝ := (Nat.pair n m : ℝ) + 1

open scoped Classical in
/-- All tests are zero away from their first-hit events. -/
def test (n m : ℕ) : PointwiseFunctionSpace X ℝ :=
  ⟨⟨(event c n m).indicator (fun _ ↦ label n m),
    (clopen c n m).continuous_indicator continuous_const⟩⟩

/-- The common limit of every row. -/
def blank (X : Type*) [TopologicalSpace X] : PointwiseFunctionSpace X ℝ :=
  ⟨ContinuousMap.const X 0⟩

theorem hit {n m : ℕ} {x : X} (hx : x ∈ event c n m) :
    (test c n m).toFun x = label n m := by
  classical
  exact indicator_of_mem hx (fun _ ↦ label n m)

theorem miss {n m : ℕ} {x : X} (hx : x ∉ event c n m) :
    (test c n m).toFun x = 0 := by
  classical
  exact indicator_of_notMem hx (fun _ ↦ label n m)

theorem label_ge (n m : ℕ) : 1 ≤ label n m :=
  le_add_of_nonneg_left (Nat.cast_nonneg _)

theorem distinguish (hs : ∀ m, ∃ x, support c x = {m}) {n m n' m' : ℕ}
    (e : test c n m = test c n' m') : n = n' ∧ m = m' := by
  obtain ⟨x, hx⟩ := hs m
  have he : x ∈ event c n m := by
    rw [mem_event, hx]
    simp
  have hv := hit c he
  rw [e] at hv
  by_cases h : x ∈ event c n' m'
  · rw [hit c h, label, label, add_left_inj] at hv
    exact Nat.pair_eq_pair.mp (Nat.cast_injective (R := ℝ) hv.symm)
  · rw [miss c h] at hv
    exact False.elim ((zero_lt_one.trans_le (label_ge n m)).ne hv)
/-- The countable set of tests with threshold n. -/
def row (n : ℕ) := test c n '' Ioi n

theorem tendsto (n : ℕ) : Tendsto (test c n) atTop (𝓝 (blank X)) := by
  refine PointwiseFunctionSpace.isEmbedding_toFun.tendsto_nhds_iff.mpr
    (tendsto_pi_nhds.mpr fun x ↦ ?_)
  suffices h : ∀ᶠ m in atTop, (test c n m).toFun x = 0 from
    tendsto_const_nhds.congr' (EventuallyEq.symm h)
  by_cases h : ∃ k, n < k ∧ k ∈ support c x
  · obtain ⟨k, hk, hx⟩ := h
    filter_upwards [eventually_gt_atTop k] with m hm
    exact miss c fun he ↦ ((mem_event c).mp he).2 k hx ⟨hk, hm⟩
  · filter_upwards [eventually_gt_atTop n] with m hm
    exact miss c fun he ↦ h ⟨m, hm, ((mem_event c).mp he).1⟩

theorem converges (n : ℕ) : Alpha.Converges (blank X) (row c n) := by
  intro U hU
  obtain ⟨b, hb⟩ := eventually_atTop.1 ((tendsto c n).eventually hU)
  refine ((finite_Iio b).image (test c n)).subset ?_
  rintro _ ⟨⟨m, -, rfl⟩, h⟩
  exact ⟨m, lt_of_not_ge fun hm ↦ h (hb m hm), rfl⟩

theorem injective (hs : ∀ m, ∃ x, support c x = {m}) (n : ℕ) : Injective (test c n) :=
  fun _ _ e ↦ (distinguish c hs e).2

theorem infinite (hs : ∀ m, ∃ x, support c x = {m}) (n : ℕ) : (row c n).Infinite :=
  (Set.Ioi_infinite n).image (injective c hs n).injOn

theorem disjoint (hs : ∀ m, ∃ x, support c x = {m}) : Pairwise (Disjoint on row c) := by
  intro i j hij
  refine Set.disjoint_left.mpr ?_
  rintro _ ⟨m, -, rfl⟩ ⟨k, -, e⟩
  exact hij (distinguish c hs e.symm).1

end TopologyByExample.FirstHit
