/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Frechet.Tolerance
public import TopologyByExample.Theorems.Banach.Frechet.Projection

/-!
# Fine control under composition

Open neighbourhoods of the diagonal encode variable tolerances for
approximating a map, with the tolerance measured on the target.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Metric

namespace TopologyByExample.Banach.Shrinking

variable {Y : Type*} [MetricSpace Y] {U : Set (Y × Y)}

/-- A symmetric refinement allowing three consecutive perturbations. -/
theorem refine_three (ho : IsOpen U) (hd : ∀ y, (y, y) ∈ U) :
    ∃ V : Set (Y × Y), IsOpen V ∧ (∀ y, (y, y) ∈ V) ∧
      ∀ ⦃a b c d⦄, (a, b) ∈ V → (a, c) ∈ V → (b, d) ∈ V → (c, d) ∈ U := by
  obtain ⟨r, hr, hp, hl, hc⟩ := Frechet.exists_tolerance ho hd
  let V := {p : Y × Y | dist p.1 p.2 < r p.1 ∧ dist p.1 p.2 < r p.2}
  have hV : IsOpen V := (isOpen_lt (continuous_fst.dist continuous_snd)
    (hr.comp continuous_fst)).inter
      (isOpen_lt (continuous_fst.dist continuous_snd) (hr.comp continuous_snd))
  exact ⟨V, hV, fun y ↦ by simpa [V] using hp y, fun _ _ _ _ hab hac hbd ↦
    Frechet.mem_of_three_steps hl hc hab.2 hac.1 hbd.1⟩

/-- A refinement allowing two successive perturbations. -/
theorem refine_two (ho : IsOpen U) (hd : ∀ y, (y, y) ∈ U) :
    ∃ V : Set (Y × Y), IsOpen V ∧ (∀ y, (y, y) ∈ V) ∧
      ∀ ⦃a b c⦄, (a, b) ∈ V → (b, c) ∈ V → (a, c) ∈ U := by
  obtain ⟨V, hv, he, hm⟩ := refine_three ho hd
  exact ⟨V, hv, he, fun a _ _ hab hbc ↦ hm hab (he a) hbc⟩

/-- A near-homeomorphism followed by a homeomorphism is a near-homeomorphism. -/
theorem near_postcomp {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z] {f : X → Y}
    (h : IsNearHomeomorphism f) (e : Y ≃ₜ Z) : IsNearHomeomorphism (e ∘ f) := by
  intro U ho hd
  obtain ⟨d, he⟩ := h ((e.prodCongr e) ⁻¹' U)
    (ho.preimage (e.prodCongr e).continuous) fun y ↦ hd (e y)
  exact ⟨d.trans e, he⟩

end TopologyByExample.Banach.Shrinking
