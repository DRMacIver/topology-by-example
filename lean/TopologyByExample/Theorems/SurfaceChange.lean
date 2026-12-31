/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceLocalInverse
public import Mathlib.Topology.OpenPartialHomeomorph.IsImage

/-!
# Compatibility of two surface charts at a point

Regularity of a coordinate change holds in both directions and persists
on an open neighbourhood. This is a pointwise equivalence relation on
charts containing the given point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

/-- A coordinate chart with values in the real plane. -/
abbrev Chart (X : Type*) [TopologicalSpace X] := OpenPartialHomeomorph X ℂ

variable {X : Type*} [TopologicalSpace X]

/-- A regular transition at a common point of two coordinate domains. -/
structure Fits (e f : Chart X) (x : X) : Prop where
  /-- Membership in the first chart. -/
  left : x ∈ e.source
  /-- Membership in the second chart. -/
  right : x ∈ f.source
  /-- Local regularity of the coordinate change. -/
  change : Regular (f ∘ e.symm) (e x)

namespace Fits

variable {e f g : Chart X} {x : X}

theorem refl (hx : x ∈ e.source) : Fits e e x :=
  ⟨hx, hx, (Regular.identity _).congr (e.eventually_right_inverse' hx)⟩

theorem symm (h : Fits e f x) : Fits f e x := by
  have hl : ∀ᶠ z in 𝓝 (e x), (e ∘ f.symm) ((f ∘ e.symm) z) = z := by
    rw [e.eventually_nhds _ h.left]
    filter_upwards [e.eventually_left_inverse h.left, f.eventually_left_inverse h.right]
      with y hy hy'
    simp only [comp_apply, hy, hy']
  have hr := h.change.inverse hl
  rw [comp_apply, e.left_inv h.left] at hr
  exact ⟨h.right, h.left, hr⟩

theorem trans (h : Fits e f x) (k : Fits f g x) : Fits e g x := by
  have hr : Regular (g ∘ f.symm) ((f ∘ e.symm) (e x)) := by
    rw [comp_apply, e.left_inv h.left]
    exact k.change
  refine ⟨h.left, k.right, (hr.comp h.change).congr ?_⟩
  rw [EventuallyEq, e.eventually_nhds _ h.left]
  filter_upwards [e.eventually_left_inverse h.left, f.eventually_left_inverse h.right]
    with y hy hy'
  simp only [comp_apply, hy, hy']

theorem eventually (h : Fits e f x) : ∀ᶠ y in 𝓝 x, Fits e f y := by
  filter_upwards [e.open_source.mem_nhds h.left, f.open_source.mem_nhds h.right,
    (e.continuousAt h.left).eventually h.change.eventually] with y he hf hr
  exact ⟨he, hf, hr⟩

end Fits

end TopologyByExample.FixedPointIndex.Surface
