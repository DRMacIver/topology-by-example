/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceArcImprove
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Smoothing a circle coordinate on a regular level

Smooth a circle parameter on one compact arc at a time. The local
regularity gained in earlier steps survives each replacement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

open Metric

variable {X : Type*} [TopologicalSpace X] [T4Space X]
  {A : Atlas X} {f : X → ℝ} {W : Set X} {Q : X → Circle}

private theorem smooth_arcs {B : Set (LevelArc A f W)} (hb : B.Finite) (h : Bearing W Q) :
    ∃ R, Bearing W R ∧ ∀ x ∈ W, x ∈ ⋃ P ∈ B, P.strip → A.RegularAt (radial f R) x := by
  induction B, hb using Set.Finite.induction_on with
  | empty => exact ⟨Q, h, by simp⟩
  | @insert P B _ _ ih =>
    obtain ⟨R, hr, hR⟩ := ih
    obtain ⟨T⟩ := P.turn hr
    obtain ⟨S, hs⟩ := T.exists_patch hr
    refine ⟨S, hs.bearing hr, fun x hx hm ↦ ?_⟩
    rw [biUnion_insert] at hm
    exact hm.elim (hs.improve hr hx) (fun he ↦ hs.preserve hr hx (hR x hx he))

/-- A compact level with a continuous ambient circle coordinate
admits one giving a regular plane map with the prescribed radius. -/
theorem Atlas.Level.smooth_angle (hl : A.Level f W) (hk : IsCompact W) (h : Bearing W Q) :
    ∃ R, Bearing W R ∧ ∀ x ∈ W, A.RegularAt (radial f R) x := by
  obtain ⟨B, hb, hc⟩ := LevelArc.cover hl hk
  obtain ⟨R, hr, hR⟩ := smooth_arcs hb h
  exact ⟨R, hr, fun x hx ↦ hR x hx (hc hx)⟩

omit [T4Space X] in
theorem Bearing.radial_bij (h : Bearing W Q) (hl : A.Level f W) :
    BijOn (radial f Q) W (sphere 0 1) := by
  have he (x : X) (hx : x ∈ W) : radial f Q x = (Q x : ℂ) := by
    rw [radial, hl.eq_one hx, Complex.ofReal_one, one_mul]
  refine ⟨?_, ?_, ?_⟩
  · intro x hx
    rw [he x hx]
    exact (Q x).property
  · intro x hx y hy heq
    rw [he x hx, he y hy] at heq
    exact h.bij.injOn hx hy (Circle.coe_injective heq)
  · intro z hz
    obtain ⟨x, hx, hu⟩ := h.bij.surjOn (mem_univ (⟨z, hz⟩ : Circle))
    exact ⟨x, hx, (he x hx).trans (congrArg (fun u : Circle ↦ (u : ℂ)) hu)⟩

assert_standard_axioms Atlas.Level.smooth_angle

end TopologyByExample.FixedPointIndex.Surface
