/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceCut
public import TopologyByExample.Theorems.SurfaceAdapted
public import TopologyByExample.Theorems.SurfaceSurround

/-!
# A smooth separating circle

A smooth separator with a regular level supplies a Jordan curve in
the level. Near each point of this curve the level and the curve
coincide, so adapted coordinates straighten the whole curve there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

open Metric

namespace Atlas

/-- A level set locally represented by the horizontal line in adapted charts. -/
def Level {X : Type*} [TopologicalSpace X] (A : Atlas X) (f : X → ℝ) (S : Set X) : Prop :=
  ∀ x ∈ S, ∃ e : Chart X, x ∈ e.source ∧ A.Adapted f e ∧ Flat S e

theorem Level.eq_one {X : Type*} [TopologicalSpace X] {A : Atlas X} {f : X → ℝ}
    {S : Set X} (h : A.Level f S) {x : X} (hx : x ∈ S) : f x = 1 := by
  obtain ⟨e, he, ha, hf⟩ := h x hx
  exact (ha.level he).mpr ((hf x he).mp hx)

variable {A : Atlas ℂ} {f : ℂ → ℝ}

theorem enclosing_level (hf : A.Smooth f) (h0 : f 0 < 1)
    (h1 : ∀ z ∈ sphere (0 : ℂ) 1, 1 < f z)
    (hd : ∀ z ∈ closedBall (0 : ℂ) 1, A.Good f z) :
    ∃ φ : ℂ ≃ₜ ℂ, φ 0 = 0 ∧ loop φ ⊆ ball (0 : ℂ) 1 ∧ A.Level f (loop φ) := by
  let K := closedBall (0 : ℂ) 1 ∩ f ⁻¹' {1}
  have hk : K ⊆ ball (0 : ℂ) 1 := by
    intro z hz
    exact (mem_closedBall.mp hz.1).lt_of_ne fun h ↦ (h1 z (mem_sphere.mpr h)).ne' hz.2
  have hflat : ∀ z ∈ K, ∃ e : Chart ℂ, z ∈ e.source ∧ Flat K e := by
    intro z hz
    obtain ⟨e, he, hs, ha⟩ := (hd z hz.1).adapted hf hz.2
      (closedBall_mem_nhds_of_mem (hk hz))
    exact ⟨e, he, fun y hy ↦ (and_iff_right (hs hy)).trans (ha.level hy)⟩
  have : LocallyConnectedSpace K := Flat.connected hflat
  obtain ⟨φ, hp, hs⟩ := level_surround hf.continuous h0 h1
  refine ⟨φ, hp, hs.trans hk, ?_⟩
  intro z hz
  have hn := loop_open hflat hs hz
  obtain ⟨e, he, he', ha⟩ := (hd z (hs hz).1).adapted hf (hs hz).2
    (inter_mem (closedBall_mem_nhds_of_mem (hk (hs hz))) hn)
  refine ⟨e, he, ha, fun y hy ↦ ?_⟩
  rw [← ha.level hy]
  exact ⟨fun h ↦ (hs h).2, fun h ↦ (he' hy).2 ⟨(he' hy).1, h⟩⟩

end Atlas

end TopologyByExample.FixedPointIndex.Surface
