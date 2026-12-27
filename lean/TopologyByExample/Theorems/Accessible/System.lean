/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.Sampling

/-!
# A sequence of finer pointed frames

A long bonding walk is as slow as its last factor. This lets us set
a speed requirement even after the early frames are fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Accessible

/-- The requested mesh at stage `n`. -/
def mesh (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

theorem mesh_pos (n : ℕ) : 0 < mesh n := by unfold mesh; positivity

theorem mesh_small {ε : ℝ} (hε : 0 < ε) : ∃ n : ℕ, 0 < n ∧ ∀ m, n ≤ m → 2 * mesh m < ε := by
  obtain ⟨n, hn⟩ := exists_nat_gt (2 / ε)
  refine ⟨n + 1, by omega, fun m hm ↦ ?_⟩
  have hh : 2 / ε < (m : ℝ) + 1 := hn.trans
    ((Nat.cast_le.mpr (by omega : n ≤ m)).trans_lt (lt_add_one _))
  rw [div_lt_iff₀ hε] at hh
  rw [mesh, ← mul_div_assoc, mul_one, div_lt_iff₀ (by positivity), mul_comm ε]
  exact hh

/-- A pointed chain presentation with controlled bonding walks. -/
structure System {X : Type*} [MetricSpace X] (p : X) where
  /-- Frames on the original space. -/
  frame : ℕ → Frame p
  /-- Successive bonding walks. -/
  map : ℕ → ℤ → ℤ
  /-- The frames separate points on smaller and smaller scales. -/
  fine : ∀ n, 0 < n → (frame n).Fine (mesh n)
  /-- Slowness increases with stage. -/
  slow : ∀ n, Slow (map n) (n + 1) 1
  /-- Image bound. -/
  bound : ∀ n i, (map n i).natAbs ≤ (frame n).size
  /-- Every label is sent to an allowed label at the preceding stage. -/
  preserves : ∀ n x i, (frame (n + 1)).Allows x i → (frame n).Allows x (map n i)

variable {X : Type*} [MetricSpace X] {p : X}

theorem system_exists [CompactSpace X] [PreconnectedSpace X]
    (h : MeanChainable.IntervalCharts X) (p : X) : Nonempty (System p) := by
  choose G u hG hu hb hp using
    fun (n : ℕ) (F : Frame p) ↦ F.finer h (n + 1) (mesh_pos (n + 1))
  let A (n : ℕ) : Frame p := Nat.rec (Frame.start p) G n
  refine ⟨⟨A, fun n ↦ u n (A n), fun n hn ↦ ?_, fun n ↦ hu n (A n),
    fun n ↦ hb n (A n), fun n ↦ hp n (A n)⟩⟩
  cases n with
  | zero => omega
  | succ n => exact hG n (A n)

namespace System

variable (S : System p)

/-- The walk from stage `b` down to stage `a`. -/
def bond (a : ℕ) : ℕ → ℤ → ℤ
  | 0 => id
  | b + 1 => if a ≤ b then bond a b ∘ S.map b else id

theorem bond_refl (a : ℕ) : S.bond a a = id := by
  cases a <;> simp [bond]

theorem bond_succ {a b : ℕ} (h : a ≤ b) : S.bond a (b + 1) = S.bond a b ∘ S.map b := by
  rw [bond, ite_eq_left h]

theorem bond_one (a : ℕ) : S.bond a (a + 1) = S.map a := by
  rw [S.bond_succ le_rfl, S.bond_refl, id_comp]

theorem bond_comp {a b c : ℕ} (h : a ≤ b) (k : b ≤ c) :
    S.bond a c = S.bond a b ∘ S.bond b c := by
  induction c, k using Nat.le_induction with
  | base => rw [S.bond_refl, comp_id]
  | succ n hn ih =>
    rw [S.bond_succ (h.trans hn), S.bond_succ hn, ih, comp_assoc]

theorem walk (a b : ℕ) : Walk (S.bond a b) := by
  induction b with
  | zero => exact ⟨rfl, fun _ _ h ↦ h⟩
  | succ b ih =>
    rw [bond]
    split
    · exact ih.comp (S.slow b).toWalk
    exact ⟨rfl, fun _ _ h ↦ h⟩

theorem bond_slow {a b : ℕ} (h : a < b) : Slow (S.bond a b) b 1 := by
  cases b with
  | zero => omega
  | succ b =>
    rw [S.bond_succ (by omega : a ≤ b)]
    exact (S.slow b).postcomp (S.walk a b)

theorem bond_bound {a b : ℕ} (h : a < b) (i : ℤ) :
    (S.bond a b i).natAbs ≤ (S.frame a).size := by
  rw [S.bond_comp (Nat.le_succ a) h, S.bond_one, comp_apply]
  exact S.bound _ _

theorem bond_allows {a b : ℕ} (h : a ≤ b) {x : X} {i : ℤ}
    (hi : (S.frame b).Allows x i) : (S.frame a).Allows x (S.bond a b i) := by
  induction b, h using Nat.le_induction generalizing i with
  | base => rwa [S.bond_refl, id_eq]
  | succ b hb ih =>
    rw [S.bond_succ hb, comp_apply]
    exact ih (S.preserves b x i hi)

end System

end TopologyByExample.Accessible
