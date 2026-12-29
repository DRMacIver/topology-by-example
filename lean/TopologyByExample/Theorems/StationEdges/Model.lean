/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StableGerm.Germ
public import TopologyByExample.Theorems.FixedPointCancellation.Inverse
public import TopologyByExample.Theorems.FixedPointCancellation.Move
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Models for changes of coordinates between two charts

Realising a coordinate change locally by a compactly supported homeomorphism
is an open condition on its source. Both this condition and the existence
of an affine germ pass to the inverse change.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Stations
open Cancellation Sweep

/-- Coordinates with the normal in the last position. -/
abbrev P := E 2

variable {X : Type} [MetricSpace X] {a b : P → X} {x y : P}

/-- A compactly supported model of the change from a to b. -/
def Model (a b : P → X) (x : P) : Prop :=
  ∃ H : P ≃ₜ P, Inside H univ ∧ ∀ᶠ v in 𝓝 x, a v = b (H v)

/-- An affine model of the change from a to b. -/
def Regular (a b : P → X) (x : P) : Prop :=
  ∃ H : P ≃ₜ P, AffineAt H x ∧ ∀ᶠ v in 𝓝 x, a v = b (H v)

omit [MetricSpace X] in
theorem Model.isOpen (a b : P → X) : IsOpen {x | Model a b x} := by
  apply isOpen_iff_mem_nhds.mpr
  rintro x ⟨H, hk, h⟩
  exact h.eventually_nhds.mono fun y hy ↦ ⟨H, hk, hy⟩

omit [MetricSpace X] in
private theorem inverse_germ {H : P ≃ₜ P} (hb : Injective b) (he : a x = b y)
    (h : ∀ᶠ v in 𝓝 x, a v = b (H v)) :
    H x = y ∧ ∀ᶠ w in 𝓝 y, b w = a (H.symm w) := by
  obtain rfl : H x = y := hb (h.self_of_nhds.symm.trans he)
  have ht : Tendsto H.symm (𝓝 (H x)) (𝓝 x) := by
    simpa only [Homeomorph.symm_apply_apply] using H.symm.continuous.tendsto (H x)
  refine ⟨rfl, ?_⟩
  filter_upwards [ht.eventually h] with w hw
  rw [hw, Homeomorph.apply_symm_apply]

omit [MetricSpace X] in
theorem Model.reverse (h : Model a b x) (hb : Injective b) (he : a x = b y) :
    Model b a y := by
  obtain ⟨H, hh, hf⟩ := h
  exact ⟨H.symm, hh.symm, (inverse_germ hb he hf).2⟩

omit [MetricSpace X] in
theorem Regular.reverse (h : Regular a b x) (hb : Injective b) (he : a x = b y) :
    Regular b a y := by
  obtain ⟨H, hh, hf⟩ := h
  obtain ⟨h₁, h₂⟩ := inverse_germ hb he hf
  exact ⟨H.symm, hh.inverse h₁, h₂⟩

/-- Moving the first chart within the image of the second preserves
the existence of a compact model. -/
theorem Model.change (h : Model a b x) (hb : IsOpenEmbedding b)
    {G : X ≃ₜ X} (hg : Inside G (range b)) : Model (G ∘ a) b x := by
  obtain ⟨K, hs, hk, hG⟩ := hg
  obtain ⟨L, ⟨R, hr, hL⟩, hl⟩ := restrict_to_chart hb hk hs hG
  have hr' : Inside L univ := ⟨R, subset_univ _, hr, hL⟩
  obtain ⟨H, hh, hf⟩ := h
  refine ⟨H.trans L, hh.trans hr', ?_⟩
  filter_upwards [hf] with v hv
  rw [comp_apply, hv, Homeomorph.trans_apply, hl]

assert_standard_axioms Model.change
assert_standard_axioms Regular.reverse

end TopologyByExample.FixedPointIndex.Stations
