/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Measure.Haar.Basic
public import Mathlib.MeasureTheory.Group.Circle
import Mathlib.Tactic

/-!
# Measurable characters on compact groups

A small open cover of the circle has a member with preimage of positive
Haar measure. Steinhaus then gives continuity at the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.CompactHulls

open MeasureTheory
open scoped Pointwise

theorem continuous_measurable_character {X : Type} [CommGroup X] [TopologicalSpace X]
    [T2Space X] [IsTopologicalGroup X] [CompactSpace X] [MeasurableSpace X]
    [BorelSpace X] (f : X →* Circle) (hf : Measurable f) : Continuous f := by
  apply continuous_of_continuousAt_one f
  rw [ContinuousAt, map_one]
  intro U hu
  have hV (z : Circle) : ∃ V : Set Circle, IsOpen V ∧ z ∈ V ∧ V / V ⊆ U := by
    have ht : Tendsto (fun x : Circle × Circle ↦ x.1 / x.2) (𝓝 (z, z)) (𝓝 1) := by
      have h : Continuous (fun x : Circle × Circle ↦ x.1 / x.2) := by fun_prop
      simpa using h.tendsto (z, z)
    obtain ⟨P, Q, hP, hp, hQ, hq, h⟩ := mem_nhds_prod_iff'.mp (ht hu)
    refine ⟨P ∩ Q, hP.inter hQ, ⟨hp, hq⟩, ?_⟩
    rintro _ ⟨a, ha, b, hb, rfl⟩
    exact h (show (a, b) ∈ P ×ˢ Q from ⟨ha.1, hb.2⟩)
  choose V ho hv hs using hV
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover V ho
    (fun z _ ↦ mem_iUnion.mpr ⟨z, hv z⟩)
  let μ : Measure X := Measure.haar
  obtain ⟨z, hz⟩ : ∃ z, 0 < μ (f ⁻¹' V z) := by
    by_contra! h
    apply (isOpen_univ.measure_pos μ univ_nonempty).ne'
    refine measure_mono_null (t := ⋃ z ∈ t, f ⁻¹' V z) (fun x _ ↦ ?_)
      ((measure_biUnion_null_iff t.countable_toSet).mpr
      (fun z _ ↦ nonpos_iff_eq_zero.mp (h z)))
    obtain ⟨w, hw, h⟩ := mem_iUnion₂.mp (ht (mem_univ (f x)))
    exact mem_iUnion₂.mpr ⟨w, hw, h⟩
  change f ⁻¹' U ∈ 𝓝 (1 : X)
  refine mem_of_superset (Measure.div_mem_nhds_one_of_haar_pos μ _
    (hf (ho z).measurableSet) hz) ?_
  rintro _ ⟨a, ha, b, hb, rfl⟩
  change f (a / b) ∈ U
  rw [map_div]
  exact hs z ⟨f a, ha, f b, hb, rfl⟩
end TopologyByExample.OpenProblems.Resolved.CompactHulls
