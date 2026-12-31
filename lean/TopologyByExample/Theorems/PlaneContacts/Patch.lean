/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Edge
public import TopologyByExample.Theorems.FixedPointCancellation.Inverse
public import TopologyByExample.Theorems.FixedPointSweep.Limit
import TopologyByExample.Theorems.FixedPointCancellation.Assemble
import TopologyByExample.Theorems.FixedPointCancellation.Linear
import Mathlib.Tactic.Abel
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Installing one more affine neighbourhood

At a new target point, postcompose by a motion which gives the
forward map a translation germ. Keep a closed set of earlier
inverse germs protected. Its boundary is protected at every finite
stage, so even a point on that boundary may be chosen next.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation

open Cancellation

variable {m : ℕ} {H : E m ≃ₜ E m} {U : Set (E m)} {p : E m} {δ : ℝ}

private theorem install (hH : Inside H univ) (hu : IsOpen U) (hp : p ∈ U) (hd : 0 < δ) :
    ∃ L : E m ≃ₜ E m, Inside L U ∧ (∀ z, dist (L z) z < δ) ∧
      AffineAt (H.trans L).symm p := by
  let x := H.symm p
  have hx : H x = p := H.apply_symm_apply p
  obtain ⟨L, hl, hd', hg⟩ := compact_models hH (finite_singleton x) hu
    (fun y hy ↦ (show y = x from hy).symm ▸ (show H x ∈ U by rwa [hx]))
    (A := fun z y ↦ y - z + H z)
    (fun _ _ ↦ by rw [sub_self, zero_add]) (fun z _ ↦ local_translation z (H z)) hd
  have h : AffineAt (H.trans L) x := by
    refine ⟨LinearMap.id, H x - x, ?_⟩
    filter_upwards [hg x rfl] with y hy
    rw [Homeomorph.trans_apply, hy, LinearMap.id_apply]
    abel
  refine ⟨L, hl, hd', h.inverse ?_⟩
  rw [Homeomorph.trans_apply, (hg x rfl).self_of_nhds, sub_self, zero_add, hx]

/-- A map with a closed set of protected target points. -/
structure Patches (m : ℕ) where
  /-- The current map. -/
  map : E m ≃ₜ E m
  /-- Compact support for uniform continuity and local changes. -/
  supported : Inside map univ
  /-- The target points that have already been treated. -/
  keep : Set (E m)
  /-- Closedness lets new changes avoid all old points. -/
  closed : IsClosed keep
  /-- The current inverse has an affine formula around each of them. -/
  good : ∀ x ∈ keep, AffineAt map.symm x

namespace Patches

/-- A step preserves all old values of the inverse on the protected set.
Both maps move by less than the step allowance. -/
structure Step (U : Set (E m)) (p : E m) (δ : ℝ) (A B : Patches m) : Prop where
  /-- Forward bound. -/
  front : ∀ x, dist (A.map x) (B.map x) ≤ δ
  /-- Backward bound. -/
  back : ∀ x, dist (A.map.symm x) (B.map.symm x) ≤ δ
  /-- No change outside the target region. -/
  outside : EqOn B.map.symm A.map.symm Uᶜ
  /-- The protected set grows. -/
  grows : A.keep ⊆ B.keep
  /-- Already treated values are retained. -/
  same : EqOn B.map.symm A.map.symm A.keep
  /-- The requested point now has a protected neighbourhood. -/
  covers : p ∈ U → B.keep ∈ 𝓝 p

/-- Cover one more target point. -/
theorem advance (A : Patches m) (hu : IsOpen U) (p : E m) (hd : 0 < δ) :
    ∃ B, Step U p δ A B := by
  by_cases hp : p ∈ U
  · obtain ⟨η, hη, hmod⟩ := Metric.uniformContinuous_iff.mp A.supported.symm.uniform δ hd
    have h : ∃ L : E m ≃ₜ E m, Inside L (U \ A.keep) ∧
        (∀ z, dist (L z) z < min δ η) ∧ AffineAt (A.map.trans L).symm p := by
      by_cases hm : p ∈ A.keep
      · exact ⟨_, Inside.refl _, fun z ↦ (dist_self z).trans_lt (lt_min hd hη), A.good p hm⟩
      exact install A.supported (hu.sdiff A.closed) ⟨hp, hm⟩ (lt_min hd hη)
    obtain ⟨L, hl, hl', hnew⟩ := h
    let F := A.map.trans L
    have hg (z) (hz : z ∉ U \ A.keep) : F.symm =ᶠ[𝓝 z] A.map.symm := by
      filter_upwards [hl.symm.germ hz] with w hw
      exact congrArg A.map.symm hw
    obtain ⟨r, hr, hr'⟩ := nhds_basis_closedBall.mem_iff.mp
      ((isOpen_affine F.symm).mem_nhds hnew)
    let B : Patches m := ⟨F, A.supported.trans hl.global, A.keep ∪ closedBall p r,
      A.closed.union isClosed_closedBall, fun z hz ↦ hz.elim
        (fun h ↦ (A.good z h).congr (hg _ (fun h' ↦ h'.2 h))) (fun h ↦ hr' h)⟩
    refine ⟨B, fun x ↦ ?_, fun x ↦ ?_, fun z hz ↦ (hg z (fun h ↦ hz h.1)).self_of_nhds,
      subset_union_left, fun z hz ↦ (hg z (fun h ↦ h.2 hz)).self_of_nhds,
      fun _ ↦ mem_of_superset (closedBall_mem_nhds p hr) subset_union_right⟩
    · rw [dist_comm]
      exact (lt_min_iff.mp (hl' (A.map x))).1.le
    have hd' := (lt_min_iff.mp (hl' (L.symm x))).2
    rw [L.apply_symm_apply] at hd'
    exact (hmod hd').le
  exact ⟨A, fun _ ↦ (dist_self _).trans_le hd.le, fun _ ↦ (dist_self _).trans_le hd.le,
    fun _ _ ↦ rfl, Subset.rfl, fun _ _ ↦ rfl, fun h ↦ (hp h).elim⟩

end Patches

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
