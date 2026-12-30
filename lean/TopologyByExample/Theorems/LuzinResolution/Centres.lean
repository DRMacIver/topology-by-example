/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Signals
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Choosing disjoint intervals near a nowhere dense compactum

A countable sequence accumulates on the prescribed compactum while
leaving gaps between successive distances to it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Components

open Metric

variable {K : Set ℝ}

/-- A sequence outside K, converging rapidly in distance to K and
accumulating on every point of K. -/
structure Centres (K : Set ℝ) where
  /-- The centres of the intervals. -/
  q : ℕ → ℝ
  /-- They lie in the available part of the axis. -/
  inside : ∀ n, q n ∈ Ioo (-1 : ℝ) 1
  /-- Each centre has positive distance from K. -/
  pos : ∀ n, 0 < infDist (q n) K
  /-- Consecutive distances differ by a factor of at least four. -/
  gap : ∀ n, 4 * infDist (q (n + 1)) K < infDist (q n) K
  /-- The distances tend to zero. -/
  small : Tendsto (fun n ↦ infDist (q n) K) atTop (𝓝 0)
  /-- Every point of K is approached. -/
  near : K ⊆ closure (range q)

/-- Choose one centre in each basic open set meeting K. -/
theorem centres (hk : IsClosed K) (hn : K.Nonempty) (hd : Dense Kᶜ)
    (hb : K ⊆ Ioo (-1 : ℝ) 1) : Nonempty (Centres K) := by
  let B := {U ∈ countableBasis ℝ | (K ∩ U).Nonempty}
  have hcount : Countable B :=
    ((countable_countableBasis ℝ).mono (show B ⊆ countableBasis ℝ from sep_subset _ _)).to_subtype
  have hB (x) (hx : x ∈ K) (U) (ho : IsOpen U) (hu : x ∈ U) :
      ∃ V : B, V.val ⊆ U := by
    obtain ⟨V, hv, hxv, hsub⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open hu ho
    exact ⟨⟨V, hv, x, hx, hxv⟩, hsub⟩
  obtain ⟨a, ha⟩ := hn
  have hne : Nonempty B := ⟨(hB a ha univ isOpen_univ (mem_univ _)).choose⟩
  obtain ⟨W, hw⟩ := exists_surjective_nat B
  let T := {x : ℝ | x ∈ Ioo (-1 : ℝ) 1 ∧ 0 < infDist x K}
  have choose_one (n : ℕ) (r : ℝ) (hr : 0 < r) :
      ∃ x : T, x.val ∈ (W n).val ∧ infDist x.val K < r := by
    obtain ⟨x, hx, hx'⟩ := (W n).property.2
    have ho : IsOpen ((W n).val ∩ Ioo (-1 : ℝ) 1 ∩ {y | infDist y K < r}) :=
      ((isOpen_of_mem_countableBasis (W n).property.1).inter isOpen_Ioo).inter
        (isOpen_lt (continuous_infDist_pt K) continuous_const)
    have he : infDist x K < r := (infDist_zero_of_mem hx).trans_lt hr
    obtain ⟨y, hy, ⟨hy', hy''⟩, hyr⟩ := hd.exists_mem_open ho ⟨x, ⟨hx', hb hx⟩, he⟩
    exact ⟨⟨y, hy'', (hk.notMem_iff_infDist_pos ⟨a, ha⟩).mp hy⟩, hy', hyr⟩
  choose f hf hf' using choose_one
  let b (n : ℕ) := 1 / ((n : ℝ) + 1)
  have hb' (n) : 0 < b n := by unfold b; positivity
  let r (n : ℕ) (x : T) := min (b (n + 1)) (infDist x.val K / 4)
  have hr (n) (x) : 0 < r n x := lt_min (hb' _) (by linarith [x.property.2])
  let q : ℕ → T := Nat.rec (f 0 (b 0) (hb' 0))
    (fun n x ↦ f (n + 1) (r n x) (hr n x))
  have hq (n) : (q n).val ∈ (W n).val ∧ infDist (q n).val K < b n := by
    cases n with
    | zero => exact ⟨hf 0 _ (hb' 0), hf' 0 _ (hb' 0)⟩
    | succ n => exact ⟨hf _ _ (hr n (q n)),
        (hf' _ _ (hr n (q n))).trans_le (min_le_left _ _)⟩
  refine ⟨⟨fun n ↦ (q n).val, fun n ↦ (q n).property.1, fun n ↦ (q n).property.2,
    fun n ↦ ?_, ?_, ?_⟩⟩
  · have he : infDist (q (n + 1)).val K < infDist (q n).val K / 4 :=
      (hf' _ _ (hr n (q n))).trans_le (min_le_right _ _)
    linarith
  · exact squeeze_zero (fun _ ↦ infDist_nonneg) (fun n ↦ (hq n).2.le)
      tendsto_one_div_add_atTop_nhds_zero_nat
  intro x hx
  refine mem_closure_iff.mpr fun U ho hu ↦ ?_
  obtain ⟨V, hv⟩ := hB x hx U ho hu
  obtain ⟨n, rfl⟩ := hw V
  exact ⟨(q n).val, hv (hq n).1, mem_range_self n⟩

end Components

end TopologyByExample.LuzinResolution
