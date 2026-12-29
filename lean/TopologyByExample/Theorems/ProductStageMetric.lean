/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Metrizable.Uniformity
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Theorems.ProductStages

/-!
# Pseudometrics on initial segments of a product

A countable initial segment of a product of metrizable spaces is metrizable.
Pulling a compatible distance back along the projection gives a continuous
pseudometric on the whole product. Its zero sets are exactly the projection
fibres, including when the initial segment is empty.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.ProductStages

variable {ι F : Type*} [Preorder ι] [TopologicalSpace F] [MetrizableSpace F]
  (α : ι) [Countable (Iio α)]

/-- A compatible metric on the countable product below `α`, chosen locally. -/
local instance stageMetric : MetricSpace (Iio α → F) := metrizableSpaceMetric _

/-- Distance after restriction to the coordinates strictly below `α`. -/
def distBelow (x y : ι → F) : ℝ := dist (proj α x) (proj α y)

theorem distBelow_nonneg (x y : ι → F) : 0 ≤ distBelow α x y :=
  dist_nonneg

theorem distBelow_symm (x y : ι → F) : distBelow α x y = distBelow α y x :=
  dist_comm _ _

theorem distBelow_triangle (x y z : ι → F) :
    distBelow α x z ≤ distBelow α x y + distBelow α y z :=
  dist_triangle _ _ _

theorem distBelow_eq_zero_iff (x y : ι → F) : distBelow α x y = 0 ↔ Agree α x y :=
  dist_eq_zero.trans agree_iff_proj_eq.symm

theorem distBelow_pos_iff (x y : ι → F) : 0 < distBelow α x y ↔ ¬ Agree α x y :=
  dist_pos.trans (not_congr agree_iff_proj_eq.symm)

theorem continuous_distBelow_left (p : ι → F) : Continuous fun x ↦ distBelow α x p :=
  (continuous_proj α).dist continuous_const

variable {α}

theorem distBelow_sat_left {x y z : ι → F} (h : Agree α x y) :
    distBelow α x z = distBelow α y z := by
  unfold distBelow
  rw [agree_iff_proj_eq.mp h]

/-- With compact factors, every neighbourhood of a whole fibre contains a pseudometric ball. -/
theorem exists_pos_distBelow_subset_of_isOpen [CompactSpace F] {p : ι → F} {W : Set (ι → F)}
    (hW : IsOpen W) (hsub : {y | Agree α y p} ⊆ W) :
    ∃ ε : ℝ, 0 < ε ∧ {y | distBelow α y p < ε} ⊆ W := by
  have ho := (hW.isClosed_compl.isCompact.image (continuous_proj α)).isClosed.isOpen_compl
  have hp : proj α p ∈ (proj α '' Wᶜ)ᶜ := by
    rintro ⟨y, hy, he⟩
    exact hy (hsub (agree_iff_proj_eq.mpr he))
  obtain ⟨ε, hε, h⟩ := Metric.isOpen_iff.mp ho _ hp
  refine ⟨ε, hε, fun y hy ↦ ?_⟩
  by_contra hn
  exact h (show proj α y ∈ Metric.ball (proj α p) ε from hy) ⟨y, hn, rfl⟩

end TopologyByExample.ProductStages
