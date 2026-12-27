/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Pixley.Hausdorff
public import TopologyByExample.OpenProblems.Resolved.PixleyUniform

/-!
# The Hausdorff-continuous variant of Pixley's selection question

Even requiring Hausdorff continuity instead of lower semicontinuity
allows a counterexample to the selection assertion in TBE-OP-2942.
The domain is still a compact strongly countable-dimensional C-space.
Here the values are closed and need not be compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open scoped lp
open TopologyByExample.Banach TopologyByExample.Banach.Pixley
open TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Solutions.Pixley

theorem isHausdorffContinuousMulti_of_hausdorffContinuous {X Y : Type}
    [TopologicalSpace X] [MetricSpace Y] {F : X → Set Y} (h : HausdorffContinuous F) :
    IsHausdorffContinuousMulti F := by
  intro x ε hp
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp (h x ε hp)
  refine ⟨U, ho, hx, fun y hy ↦ ⟨fun _ hz ↦ mem_thickening_iff.mp ((hu hy).1 hz),
    fun _ hz ↦ ?_⟩⟩
  obtain ⟨w, hw, hd⟩ := mem_thickening_iff.mp ((hu hy).2 hz)
  exact ⟨w, hw, (dist_comm _ _).trans_lt hd⟩

/-- The Hausdorff-continuous counterexample satisfies all three
uniform local extension conditions at once. -/
theorem hausdorff_counterexample :
    CompactSpace Cubes ∧ T2Space Cubes ∧ IsStronglyCountableDimensional Cubes ∧
      IsCSpace Cubes ∧ ∃ F : Cubes → Set ℓ¹(ℕ, ℝ),
        IsHausdorffContinuousMulti F ∧ IsLowerSemicontinuousMulti F ∧
        (∀ x, (F x).Nonempty ∧ IsClosed (F x) ∧ IsAeMetric (F x) ∧ IsAsphericalSet (F x)) ∧
        IsUniformlyEquiL (range F) ∧ IsUniformlyEquiLae (range F) ∧
        IsUniformlyEquiLCOmega (range F) ∧ ¬ ∃ f, Continuous f ∧ ∀ x, f x ∈ F x := by
  obtain ⟨F, hc, hv, hn⟩ := exists_hausdorff_field_cubes
  have hl : IsUniformlyEquiLae (range F) := by
    intro ε hp
    refine ⟨_, ControlledRetraction.tolerance_pos hp, ?_⟩
    rintro _ ⟨x, rfl⟩ M _ A g ha hg hm hd
    exact (hv x).2.2.some.exists_small_extension (hv x).1 ha hg hm hp hd
  refine ⟨inferInstance, t2_cubes, strongly_countable_dimensional_cubes, propertyC_cubes, F,
    isHausdorffContinuousMulti_of_hausdorffContinuous hc,
    lowerHemicontinuous_iff_isOpen_inter_nonempty.mp hc.lowerHemicontinuous,
    fun x ↦ ⟨(hv x).1, (hv x).2.1, isAeMetric_of_retraction (hv x).2.2.some (hv x).1,
      aspherical_of_retraction (hv x).2.2.some (hv x).1⟩,
    equiL_of_retractions (fun x ↦ (hv x).2.2), hl, ⟨?_, fun ε hp ↦ ?_⟩, hn⟩
  · rintro _ ⟨x, rfl⟩
    exact (hv x).1
  obtain ⟨δ, hd, he⟩ := hl ε hp
  exact ⟨δ, hd, fun S hs k g ↦ he S hs _ _ g (isClosed_euclideanSphere k)⟩

end TopologyByExample.OpenProblems.Solutions.Pixley
