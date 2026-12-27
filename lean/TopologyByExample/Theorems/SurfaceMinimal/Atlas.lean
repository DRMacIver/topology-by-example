/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.IsLocalHomeomorph
public import TopologyByExample.Theorems.SurfaceMinimal.Chart
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph

/-!
# Obtaining full plane charts

Restrict a local homeomorphism from the plane to a sufficiently
small open ball, and parametrize that ball by the entire plane.
This produces charts with arbitrarily small image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.SurfaceMinimal

noncomputable section

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

theorem Surface.of_planes (h : ∀ x : X, ∃ f : Plane → X, IsLocalHomeomorph f ∧ x ∈ range f) :
    Surface X := by
  intro x U hU
  obtain ⟨f, hf, p, rfl⟩ := h x
  obtain ⟨e, hp, he⟩ := hf p
  obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.mp
    (inter_mem (e.open_source.mem_nhds hp) (hf.continuous.continuousAt hU))
  let a : OpenPartialHomeomorph Plane Plane := .univBall p r
  have ha := a.isOpenEmbedding (by simp [a])
  have hm : ∀ z, a z ∈ Metric.ball p r := by
    intro z
    rw [← OpenPartialHomeomorph.univBall_target p hr]
    exact a.map_source (by simp [a])
  have hi : Function.Injective (f ∘ a) := by
    intro y z hyz
    apply ha.injective
    exact e.injOn (hsub (hm y)).1 (hsub (hm z)).1
      (by simpa only [← he, Function.comp_apply] using hyz)
  refine ⟨⟨_, (hf.comp ha.isLocalHomeomorph).isOpenEmbedding_of_injective hi⟩, ?_, ?_⟩
  · change f (a 0) = f p
    simp [a]
  rintro _ ⟨z, rfl⟩
  exact (hsub (hm z)).2

theorem Surface.of_plane_cover (f : Plane → X) (hf : IsLocalHomeomorph f)
    (hs : Function.Surjective f) : Surface X :=
  .of_planes fun x ↦ ⟨f, hf, hs x⟩

theorem Surface.homeomorphic (h : Surface X) (e : X ≃ₜ Y) : Surface Y := by
  intro y U hU
  obtain ⟨x, rfl⟩ := e.surjective y
  obtain ⟨j, hj, he⟩ := h x _ (e.continuous.continuousAt hU)
  refine ⟨⟨e ∘ j, e.isOpenEmbedding.comp j.embedding⟩, congrArg e hj, ?_⟩
  rintro _ ⟨p, rfl⟩
  exact he (mem_range_self p)

end
end TopologyByExample.SurfaceMinimal
