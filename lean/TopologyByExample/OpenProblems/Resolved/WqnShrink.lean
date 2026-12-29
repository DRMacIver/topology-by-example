/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.Resolved.LaverSolutions
import all TopologyByExample.OpenProblems.Resolved.ScheepersWqn
import TopologyByExample.OpenProblems.Resolved.Avoiding
import TopologyByExample.OpenProblems.Resolved.BelowBounding

/-!
# Upper semicontinuous majorants in the Laver model

Code all the open sublevel sets needed for the sequence on one continuous real
image. Under the Laver principles that image has size below 𝔟. Two applications
of the bounding property choose a subsequence and clopen sets on which to lower
the majorants.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ScheepersWqn

noncomputable section


open Alpha RecentProgress3Part2 LaverSelections

private theorem subsequence {Y : Type} (hc : #Y < CardinalCharacteristics.boundingNumber)
    (W : ℕ → ℕ → Set Y) (hw : ∀ y n, ∀ᶠ m in atTop, y ∈ W n m) :
    ∃ k : ℕ → ℕ, StrictMono k ∧ ∀ y, ∀ᶠ n in atTop, y ∈ W n (k n) := by
  choose p hp using fun y n ↦ eventually_atTop.mp (hw y n)
  obtain ⟨d, hd⟩ := exists_common_bound hc p
  let k (n : ℕ) := n + (Finset.range (n + 1)).sup d
  have hk : StrictMono k := fun _ _ h ↦ add_lt_add_of_lt_of_le h
    (Finset.sup_mono (Finset.range_mono (Nat.succ_le_succ h.le)))
  refine ⟨k, hk, fun y ↦ ?_⟩
  filter_upwards [hd y] with n hn
  have hle := Finset.le_sup (f := d) (Finset.mem_range.mpr (Nat.lt_succ_self n))
  exact hp y n _ (hn.trans (hle.trans (Nat.le_add_left _ _)))

private theorem shrink {Y : Type} [TopologicalSpace Y] [PerfectlyNormalSpace Y]
    (hc : #Y < CardinalCharacteristics.boundingNumber) (hd : Diagonal Y)
    (U : ℕ → Set Y) (ho : ∀ n, IsOpen (U n)) (hu : ∀ y, ∀ᶠ n in atTop, y ∈ U n) :
    ∃ C : ℕ → Set Y, (∀ n, IsClopen (C n)) ∧ (∀ n, C n ⊆ U n) ∧
      ∀ y, ∀ᶠ n in atTop, y ∈ C n := by
  choose V hV he using fun n ↦ clopen_union (strong_of_diagonal hd) (ho n)
  have h (y : Y) (n : ℕ) : ∃ i, y ∈ U n → y ∈ V n i := by
    by_cases hy : y ∈ U n
    · obtain ⟨i, hi⟩ := mem_iUnion.mp ((he n) ▸ hy : y ∈ ⋃ i, V n i)
      exact ⟨i, fun _ ↦ hi⟩
    · exact ⟨0, fun h ↦ (hy h).elim⟩
  choose p hp using h
  obtain ⟨d, hd⟩ := exists_common_bound hc p
  refine ⟨fun n ↦ ⋃ i ∈ Iic (d n), V n i,
    fun n ↦ (finite_Iic _).isClopen_biUnion fun i _ ↦ hV n i, ?_, fun y ↦ ?_⟩
  · intro n
    rw [he]
    exact iUnion₂_subset fun i _ ↦ subset_iUnion _ i
  · filter_upwards [hu y, hd y] with n hn hle
    exact mem_iUnion₂.mpr ⟨p y n, hle, hp y n hn⟩

/-- In the Laver model every perfectly normal wQN space has property (USC)s. -/
public theorem op3859 (h : LaverPrinciples) : OhtaSakaiPerfectlyNormalWqnHasPropertyUscS := by
  classical
  intro X _ _ hx f ho hf
  have hd := diagonal_of_wqn hx
  let U (n m : ℕ) := {x : X | (f m x).val < height n}
  obtain ⟨Y, e, W, he, hs, hw, hp⟩ := code_rows (strong_of_diagonal hd) U
    (fun n m ↦ ho m (height n))
  have hy := diagonal_map he hs hd
  have hc := (avoids_of_hasDiagonal h (hasDiagonal_of_null (X := Y)
    (null_iff_wqn.mpr (wqn_of_diagonal hy)))).card_lt h
  have hW (y : Y) (n : ℕ) : ∀ᶠ m in atTop, y ∈ W n m := by
    obtain ⟨x, rfl⟩ := hs y
    filter_upwards [(hf x).eventually (gt_mem_nhds (height_pos n))] with m hm
    exact show x ∈ e ⁻¹' W n m by rwa [hp]
  obtain ⟨k, hk, ht⟩ := subsequence hc W hW
  obtain ⟨C, hC, hsub, hlim⟩ := shrink hc hy _ (fun n ↦ hw n (k n)) ht
  let b (n : ℕ) : Icc (0 : ℝ) 1 :=
    ⟨height n, (height_pos n).le, by
      rw [height, div_le_one (by positivity)]
      exact le_add_of_nonneg_left (Nat.cast_nonneg _)⟩
  let g (n : ℕ) : C(X, Icc (0 : ℝ) 1) :=
    ⟨fun x ↦ if x ∈ e ⁻¹' C n then b n else ⟨1, zero_le_one, le_rfl⟩,
      continuous_piecewise (s := e ⁻¹' C n) (by simp [((hC n).preimage he).frontier_eq])
        continuousOn_const continuousOn_const⟩
  have hg (n : ℕ) (x : X) : g n x =
      if x ∈ e ⁻¹' C n then b n else ⟨1, zero_le_one, le_rfl⟩ := rfl
  refine ⟨k, g, hk, fun n x ↦ ?_, fun x ↦ ?_⟩
  · by_cases hm : x ∈ e ⁻¹' C n
    · have hmem : x ∈ e ⁻¹' W n (k n) := hsub n hm
      rw [hp] at hmem
      rw [hg, ite_eq_left hm]
      exact (show (f (k n) x).val < height n from hmem).le
    · rw [hg, ite_eq_right hm]
      exact (f (k n) x).property.2
  · exact height_lim.congr' ((hlim (e x)).mono fun n hn ↦ by
      have hm : x ∈ e ⁻¹' C n := hn
      change (b n).val = (g n x).val
      rw [hg, ite_eq_left hm])

end

end TopologyByExample.OpenProblems.Resolved.ScheepersWqn
