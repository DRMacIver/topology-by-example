/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphConnected

/-!
# Order rigidity of continuous injections

A continuous injection to the real line sends a connected ray to
one side of the omitted value. A single inversion then determines
the orientation on the whole graph.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

namespace Example

variable {A : Example} {f : A.graph → ℝ} {x y z : A.graph}

theorem right_of_inversion (hf : Continuous f) (hi : Injective f)
    (hxy : A.axis x < A.axis y) (he : f y < f x) (hxz : A.axis x < A.axis z) :
    f z < f x := by
  by_contra! hn
  have hc := A.interval (isOpen_Ioi (a := A.axis x)) isPreconnected_Ioi
  obtain ⟨w, hw, hw'⟩ := hc.intermediate_value (a := y) (b := z) hxy hxz
    hf.continuousOn (show f x ∈ Icc (f y) (f z) from ⟨he.le, hn⟩)
  have : A.axis x < A.axis w := hw
  exact this.ne (congrArg A.axis (hi hw').symm)

theorem left_of_inversion (hf : Continuous f) (hi : Injective f)
    (hxy : A.axis x < A.axis y) (he : f y < f x) (hzy : A.axis z < A.axis y) :
    f y < f z := by
  by_contra! hn
  have hc := A.interval (isOpen_Iio (a := A.axis y)) isPreconnected_Iio
  obtain ⟨w, hw, hw'⟩ := hc.intermediate_value (a := z) (b := x) hzy hxy
    hf.continuousOn (show f y ∈ Icc (f z) (f x) from ⟨hn, he.le⟩)
  have : A.axis w < A.axis y := hw
  exact this.ne (congrArg A.axis (hi hw'))

theorem decreasing (hf : Continuous f) (hi : Injective f)
    (hxy : A.axis x < A.axis y) (he : f y < f x) :
    ∀ a b, A.axis a < A.axis b → f b < f a := by
  intro a b hab
  obtain ⟨t, ht⟩ := exists_lt (min (A.axis x) (A.axis a))
  obtain ⟨c, rfl⟩ := A.axis.surjective t
  obtain ⟨hcx, hca⟩ := lt_min_iff.mp ht
  have hcy := hcx.trans hxy
  have hyc := left_of_inversion hf hi hxy he hcy
  have hcb := hca.trans hab
  have hbc := right_of_inversion hf hi hcy hyc hcb
  exact left_of_inversion hf hi hcb hbc hab

/-- Every homeomorphism of a Jones graph preserves or reverses the
first-coordinate order. -/
theorem orientation (e : A.graph ≃ₜ A.graph) :
    (∀ a b, A.axis a < A.axis b → A.axis (e a) < A.axis (e b)) ∨
    (∀ a b, A.axis a < A.axis b → A.axis (e b) < A.axis (e a)) := by
  by_cases h : ∀ a b, A.axis a < A.axis b → A.axis (e a) < A.axis (e b)
  · exact Or.inl h
  push Not at h
  obtain ⟨x, y, hxy, he⟩ := h
  have hn : A.axis (e y) ≠ A.axis (e x) := fun ht ↦
    hxy.ne' (congrArg A.axis (e.injective (A.axis.injective ht)))
  exact Or.inr (decreasing (A.continuous_axis.comp e.continuous)
    (A.axis.injective.comp e.injective) hxy (he.lt_of_ne hn))

end Example

end TopologyByExample.JonesGraph
