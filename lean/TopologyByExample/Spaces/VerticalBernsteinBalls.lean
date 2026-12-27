/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinSigma
public import TopologyByExample.Spaces.CDHBernsteinBalls

/-!
# Ball traces in the fibres

A ball in the last two coordinates is another copy of the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open CDHBernstein RadialMore Metric

variable {X : Set V}

theorem sigma_image {D Y : Type} [TopologicalSpace D] [TopologicalSpace Y]
    {e : D → Y} (hc : Continuous e) (he : Surjective e) (hs : SigmaConnected D) :
    SigmaConnected Y := by
  constructor
  intro f hf x y
  obtain ⟨u, rfl⟩ := he x
  obtain ⟨v, rfl⟩ := he y
  exact hs.out (f ∘ e) (fun n ↦ (hf n).preimage hc) u v

theorem fibre_ball (h : Bernstein X) (z : ℂ) (v : Tail) {r : ℝ} (hr : 0 < r) :
    SigmaConnected (Subtype.val ⁻¹' ball v r : Set (fibre X z)) := by
  let e : Tail ≃ₜ ball v r := Homeomorph.unitBall.trans
    (OpenPartialHomeomorph.unitBallBall v r hr).toHomeomorphSourceTarget
  let i := Subtype.val ∘ e
  let D := i ⁻¹' fibre X z
  have hi : Continuous i := continuous_subtypeVal.comp e.continuous
  have hp := (fibre_bernstein h z).preimage hi (Subtype.val_injective.comp e.injective)
  let k : D → (Subtype.val ⁻¹' ball v r : Set (fibre X z)) :=
    fun p ↦ ⟨⟨i p.val, p.property⟩, (e p.val).property⟩
  have hk : Continuous k :=
    ((hi.comp continuous_subtypeVal).subtype_mk _).subtype_mk _
  refine sigma_image hk ?_ (BernsteinGroup.sigma hp tail_rank)
  intro w
  obtain ⟨u, hu⟩ := e.surjective ⟨w.val.val, w.property⟩
  have he : i u = w.val.val := congrArg Subtype.val hu
  exact ⟨⟨u, show i u ∈ fibre X z from he.symm ▸ w.val.property⟩,
    Subtype.ext (Subtype.ext he)⟩

end TopologyByExample.VerticalBernstein
