/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalActive
public import TopologyByExample.Spaces.DirectionalIntervalFactor
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Topology.Metrizable.Uniformity

/-!
# Continuous approximation inside a block

A partition of unity selects real levels satisfying the current
constraints and approximating the projection of the original map.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Point Control Metric

variable {X : Type*} [TopologicalSpace X] [SecondCountableTopology X]
  {B : Block} {f : X → Point}

/-- Allowed real levels at positive time. -/
def allowed (B : Block) (f : X → Point) (z : Stage X) : Set ℝ :=
  Ioo B.a B.b ∩ ball (coord (f z.2)) z.1.val ∩
    ⋂ t ∈ active f z, ordinary ⁻¹' sector t.label

/-- These restrictions amount to an intersection of intervals. -/
theorem convex_allowed (B : Block) (f : X → Point) (z : Stage X) :
    Convex ℝ (allowed B f z) :=
  ((convex_Ioo _ _).inter (convex_ball _ _)).inter (convex_iInter₂ fun t _ ↦ t.convex)

/-- Finitely many active sectors have an ordinary point in common. -/
theorem nonempty_allowed (hm : ∀ x, f x ∈ B.carrier) (z : Stage X) :
    (allowed B f z).Nonempty := by
  let V := B.carrier ∩ coord ⁻¹' ball (coord (f z.2)) z.1.val ∩
    ⋂ t ∈ active f z, sector t.label
  have ho : IsOpen V := (B.isOpen.inter (isOpen_ball.preimage continuous_coord)).inter
    ((finite_active f z).isOpen_biInter fun t _ ↦ isOpen_sector _)
  have hf : f z.2 ∈ V :=
    ⟨⟨hm z.2, mem_ball_self z.1.property⟩, mem_iInter₂.mpr fun t h ↦ t.maps h.2⟩
  obtain ⟨a, b, hab, hs⟩ := contains_interval ho ⟨_, hf⟩
  obtain ⟨r, har, hrb⟩ := exists_between hab
  obtain ⟨⟨hr, hd⟩, ht⟩ := hs (show ordinary r ∈ coord ⁻¹' Ioo a b from ⟨har, hrb⟩)
  refine ⟨r, ⟨?_, hd⟩, mem_iInter₂.mpr fun t h ↦ mem_iInter₂.mp ht t h⟩
  rcases B.sub hr with h | h | h
  · exact h
  · cases h
  cases h

/-- A currently allowed level stays admissible in a neighbourhood. -/
theorem eventually_allowed (hf : Continuous f) {z : Stage X} {r : ℝ}
    (hr : r ∈ allowed B f z) : ∀ᶠ w in 𝓝 z, r ∈ allowed B f w := by
  have hc : Continuous (fun w : Stage X ↦ dist r (coord (f w.2))) :=
    continuous_const.dist (continuous_coord.comp (hf.comp continuous_snd))
  have h₁ : ∀ᶠ w : Stage X in 𝓝 z, r ∈ ball (coord (f w.2)) w.1.val :=
    (isOpen_lt hc (continuous_subtypeVal.comp continuous_fst)).eventually_mem hr.1.2
  filter_upwards [h₁, Control.eventually_subset f z] with w hw ht
  exact ⟨⟨hr.1.1, hw⟩, mem_iInter₂.mpr fun t h ↦ mem_iInter₂.mp hr.2 t (ht h)⟩

/-- A partition of unity selects the ordinary levels continuously. -/
theorem select_levels [MetrizableSpace X] (hf : Continuous f) (hm : ∀ x, f x ∈ B.carrier) :
    ∃ g : C(Stage X, ℝ), ∀ z, g z ∈ allowed B f z := by
  let : MetricSpace X := metrizableSpaceMetric X
  apply exists_continuous_forall_mem_convex_of_local_const (convex_allowed B f)
  intro z
  obtain ⟨r, hr⟩ := nonempty_allowed hm z
  exact ⟨r, eventually_allowed hf hr⟩

end TopologyByExample.DirectionalInterval
