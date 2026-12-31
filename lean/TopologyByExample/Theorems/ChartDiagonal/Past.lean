/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.Translations
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# A common line coordinate on an open union

When the union of the previous chart domains is metrizable, the
coordinate differences can be glued there. This applies at limit
stages as well as successor stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open TopologicalSpace

/-- A common translation for an open family with metrizable union,
written as a function on the ambient space. -/
theorem glue_union {X ι : Type*} [TopologicalSpace X] (U : ι → Set X)
    (hu : ∀ i, IsOpen (U i)) (hm : MetrizableSpace (⋃ i, U i : Set X)) (g : ι → X → ℝ)
    (hg : ∀ i j, ContinuousOn (g i - g j) (U i ∩ U j)) :
    ∃ f : X → ℝ, ∀ i, ContinuousOn (f - g i) (U i) := by
  let D := ⋃ i, U i
  let _ := metrizableSpaceMetric D
  let V (i : ι) : Set D := Subtype.val ⁻¹' U i
  have hv (i) : IsOpen (V i) := (hu i).preimage continuous_subtypeVal
  have hc (p : D) : ∃ i, p ∈ V i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp p.property
    exact ⟨i, hi⟩
  have hh (i j) : ContinuousOn (D.domRestrict (g i) - D.domRestrict (g j)) (V i ∩ V j) :=
    (hg i j).comp continuous_subtypeVal.continuousOn fun _ h ↦ h
  obtain ⟨f, hf⟩ := glue V hv hc (fun i ↦ D.domRestrict (g i)) hh
  refine ⟨extend Subtype.val f 0, fun i ↦ continuousOn_iff_continuous_domRestrict.mpr ?_⟩
  have h : U i ⊆ D := subset_iUnion U i
  have e := (hf i).comp_continuous (continuous_inclusion h) (fun p ↦ p.property)
  apply e.congr
  intro p
  exact congrArg (· - g i p) (Subtype.val_injective.extend_apply f 0 (inclusion h p)).symm

end TopologyByExample.ChartDiagonal
