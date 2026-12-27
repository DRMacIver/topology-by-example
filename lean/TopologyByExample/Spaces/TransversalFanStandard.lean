/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanSelection
public import TopologyByExample.Spaces.TransversalFanDevelopment
public import TopologyByExample.Spaces.TransversalFanCovering

/-!
# Two saturated transversal fans in ZFC

Saturating for finite intersections produces a weakly uniform
basis. For countable intersections the basis has countable
pairs. With uncountable branching this gives a strongly
monotonically monolithic space which is not meta-Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Data

open Set

variable (K : Type)

/-- Saturation for finite intersections. -/
def finiteFan : Data K := saturated Set.Finite

/-- Saturation for countable intersections. -/
def countableFan : Data K := saturated Set.Countable

theorem finiteFan_full : (finiteFan K).Full :=
  saturated_full _ fun _ h ↦ h

theorem countableFan_full : (countableFan K).Full :=
  saturated_full _ fun _ h ↦ h.countable

theorem finiteFan_sharp : (finiteFan K).Sharp :=
  saturated_pairwise _ fun _ h ↦ h

theorem countableFan_thin : (countableFan K).Thin :=
  saturated_pairwise _ fun _ h ↦ h.countable

theorem finiteFan_captures : (finiteFan K).CapturesInfinite :=
  fun n _ ht hi ↦ (saturated_exists Set.Finite n).choose_spec.hits ht hi

theorem countableFan_captures : (countableFan K).CapturesUncountable :=
  fun n _ ht hi ↦ (saturated_exists Set.Countable n).choose_spec.hits ht hi

variable {K} {M : Data K}

theorem Node.coord_injective (u : M.Node) :
    InjOn (fun x : ℕ → K ↦ x u.n) u.points := by
  intro x hx y hy he
  exact Classical.byContradiction fun hn ↦ (u.split hx hy hn).2 he

theorem Node.countable [Countable K] (u : M.Node) : u.points.Countable :=
  countable_of_injective_of_countable_image u.coord_injective (to_countable _)

theorem pointCountable_of_countable [Countable K] (M : Data K) : M.PointCountable := by
  apply M.pointCountable_iff.mpr
  exact ⟨fun _ ↦ 0, fun u ↦ u.countable.mono fun _ hx ↦ hx.2⟩

theorem Thin.strong (h : M.Thin) : StronglyMonolithic M.Space :=
  h.basis.stronglyMonolithic M.isBasis

theorem zfc (K : Type) [Uncountable K] :
    ∃ M : Data K, M.Full ∧ M.Thin ∧ M.CapturesUncountable ∧
      StronglyMonolithic M.Space ∧ ¬M.PointCountable ∧ ¬MetaLindelofSpace M.Space :=
  ⟨countableFan K, countableFan_full K, countableFan_thin K, countableFan_captures K,
    (countableFan_thin K).strong, (countableFan_captures K).not_pointCountable,
    (countableFan_captures K).not_metaLindelof⟩

end TopologyByExample.TransversalFans.Data
