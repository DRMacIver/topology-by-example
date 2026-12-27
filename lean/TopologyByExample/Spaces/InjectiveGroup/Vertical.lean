/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Project
import Mathlib.Tactic.Linarith

/-!
# Rounding by the next seed

Conditional means can be rounded with an exact conditional match of the
averages. The same seed for two inputs gives a nonexpansive map in mean
absolute distance, on each horizontal fiber separately.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section

/-- A single-level rounding. -/
def binary (n : ℕ) (h : Stream → ℝ) (v : Stream) : ℝ := cut (draw (v n)) (proj n h v)

theorem binary_prefix (n : ℕ) (h : Stream → ℝ) : Prefix (n + 1) (binary n h) := by
  intro v w h'
  unfold binary
  rw [h' n (Nat.lt_succ_self n), (proj_prefix n h).mono (Nat.le_succ n) v w h']

theorem binary_mem (n : ℕ) (h : Stream → ℝ) (v : Stream) :
    binary n h v ∈ Icc 0 1 := cut_mem _ _

theorem binary_zero_or_one (n : ℕ) (h : Stream → ℝ) (v : Stream) :
    binary n h v = 0 ∨ binary n h v = 1 := by
  unfold binary cut
  split <;> simp

theorem avg_head (g : Seed → ℝ) : avg (fun v ↦ g (v 0)) = seedMean g := by
  have h : Prefix (0 + 1) (fun v ↦ g (v 0)) :=
    fun _ _ h ↦ congrArg g (h 0 (Nat.zero_lt_succ 0))
  rw [avg_push h]
  exact seedMean.congr fun s ↦ avg.const (g s)

theorem binary_join (n : ℕ) (h : Stream → ℝ) (v w : Stream) :
    binary n h (join n v w) = cut (draw (w 0)) (proj n h v) := by
  unfold binary
  rw [join_same, proj_prefix n h _ v fun i hi ↦ join_lt hi v w]

variable {h g : Stream → ℝ}

theorem proj_binary (hh : ∀ v, h v ∈ Icc 0 1) (n : ℕ) :
    proj n (binary n h) = proj n h := by
  funext v
  simp only [proj, binary_join]
  exact (avg_head (fun s ↦ cut (draw s) (proj n h v))).trans (seed_cut (proj_bounds hh n v))

theorem avg_binary_dist (hh : ∀ v, h v ∈ Icc 0 1) (hg : ∀ v, g v ∈ Icc 0 1) (n : ℕ) :
    avg (fun v ↦ |binary n h v - binary n g v|) =
      avg (fun v ↦ |proj n h v - proj n g v|) := by
  rw [← avg_proj ((binary_prefix n h).map₂ (binary_prefix n g) fun a b ↦ |a - b|) n]
  apply avg.congr
  intro v
  unfold proj
  simp only [binary_join]
  exact (avg_head (fun s ↦ |cut (draw s) (proj n h v) - cut (draw s) (proj n g v)|)).trans
    (seed_abs (proj_bounds hh n v) (proj_bounds hg n v))

theorem abs_le_one {a b : ℝ} (ha : a ∈ Icc 0 1) (hb : b ∈ Icc 0 1) : |a - b| ≤ 1 := by
  rw [abs_le]
  constructor <;> linarith [ha.1, ha.2, hb.1, hb.2]

theorem proj_abs_le (hh : ∀ v, h v ∈ Icc 0 1) (hg : ∀ v, g v ∈ Icc 0 1)
    (n : ℕ) (v : Stream) :
    |proj n h v - proj n g v| ≤ proj n (fun w ↦ |h w - g w|) v := by
  rw [abs_sub_le_iff]
  constructor
  · rw [← proj_sub]
    exact avg.mono (a := -1) (b := 1) (fun w ↦ (abs_le.mp (abs_le_one (hh _) (hg _))).1)
      (fun _ ↦ abs_le_one (hh _) (hg _)) fun _ ↦ le_abs_self _
  · rw [← proj_sub]
    refine avg.mono (a := -1) (b := 1) (fun _ ↦ (abs_le.mp (abs_le_one (hg _) (hh _))).1)
      (fun _ ↦ abs_le_one (hh _) (hg _)) fun _ ↦ ?_
    dsimp only
    rw [abs_sub_comm]
    exact le_abs_self _

theorem binary_lip {m : ℕ} (hh : ∀ v, h v ∈ Icc 0 1) (hg : ∀ v, g v ∈ Icc 0 1)
    (hp : Prefix m h) (hq : Prefix m g) (n : ℕ) :
    avg (fun v ↦ |binary n h v - binary n g v|) ≤ avg (fun v ↦ |h v - g v|) := by
  rw [avg_binary_dist hh hg, ← avg_proj (hp.map₂ hq fun a b ↦ |a - b|) n]
  exact avg.mono (a := 0) (b := 1) (fun _ ↦ abs_nonneg _)
    (fun _ ↦ (proj_bounds (fun v ↦ show |h v - g v| ∈ Icc 0 1 from
      ⟨abs_nonneg _, abs_le_one (hh _) (hg _)⟩) _ _).2) (proj_abs_le hh hg n)

end
end TopologyByExample.InjectiveGroup
