/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Concatenate
import Mathlib.Tactic.Positivity

/-!
# Joining infinitely many routes

The successive breakpoints tend to one. The last point of the resulting route
is separate from every finite piece.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Route

variable {Y : Type*}

/-- Consecutive routes meet at endpoints, all other pairs are disjoint, and the
last point has not yet been visited. -/
structure Chain (p : ℕ → Route Y) (z : Y) : Prop where
  /-- Adjacent intersections. -/
  joins : ∀ n, (p n).Joins (p (n + 1))
  /-- No other intersections. -/
  far : ∀ n m, n + 1 < m → Disjoint (p n).track (p m).track
  /-- The limit is a new point. -/
  avoid : ∀ n, z ∉ (p n).track

/-- The `n`th breakpoint. -/
def step (n : ℕ) : ℝ := 1 - 1 / (n + 1 : ℝ)

@[simp] theorem step_zero : step 0 = 0 := by simp [step]

theorem step_lt_one (n : ℕ) : step n < 1 :=
  sub_lt_self _ (by positivity)

theorem step_lt (n : ℕ) : step n < step (n + 1) := by
  unfold step
  exact sub_lt_sub_left (one_div_lt_one_div_of_lt (by positivity)
    (by simp only [Nat.cast_add, Nat.cast_one]; linarith)) _

theorem step_mono : StrictMono step := strictMono_nat_of_lt_succ step_lt

theorem step_nonneg (n : ℕ) : 0 ≤ step n := step_zero.symm.trans_le (step_mono.monotone n.zero_le)

theorem step_cofinal {t : ℝ} (ht : t < 1) : ∃ n, t < step n := by
  obtain ⟨n, h⟩ := exists_nat_one_div_lt (sub_pos.mpr ht)
  exact ⟨n, lt_sub_comm.mpr h⟩

theorem step_cover {t : ℝ} (ht : t ∈ Ico (0 : ℝ) 1) :
    ∃ n, t ∈ Ico (step n) (step (n + 1)) := by
  have h := step_cofinal ht.2
  have hs := Nat.find_spec h
  have hm := fun m ↦ Nat.find_min (m := m) h
  cases e : Nat.find h with
  | zero => rw [e, step_zero] at hs; exact (hs.not_ge ht.1).elim
  | succ n =>
    rw [e] at hs
    exact ⟨n, not_lt.mp (hm n (e.symm ▸ n.lt_succ_self)), hs⟩

theorem step_unique {t : ℝ} {n m : ℕ}
    (hn : t ∈ Ico (step n) (step (n + 1))) (hm : t ∈ Ico (step m) (step (m + 1))) :
    n = m := by
  exact le_antisymm (Nat.le_of_lt_succ (step_mono.lt_iff_lt.mp (hn.1.trans_lt hm.2)))
    (Nat.le_of_lt_succ (step_mono.lt_iff_lt.mp (hm.1.trans_lt hn.2)))

/-- Unit-interval parametrization, giving the value at each breakpoint to the next piece. -/
def chainRun (p : ℕ → Route Y) (z : Y) (t : ℝ) : Y :=
  if ht : t ∈ Ico (0 : ℝ) 1 then
    let n := (step_cover ht).choose
    (p n).run ((stretch (step_lt n)).symm t)
  else z

variable {p : ℕ → Route Y} {z : Y} {n : ℕ}

theorem chainRun_eq (p : ℕ → Route Y) (z : Y) {t : ℝ}
    (ht : t ∈ Ico (step n) (step (n + 1))) :
    chainRun p z t = (p n).run ((stretch (step_lt n)).symm t) := by
  have hh := show t ∈ Ico (0 : ℝ) 1 from
    ⟨(step_nonneg n).trans ht.1, ht.2.trans (step_lt_one _)⟩
  unfold chainRun
  rw [dite_eq_left hh, step_unique (step_cover hh).choose_spec ht]

@[simp] theorem chainRun_end (p : ℕ → Route Y) (z : Y) : chainRun p z 1 = z := by
  simp [chainRun]

theorem chainRun_step (p : ℕ → Route Y) (z : Y) (n : ℕ) :
    chainRun p z (step n) = (p n).first := by
  rw [chainRun_eq p z (left_mem_Ico.mpr (step_lt n))]
  have h := (stretch (step_lt n)).symm_apply_apply 0
  rw [stretch_start] at h
  rw [h]
  rfl

theorem Chain.segment (H : Chain p z) (n : ℕ) :
    Segment (chainRun p z) (step_lt n) (p n) := by
  intro t ht
  rcases ht.2.eq_or_lt with he | he
  · subst t
    rw [stretch_end, chainRun_step, ← (H.joins n).eq]
    rfl
  have h : stretch (step_lt n) t ∈ Ico (step n) (step (n + 1)) :=
    ⟨(stretch_start _).symm.trans_le ((stretch (step_lt n)).monotone ht.1),
      ((stretch (step_lt n)).strictMono he).trans_eq (stretch_end _)⟩
  rw [chainRun_eq p z h, OrderIso.symm_apply_apply]

theorem Chain.segment_parameters (H : Chain p z) {m : ℕ} {s t : ℝ}
    (hs : s ∈ Icc (step n) (step (n + 1))) (ht : t ∈ Icc (step m) (step (m + 1)))
    (he : chainRun p z s = chainRun p z t) : s = t := by
  wlog hn : n ≤ m generalizing n m s t
  · exact (this ht hs he.symm (le_of_not_ge hn)).symm
  rcases hn.eq_or_lt with rfl | hn
  · exact (H.segment n).inj hs ht he
  rcases (Nat.succ_le_of_lt hn).eq_or_lt with rfl | h
  · exact (H.joins n).segment_inj (H.segment n) (H.segment _) hs ht he
  exact (disjoint_left.mp (H.far n m h) ((H.segment n).mem hs)
    (he.symm ▸ (H.segment m).mem ht)).elim

/-- Infinite concatenation with one limit point. -/
def series (H : Chain p z) : Route Y where
  run := chainRun p z
  inj := by
    intro s hs t ht he
    rcases hs.2.eq_or_lt with rfl | h
    · rcases ht.2.eq_or_lt with rfl | k
      · rfl
      obtain ⟨m, hm⟩ := step_cover ⟨ht.1, k⟩
      rw [chainRun_end] at he
      exact (H.avoid m (he.symm ▸ (H.segment m).mem (Ico_subset_Icc_self hm))).elim
    obtain ⟨n, hn⟩ := step_cover ⟨hs.1, h⟩
    rcases ht.2.eq_or_lt with rfl | k
    · rw [chainRun_end] at he
      exact (H.avoid n (he ▸ (H.segment n).mem (Ico_subset_Icc_self hn))).elim
    obtain ⟨m, hm⟩ := step_cover ⟨ht.1, k⟩
    exact H.segment_parameters (Ico_subset_Icc_self hn) (Ico_subset_Icc_self hm) he

end Route

end TopologyByExample.HalfLineBridges
