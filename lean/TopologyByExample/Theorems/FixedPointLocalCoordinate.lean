/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointLocalValues
public import TopologyByExample.Theorems.FixedPointLocalShift
public import Mathlib.Analysis.Normed.Group.Constructions
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Local control of a single coordinate shift

The shift vanishes outside a neighbourhood of the original graph.
In the maximum norm the size bound for the displacement also controls
the width of this neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric

namespace TopologyByExample.FixedPointIndex

variable {X ι : Type*} [TopologicalSpace X] [CompactSpace X] [Fintype ι]
local notation "V" => (ι → ℝ)

private theorem coordinate_split_le [DecidableEq ι] (i : ι) (x y : V) :
    dist x y ≤ dist (Homeomorph.funSplitAt ℝ i x) (Homeomorph.funSplitAt ℝ i y) := by
  let e := Homeomorph.funSplitAt ℝ i
  rw [dist_pi_le_iff dist_nonneg, Prod.dist_eq]
  intro j
  by_cases h : j = i
  · subst j
    exact le_max_left _ _
  exact (dist_le_pi_dist (e x).2 (e y).2 ⟨j, h⟩).trans (le_max_right _ _)

/-- An ambient isotopy adding the prescribed shifts in one coordinate,
fixing points at distance at least three times the displacement bound
from the original graph. -/
theorem local_graph_coordinate (i : ι) {u : X → V} {w : X → ℝ} (hu : Continuous u)
    (hw : Continuous w) (hi : ∀ x y, (∀ j, j ≠ i → u x j = u y j) → x = y)
    {A : ℝ} (hA : 0 < A) (hb : ∀ x, |w x| ≤ A) :
    ∃ H : Isotopy V, (∀ t y j, j ≠ i → H.map t y j = y j) ∧
      (∀ t y, dist (H.map t y i) (y i) ≤ A) ∧
      (∀ t y, (∀ x, 3 * A ≤ dist y (u x)) → H.map t y = y) ∧
      ∀ x, H.map 1 (u x) i = u x i + w x := by
  classical
  let e := Homeomorph.funSplitAt ℝ i
  let z (x : X) := (e (u x)).2
  have hz : Continuous z := (e.continuous.comp hu).snd
  have hzi : Function.Injective z := by
    intro x y h
    exact hi x y fun j hj ↦ congrFun h ⟨j, hj⟩
  let U := ⋃ x, ball (e (u x)) A
  have hU : IsOpen U := isOpen_iUnion fun _ ↦ isOpen_ball
  have hs (x) : (u x i, z x) ∈ U := mem_iUnion.mpr ⟨x, mem_ball_self hA⟩
  obtain ⟨s, v, hs', hv, hv', hv₀, he⟩ := local_graph_values hz hzi
    (continuous_pi_iff.mp hu i) hw hA.le hb hU hs
  obtain ⟨G, hg, hd, ho, hp⟩ := local_graph_shift hA hs' hv hv'
  let H := G.conjugate e.symm
  have heq (t y) : e (H.map t y) = G.map t (e y) := e.apply_symm_apply _
  refine ⟨H, fun t y j hj ↦ ?_, fun t y ↦ ?_, fun t y hy ↦ ?_, fun x ↦ ?_⟩
  · have h : (e (H.map t y)).2 = (e y).2 := by rw [heq, hg]
    exact congrFun h ⟨j, hj⟩
  · change dist (e (H.map t y)).1 (e y).1 ≤ A
    rw [heq]
    exact hd _ _
  · apply e.injective
    rw [heq]
    apply ho
    refine or_iff_not_imp_left.mpr fun h ↦ hv₀ _ fun h' ↦ ?_
    obtain ⟨x, hx⟩ := mem_iUnion.mp h'
    let p := (s (e y).2, (e y).2)
    have h₁ : dist (e y) p < 2 * A := by
      rw [Prod.dist_eq, max_lt_iff]
      exact ⟨lt_of_not_ge h, (dist_self _).trans_lt (by positivity)⟩
    have h₂ : dist p (e (u x)) < A := hx
    have h₃ : 3 * A ≤ dist (e y) (e (u x)) := (hy x).trans (coordinate_split_le _ _ _)
    linarith only [dist_triangle (e y) p (e (u x)), h₁, h₂, h₃]
  · have h : e (H.map 1 (u x)) = (u x i + w x, z x) := by
      rw [heq]
      have h' := hp (z x)
      rw [(he x).1, (he x).2] at h'
      exact h'
    exact congrArg Prod.fst h

end TopologyByExample.FixedPointIndex
