/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartGood.Model
public import TopologyByExample.Spaces.ChartGood.Interval

/-!
# A long retract in Good’s surface

The longitude is positive everywhere. It retracts the surface onto
any horizontal slice and its bounded initial regions fit inside
single second-countable plane stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartGood

open GoodManifold OrdinalCombinatorics TopologicalSpace

variable {D : StageData} (H : Model D)

/-- The positive longitude of a surface point. -/
def proj (p : D.Space) : OpenLongRay := ⟨base p, by
  cases p with
  | inl p => exact p.1.property
  | inr p => exact (positiveCut p.1).property⟩

/-- A horizontal copy of the long ray. -/
def row (D : StageData) (t : Ioo (0 : ℝ) 1) (x : OpenLongRay) : D.Space :=
  inside D (x, t)

/-- Longitude is a retraction onto any horizontal. -/
theorem row_proj (D : StageData) (t : Ioo (0 : ℝ) 1) : LeftInverse proj (row D t) :=
  fun _ ↦ rfl

/-- Every closed initial region of longitudes lies in a plane stage. -/
theorem prefix_stage (D : StageData) (b : OpenLongRay) :
    ∃ a, (@proj D) ⁻¹' Iic b ⊆ range (D.unionData.inclusion a) := by
  obtain ⟨B, hb⟩ := Band.beyond b
  refine ⟨B.stop.val, fun x hx ↦ ?_⟩
  have hle : base x ≤ b.val := hx
  exact ⟨⟨x, longitude_le_subset_stage B.stop.val
    (hle.trans ((hb.trans B.ordered).trans B.after).le)⟩, rfl⟩

/-- Every closed initial region lies in the closure of a countable set. -/
theorem prefix_countable (D : StageData) (b : OpenLongRay) :
    ∃ A : Set D.Space, A.Countable ∧ proj ⁻¹' Iic b ⊆ closure A := by
  obtain ⟨a, ha⟩ := prefix_stage D b
  have := (D.planeChart a).isInducing.secondCountableTopology
  obtain ⟨A, hc, hd⟩ := exists_countable_dense (D.Stage a)
  refine ⟨_, hc.image (D.unionData.inclusion a), ha.trans ?_⟩
  rintro _ ⟨x, rfl⟩
  exact image_closure_subset_closure_image (D.unionData.continuous_inclusion a) ⟨x, hd x, rfl⟩

include H

/-- Longitude is continuous as a map to the open long ray. -/
theorem Model.proj_continuous : Continuous (@proj D) := H.horizontal.subtype_mk _

/-- The horizontal sections are continuous. -/
theorem Model.row_continuous (t : Ioo (0 : ℝ) 1) : Continuous (row D t) :=
  H.strip.continuous.comp (continuous_id.prodMk continuous_const)

end TopologyByExample.ChartGood
