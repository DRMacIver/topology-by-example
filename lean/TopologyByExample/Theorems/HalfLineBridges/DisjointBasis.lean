/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Rows

/-!
# A basis suited to two-sided charts

Register the earlier sets removed at each step, using their own basis indices.
This supplies the data for the geometric construction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Roots

variable {X : Type} [TopologicalSpace X] {R : Roots X} {x : X}

variable [T2Space X]

open Classical in
/-- Register which earlier basis set was chosen at each step. -/
def children (R : Roots X) (x : X) (n : ℕ) : X × ℕ :=
  if h : x ∈ leaves X then (x, n) else
    let V := rests h (R.earlier x) n
    (V.first h, V.index h (R.earlier x))

theorem child_lower (R : Roots X) (h : x ∉ leaves X) (n : ℕ) :
    R.lower (R.children x n).1 x := by
  rw [children, dite_eq_right h]
  exact (rests h (R.earlier x) n).first_lower h

theorem child_eq (R : Roots X) (h : x ∉ leaves X) (n : ℕ) :
    (R.rows (R.children x n).1).K (R.children x n).2 = piece h (R.earlier x) n := by
  rw [children, dite_eq_right h]

/-- Choose an indexed basis with disjoint tails. -/
def layout (R : Roots X) : Layout X where
  leaf := leaves X
  lower := R.lower
  wf := R.wf
  K x := (R.rows x).K
  child := R.children
  single x hx k := by
    rw [R.rows_eq x, chooseRow, dite_eq_left hx]
    rfl
  earlier _ h := R.child_lower h
  miss x h n := by
    rw [R.child_eq h]
    exact fun hu ↦ ((rests h (R.earlier x) n).part_subset h (R.earlier x) hu).2 rfl
  apart x h i j hij := by
    rw [R.child_eq h, R.child_eq h]
    exact apart h _ hij
  tail x h k y := by
    rw [R.rows_nonleaf h]
    simp only [R.child_eq h]
    exact rest_tail h _ k y

theorem layout_basis (R : Roots X) (x : X) :
    (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (R.layout.K x) := (R.rows x).basis

end Roots

end TopologyByExample.HalfLineBridges
