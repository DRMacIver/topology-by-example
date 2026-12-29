/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Finish
public import TopologyByExample.Theorems.FixedPointSweep.Prepared
public import TopologyByExample.Theorems.FixedPointSweep.Refinable
public import TopologyByExample.Theorems.FixedPointCancellation.Prepare
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Isolating all comparisons in a cylinder

First make a small postcomposition to put the two angular grids
in position. Precompose by the inverse of a motion supported on the
cylinder, then spend the remaining displacement allowance on a
generic translation to get isolated affine fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

/-- Compare in ambient dimension at least three, assuming that an edge
can be made affine at its crossings of the base plane. -/
theorem sweep_of_edges {m : ℕ} (hm : 2 ≤ m) (hw : EdgePosition m)
    (H : E m ≃ₜ E m) (hH : ∃ C, IsCompact C ∧ ∀ x ∉ C, H x = x)
    (hs : ∀ x ∈ cylinder m, H x ∈ cylinder m → ‖x.1‖ < 1 / 100 ∧ x.2 < 1 / 100 ∧
      ‖(H x).1‖ < 1 / 100 ∧ (H x).2 < 1 / 100)
    {δ : ℝ} (hd : 0 < δ) (hg : ∀ x y : V m, ‖x‖ ≤ 1 → H (x, 0) = (y, 0) → δ < dist x y)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ K L : E m ≃ₜ E m, (∀ x ∉ cylinder m, K x = x) ∧
      (∀ y, dist (L y) y < ε) ∧ (∀ y, 2 ≤ ‖y‖ → L y = y) ∧
      {x ∈ cylinder m | ((K.symm.trans H).trans L) x = x}.Finite ∧
      ∀ x ∈ cylinder m, ((K.symm.trans H).trans L) x = x →
        AffineAt ((K.symm.trans H).trans L) x := by
  obtain ⟨d, h₁, h₂, a, ha, hmod⟩ := narrow_margin H.continuous hd hs hg
  obtain ⟨F, hf⟩ := Tiling.uniform m h₁
  have ho : IsOpen {x : E m | ‖x‖ < 2} := isOpen_lt continuous_norm continuous_const
  have hbase (x : V m) (hx : ‖x‖ ≤ 1 / 4) : (x, (0 : ℝ)) ∈ {z : E m | ‖z‖ < 2} := by
    change ‖(x, (0 : ℝ))‖ < 2
    rw [Prod.norm_def, norm_zero]
    exact max_lt (by linarith) (by norm_num)
  obtain ⟨_, ⟨P, hp, rfl⟩, L, hl, hL, h⟩ := Grid.prepare_of_edges hm hw
    (Tiling.grids_nonempty m h₁) (Tiling.refinable m d) (F.tiling m).grid H hH ho hbase
    (lt_min ha (half_pos hε))
  have hn : Narrow (H.trans L) d a := hmod L (fun x ↦ (lt_min_iff.mp (hL x)).1)
  obtain ⟨K, hk, hk'⟩ := motion_prepared (by omega) h₁ h₂ hp hf h ha hn
  obtain ⟨T, ht, ht', hfin, haff⟩ := final_shift _ hk' (half_pos hε)
  refine ⟨K, L.trans T, hk, fun y ↦ ?_, fun y hy ↦ ?_, hfin, haff⟩
  · rw [Homeomorph.trans_apply]
    exact (dist_triangle _ (L y) _).trans_lt
      ((add_lt_add (ht _) (lt_min_iff.mp (hL y)).2).trans_eq (add_halves ε))
  · rw [Homeomorph.trans_apply, hl y (not_lt.mpr hy), ht' _ hy]

/-- Replace all comparisons in a cylinder by a finite set of affine ones. -/
theorem sweep {m : ℕ} (hm : 3 ≤ m)
    (H : E m ≃ₜ E m) (hH : ∃ C, IsCompact C ∧ ∀ x ∉ C, H x = x)
    (hs : ∀ x ∈ cylinder m, H x ∈ cylinder m → ‖x.1‖ < 1 / 100 ∧ x.2 < 1 / 100 ∧
      ‖(H x).1‖ < 1 / 100 ∧ (H x).2 < 1 / 100)
    {δ : ℝ} (hd : 0 < δ) (hg : ∀ x y : V m, ‖x‖ ≤ 1 → H (x, 0) = (y, 0) → δ < dist x y)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ K L : E m ≃ₜ E m, (∀ x ∉ cylinder m, K x = x) ∧
      (∀ y, dist (L y) y < ε) ∧ (∀ y, 2 ≤ ‖y‖ → L y = y) ∧
      {x ∈ cylinder m | ((K.symm.trans H).trans L) x = x}.Finite ∧
      ∀ x ∈ cylinder m, ((K.symm.trans H).trans L) x = x →
        AffineAt ((K.symm.trans H).trans L) x :=
  sweep_of_edges (by omega) (edge_position hm) H hH hs hd hg hε

assert_standard_axioms sweep_of_edges
assert_standard_axioms sweep

end TopologyByExample.FixedPointIndex.Sweep
