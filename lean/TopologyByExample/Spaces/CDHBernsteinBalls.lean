/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinConnected
public import Mathlib.Topology.Connected.LocallyConnected
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph

/-!
# Connected balls in higher-dimensional Bernstein colors

An ambient open ball is the image of the whole space under a
continuous injection. Pull the coloring back along this map.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CDHBernstein

open Metric

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [CompleteSpace V]
  [SeparableSpace V] [Nontrivial V] {X : Set V}

/-- Every positive-radius ball in the subspace is connected. -/
theorem Bernstein.ball_connected (h : Bernstein X) (hr : 1 < Module.rank ℝ V)
    (x : X) {r : ℝ} (hp : 0 < r) : IsConnected (ball x r) := by
  let e : V ≃ₜ ball x.val r := Homeomorph.unitBall.trans
    (OpenPartialHomeomorph.unitBallBall x.val r hp).toHomeomorphSourceTarget
  let i : V → V := Subtype.val ∘ e
  have hi : Continuous i := continuous_subtypeVal.comp e.continuous
  have hc := ((h.preimage hi (Subtype.val_injective.comp e.injective)).connected hr).2
  have he : i '' (i ⁻¹' X) = Subtype.val '' ball x r := by
    ext z
    constructor
    · rintro ⟨u, hu, rfl⟩
      exact ⟨⟨i u, hu⟩, (e u).property, rfl⟩
    rintro ⟨y, hy, rfl⟩
    obtain ⟨u, hu⟩ := e.surjective ⟨y.val, hy⟩
    have hu' : i u = y.val := congrArg Subtype.val hu
    exact ⟨u, show i u ∈ X from hu'.symm ▸ y.property, hu'⟩
  refine ⟨⟨x, mem_ball_self hp⟩, IsInducing.subtypeVal.isPreconnected_image.mp ?_⟩
  rw [← he]
  exact hc.image _ hi.continuousOn

theorem Bernstein.locally_connected (h : Bernstein X) (hr : 1 < Module.rank ℝ V) :
    LocallyConnectedSpace X := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun x U hu ↦ ?_
  obtain ⟨r, hp, hs⟩ := Metric.mem_nhds_iff.mp hu
  exact ⟨ball x r, hs, isOpen_ball, mem_ball_self hp, h.ball_connected hr x hp⟩

end TopologyByExample.CDHBernstein
