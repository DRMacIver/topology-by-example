/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CylinderHeights
public import TopologyByExample.Theorems.FixedPointRetractions
import TopologyByExample.Theorems.FirstIntervalFixed

/-!
# Fixed points in mapping cylinders with disconnected labels

With totally disconnected labels a path starting above the
base must follow a single vertical interval until it reaches
the base. This turns a fixed point after projection into a
fixed point in the cylinder itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.IsMappingCylinder

variable {K X : Type*} [TopologicalSpace K] [TopologicalSpace X] [TotallyDisconnectedSpace K]
  {q : I × K → X} (h : IsMappingCylinder q)

/-- A path that starts on the interval labelled `s` must meet
that interval at the height prescribed by the time parameter. -/
theorem exists_on_diagonal (h : IsMappingCylinder q) {p : I → X} (hp : Continuous p)
    {a : I} {s : K} (he : p 0 = q (a, s)) : ∃ t, p t = q (t, s) := by
  by_cases ha : a = 0
  · exact ⟨0, by rwa [ha] at he⟩
  have hp₀ : h.height (p 0) ≠ 0 := by rw [he, h.height_eq]; exact ha
  obtain ⟨t, ht, hv⟩ := exists_fixed_before_zero (h.continuous_height.comp hp) hp₀
  have hs : IsPreconnected (p '' Icc 0 t) := isPreconnected_Icc.image p hp.continuousOn
  have hn : ∀ x ∈ p '' Icc 0 t, h.height x ≠ 0 := by
    rintro _ ⟨u, hu, rfl⟩
    exact hv u hu.2
  obtain ⟨⟨b, u⟩, hu⟩ := h.quotient.surjective (p t)
  have hbs : s = u := h.label_eq_of_isPreconnected hs hn
    ⟨0, left_mem_Icc.mpr unitInterval.nonneg', he⟩
    ⟨t, right_mem_Icc.mpr unitInterval.nonneg', hu.symm⟩
  have hbt : b = t := (h.height_eq (b, u)).symm.trans ((congrArg h.height hu).trans ht)
  exact ⟨t, by rw [hbs, ← hu, hbt]⟩

/-- For totally disconnected labels the mapping cylinder has
the fixed point property exactly when its base does. -/
theorem fixedPointProperty_iff (h : IsMappingCylinder q) :
    FixedPointProperty X ↔ FixedPointProperty (cylinderBase q) := by
  constructor
  · intro _
    exact FixedPointProperty.of_retraction h.projection
      ⟨Subtype.val, continuous_subtypeVal⟩ h.projection_val
  intro hb
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨x, hx⟩ := hb.out (fun x ↦ h.projection (f x.val))
    (h.projection.continuous.comp (hf.comp continuous_subtypeVal))
  obtain ⟨⟨a, s⟩, he⟩ := h.quotient.surjective (f x.val)
  have hx' : q (0, s) = x.val := by
    have hs : h.slide 0 (f x.val) = x.val := congrArg Subtype.val hx
    rwa [← he, h.slide_apply, min_eq_left unitInterval.nonneg'] at hs
  obtain ⟨t, ht⟩ := h.exists_on_diagonal
    (p := fun u ↦ f (q (u, s)))
    (hf.comp (h.quotient.continuous.comp (continuous_id.prodMk continuous_const)))
    (a := a) (s := s) (by rw [hx', he])
  exact ⟨q (t, s), ht⟩

end TopologyByExample.IsMappingCylinder
