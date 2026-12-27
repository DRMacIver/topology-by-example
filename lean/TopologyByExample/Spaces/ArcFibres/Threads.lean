/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArcFibres.Stages
public import TopologyByExample.Theorems.TinyBundle037

/-!
# Threads of the interval system and uniform control

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ArcFibres

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open SequentialInverseLimit

/-- The continuum which will carry the continuous partition. -/
abbrev Space : Type := Limit (X := fun _ ↦ I) bond

/-- Its interval coordinates. -/
abbrev coord (n : ℕ) : C(Space, I) := projection (X := fun _ ↦ I) bond n

theorem bond_coord (n) (x : Space) : bond n (coord (n + 1) x) = coord n x := x.property n

theorem rad_pos (n) : 0 < radius n := (stage n).pos

theorem rad_small (n) : radius n ≤ 1 / 4 := (stage n).small

theorem rad_step (n) : radius (n + 1) < radius n / 8 := (stage_spec n).1

theorem fold (n) : Fold (radius n) (radius (n + 1)) (bond n) := (stage_spec n).2.2.1

theorem onto (n) : Function.Surjective (coord n) := by
  apply surjective_projection (X := fun _ ↦ I)
  intro k a
  obtain ⟨b, -, hb⟩ := (fold k).lift a a (by rw [dist_self]; exact (half_pos (rad_pos k)).le)
  exact ⟨b, hb⟩

theorem prev_self (n : ℕ) : (stage n).prev n = .id I := by
  cases n with
  | zero => rfl
  | succ n => exact (stage_spec n).2.2.2.1

theorem prev_coord {k n : ℕ} (h : k ≤ n) (x : Space) :
    (stage n).prev k (coord n x) = coord k x := by
  induction n, h using Nat.le_induction with
  | base => rw [prev_self]; rfl
  | succ n hn ih =>
    rw [(stage_spec n).2.2.2.2 k hn, ContinuousMap.comp_apply, bond_coord, ih]

theorem earlier {k n : ℕ} (h : k ≤ n) {x y : Space}
    (hs : dist (coord n x) (coord n y) ≤ 16 * radius (n + 1)) :
    dist (coord k x) (coord k y) < 1 / (n + 1 : ℝ) := by
  simpa only [prev_coord h] using (stage_spec n).2.1 k h _ _ hs

theorem rad_zero : Tendsto radius atTop (𝓝 0) := by
  refine squeeze_zero (fun n ↦ (rad_pos n).le) ?_
    (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num))
  intro n
  induction n with
  | zero => rw [pow_zero]; linarith [rad_small 0]
  | succ n ih => rw [pow_succ]; linarith [rad_pos n, rad_step n]

theorem thread_dist (x : Space) {n m : ℕ} (h : n ≤ m) :
    dist (coord n x) (coord m x) ≤ 2 * radius n - 2 * radius m := by
  induction m, h using Nat.le_induction with
  | base => simp
  | succ m hm ih =>
    have h₁ := (fold m).close (coord (m + 1) x)
    rw [bond_coord] at h₁
    apply (dist_triangle _ (coord m x) _).trans
    linarith [rad_pos m, rad_step m]

end TopologyByExample.ArcFibres
