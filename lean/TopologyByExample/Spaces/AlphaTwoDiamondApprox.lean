/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondEscape

/-!
# Triangular character approximations

A column starts making corrections at its own index. Every subsequent
correction preserves the earlier distinguished values. The approximants
are eventually constant on each old finite block.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

namespace Escape

variable {s : State} {v : ℕ → Code}

/-- The approximating character after the first i corrections in column j. -/
def approx (u : Escape s v) (j : ℕ) : ℕ → Mask
  | 0 => 0
  | i + 1 =>
    let f := approx u j i
    if j ≤ i ∧ f (val s.M (v (u.b i))) = 0 then f + u.m i else f

variable (u : Escape s v)

theorem unchanged (j i : ℕ) (x : X) (h : u.m i x = 0) :
    u.approx j (i+1) x = u.approx j i x := by
  rw [approx]
  dsimp only
  split
  · change u.approx j i x + u.m i x = _
    rw [h, add_zero]
  · rfl

theorem stable {x : X} {N : ℕ} (h : ∀ k ≥ N, u.m k x = 0) (j i : ℕ) (hi : N ≤ i) :
    u.approx j i x = u.approx j N x := by
  induction i, hi using Nat.le_induction with
  | base => rfl
  | succ i hi ih => exact (u.unchanged _ i x (h i hi)).trans ih

theorem initial (j i : ℕ) (hi : i ≤ j) : u.approx j i = 0 := by
  induction i with
  | zero => rfl
  | succ i ih =>
    have hn : ¬j ≤ i := not_le.mpr hi
    simp [approx, hn, ih (Nat.le_of_succ_le hi)]

theorem diagonal (j i : ℕ) (hi : j ≤ i) :
    u.approx j (i+1) (val s.M (v (u.b i))) = 1 := by
  have hb : ∀ a : F, a ≠ 0 → a = 1 := by decide
  rw [approx]
  dsimp only
  split
  · rename_i h
    rw [ContinuousAddMonoidHom.add_apply, h.2, zero_add]
    exact hb _ (u.detect i)
  · rename_i h
    exact hb _ fun he ↦ h ⟨hi,he⟩

theorem ones (j i : ℕ) (hi : j ≤ i) :
    ∀ᶠ k in atTop, u.approx j k (val s.M (v (u.b i))) = 1 := by
  filter_upwards [eventually_ge_atTop (i+1)] with k hk
  exact (u.stable (fun l hl ↦ u.past l i hl) j k hk).trans (u.diagonal j i hi)

theorem zeros (d : Finset R) (hd : ↑d ⊆ s.rows) :
    ∃ j, ∀ x ∈ block s.M d, ∀ᶠ k in atTop, u.approx j k x = 0 := by
  obtain ⟨j,hj⟩ := u.eventually hd
  refine ⟨j,fun x hx ↦ ?_⟩
  filter_upwards [eventually_ge_atTop j] with k hk
  rw [u.stable (fun i hi ↦ hj i hi x hx) _ _ hk, u.initial _ _ le_rfl]
  rfl

theorem row_time {r : R} (hr : r ∈ s.rows) :
    ∃ N, ∀ i ≥ N, ∀ p, u.m i (row s.M r p) = 0 := by
  obtain ⟨N,hN⟩ := u.eventually (d := {r}) (by simpa using hr)
  exact ⟨N,fun i hi p ↦ hN i hi _ (row_mem s.M (Finset.mem_singleton_self _) p)⟩

/-- A stationary character on an old row. -/
def cell (j : ℕ) (r : R) : P →ₜ+ F := by
  classical
  exact if h : r ∈ s.rows then
    (u.approx j (u.row_time h).choose).comp (row s.M r) else 0

theorem cell_limit (j : ℕ) {r : R} (hr : r ∈ s.rows) (p : P) :
    ∀ᶠ k in atTop, u.cell j r p = u.approx j k (row s.M r p) := by
  filter_upwards [eventually_ge_atTop (u.row_time hr).choose] with k hk
  rw [cell, dite_eq_left hr]
  exact (u.stable (fun i hi ↦ (u.row_time hr).choose_spec i hi p) j k hk).symm

end Escape

end TopologyByExample.Alpha.DiamondGroup
