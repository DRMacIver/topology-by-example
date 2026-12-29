/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.StrokeFree
import Mathlib.Tactic.Linarith

/-!
# The geometric one-skeleton contains all grid lines on the wall

Round one varying coordinate downward. If the point is not already a
vertex, the model at the rounded point marks the intervening edge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Steps
open scoped Topology

variable {S O U V B : Set Pt} {a b x y : Pt} {h r t u : ℝ} {i j k : Axis}

/-- All but possibly one coordinate belong to the grid. -/
def OnRail (h : ℝ) (x : Pt) : Prop := ∃ i, ∀ j, j ≠ i → Line h (x j)

theorem OnRail.round (hx : OnRail h x) (hh : 0 < h) :
    Lattice h x ∨ ∃ a i t, Lattice h a ∧ t ∈ Ioo (0 : ℝ) 1 ∧ x = rail a h i t := by
  by_cases hl : Lattice h x
  · exact .inl hl
  obtain ⟨i, hi⟩ := hx
  let a := locate h (indices h x)
  have ha : Lattice h a := locate_mem _ _
  have he (j) (hj : j ≠ i) : a j = x j := ((hi j hj).coord hh).symm
  have h₀ : a i < x i := by
    have hw : a i ≤ x i := (le_div_iff₀ hh).mp (Int.floor_le (x i / h))
    exact hw.lt_of_ne fun hh' ↦ hl ((show a = x from funext fun j ↦ by
      by_cases hj : j = i
      · rwa [hj]
      exact he _ hj) ▸ ha)
  have h₁ : x i < a i + h := by
    have hw := (div_lt_iff₀ hh).mp (Int.lt_floor_add_one (x i / h))
    rw [add_mul, one_mul] at hw
    exact hw
  refine .inr ⟨a, i, (x i - a i) / h, ha, ⟨div_pos (sub_pos.mpr h₀) hh,
    (div_lt_one hh).mpr (by linarith)⟩, ?_⟩
  ext j
  by_cases hj : j = i
  · rw [hj, rail_self, div_mul_cancel₀ _ hh.ne', add_sub_cancel]
  rw [rail_other _ _ _ hj, he _ hj]

theorem Tiling.on_graph (A : Tiling S h) (hx : x ∈ S) (hl : OnRail h x) :
    x ∈ A.graph univ := by
  rcases hl.round A.pos with h | ⟨a, i, t, ha, ht, rfl⟩
  · obtain ⟨v, rfl⟩ := A.at_vertex hx h
    exact A.graph_point v
  have hd := rail_lt a i A.pos (show t ∈ Ico (0 : ℝ) 1 from ⟨ht.1.le, ht.2⟩)
  let v : A.Sites := ⟨a, A.carried.pad_small hx (mem_ball.mpr hd), ha⟩
  have he : A.s.edges A.q i v := by
    apply A.layout.edge_iff.mpr
    have hs := (A.carried.eval (v := v) hd).mpr hx
    change figure id S a (dir a (rail a h i t)) at hs
    rwa [rail_dir _ _ A.pos ht.1] at hs
  let e : A.E := ⟨(i, v), he⟩
  refine mem_biUnion (mem_univ e) (show rail a h i t ∈ A.bar e from ?_)
  rw [A.bar_eq]
  exact ⟨t, ⟨ht.1.le, ht.2.le⟩, rfl⟩

end TopologyByExample.FixedPointIndex.Cubical
