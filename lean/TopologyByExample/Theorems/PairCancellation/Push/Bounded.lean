/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Push.Axis
public import TopologyByExample.Theorems.PairCancellation.Push.Ray
public import TopologyByExample.Theorems.PairCancellation.Push.Shrink
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Pushing the initial point of a distorted ray

Compress a ray and a protected initial ball into a set where a local
representative agrees with the given homeomorphism. Conjugating the
compression gives the return along the distorted ray, with support
confined to the prescribed open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Filter Topology

namespace TopologyByExample.FixedPointIndex.Cancellation.Three.Push

open Crossing

local notation "V" => ℝ × ℝ × ℝ

/-- Undo a bounded homeomorphism on a ray and a ball around its
initial point. Only the ball, an initial segment and their images
must lie in the open set, provided the remaining ray is fixed. -/
theorem bounded_push {K : V ≃ₜ V} {b M r R : ℝ} {U : Set V}
    (hd : ∀ x, dist (K x) x ≤ M) (hb : 0 < b)
    (hK : ∀ t : ℝ, b ≤ t → K (t, 0) = (t, 0)) (hr : 0 < r) (hr' : r < R)
    (hu : IsOpen U) (hball : closedBall 0 R ⊆ U ∩ K ⁻¹' U)
    (ha : ∀ t ∈ Icc (0 : ℝ) b, (t, 0) ∈ U ∩ K ⁻¹' U) :
    ∃ H : Isotopy V, Supported H U ∧ (∀ z ∈ closedBall 0 r, H.map 1 (K z) = z) ∧
      ∀ t : ℝ, 0 ≤ t → H.map 1 (K (t, 0)) = (t, 0) := by
  obtain ⟨L, c, hl, hc, he, he'⟩ :=
    localize_ray hb (hu.mem_nhds (ha b (right_mem_Icc.mpr hb.le)).1) hd hK
  obtain ⟨P, hp, h₀, h₁⟩ := along_axis hc (hu.inter (hu.preimage K.continuous)) ha
  have ht : Tendsto (P.map 1) (𝓝 0) (𝓝 (c, 0)) := by
    rw [← h₀]
    exact (P.map 1).continuous.tendsto _
  obtain ⟨D, hD, hsmall, haxis⟩ := shrink_ball hr hr' hball (ht.eventually he)
  let Q := D.trans P
  have hq : Supported Q (U ∩ K ⁻¹' U) := hD.trans hp
  let H := ((Q.conjugate K).trans L.inverse).trans Q.inverse
  have hs : Supported H U :=
    ((carry (K := K) (hq.mono inter_subset_right)).trans hl.inverse).trans
      (hq.mono inter_subset_left).inverse
  have agree (x) (hx : L.map 1 (Q.map 1 x) = K (Q.map 1 x)) : H.map 1 (K x) = x := by
    change (Q.map 1).symm ((L.map 1).symm (K (Q.map 1 (K.symm (K x))))) = x
    rw [K.symm_apply_apply, ← hx, Homeomorph.symm_apply_apply, Homeomorph.symm_apply_apply]
  refine ⟨H, hs, fun z hz ↦ agree z (hsmall hz), fun t ht ↦ agree _ ?_⟩
  obtain ⟨u, hu, htu⟩ := haxis t ht
  obtain ⟨v, hv, huv⟩ := h₁ u hu
  have hx : Q.map 1 (t, 0) = (v, 0) := (congrArg (P.map 1) htu).trans huv
  rw [hx]
  exact he' v hv

assert_standard_axioms bounded_push

end TopologyByExample.FixedPointIndex.Cancellation.Three.Push
