/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondApprox

/-!
# The limiting columns and old point codes

On every old point code the limiting column is eventually given by its
approximants. This ensures that all old equalities persist and that each
old finite block has a column on which it vanishes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

/-- One countable family of characters on each old row. -/
abbrev Columns := ℕ → R → P →ₜ+ F

/-- Evaluation of a single new column on a code. -/
def read (C : Columns) (j : ℕ) : Code → F
  | [] => 0
  | (r,p) :: c => C j r p + read C j c

/-- A family that respects old equalities and contains, for each finite
block, a coordinate annihilating it. -/
structure Legal (s : State) (C : Columns) : Prop where
  rel : ∀ j c d, Lives c s.rows → Lives d s.rows →
    val s.M c = val s.M d → read C j c = read C j d
  zero : ∀ d : Finset R, ↑d ⊆ s.rows → ∃ j, ∀ c, Lives c d → read C j c = 0

variable {s : State} {v : ℕ → Code}

theorem legal_zero (s : State) : Legal s 0 := by
  have h (j : ℕ) (c : Code) : read 0 j c = 0 := by
    induction c with
    | nil => rfl
    | cons z c ih =>
      obtain ⟨r,p⟩ := z
      rw [read, ih, add_zero]
      rfl
  exact ⟨fun j c d _ _ _ ↦ (h j c).trans (h j d).symm,
    fun _ _ ↦ ⟨0,fun c _ ↦ h 0 c⟩⟩

namespace Escape

variable (u : Escape s v)

theorem read_limit (j : ℕ) {c : Code} (hc : Lives c s.rows) :
    ∀ᶠ k in atTop, read u.cell j c = u.approx j k (val s.M c) := by
  induction c with
  | nil => exact Eventually.of_forall fun _ ↦ (map_zero _).symm
  | cons z c ih =>
    obtain ⟨r,p⟩ := z
    rw [lives_cons] at hc
    filter_upwards [u.cell_limit j hc.1 p, ih hc.2] with k hk hh
    rw [read, val_cons, hk, hh, map_add]

theorem legal : Legal s u.cell := by
  constructor
  · intro j c d hc hd he
    obtain ⟨k,ha,hb⟩ := ((u.read_limit j hc).and (u.read_limit j hd)).exists
    rw [ha,hb,he]
  · intro d hd
    obtain ⟨j,hj⟩ := u.zeros d hd
    refine ⟨j,fun c hc ↦ ?_⟩
    obtain ⟨k,ha,hb⟩ := ((u.read_limit j (hc.mono hd)).and (hj _ (val_mem _ hc))).exists
    exact ha.trans hb

theorem marks (hv : Old s.rows v) (i j : ℕ) (h : j ≤ i) :
    read u.cell j (v (u.b i)) = 1 := by
  obtain ⟨k,ha,hb⟩ := ((u.read_limit j (hv (u.b i))).and (u.ones j i h)).exists
  exact ha.trans hb

end Escape

end TopologyByExample.Alpha.DiamondGroup
