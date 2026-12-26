/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Frechet.RadialProjection
public import Mathlib.Analysis.Normed.Operator.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Module

/-!
# Two product structures on the same open tube

For a continuous linear map T and positive strictly contractive radius r,
thicken the graph by allowing dist (T x) y < r y. Over x the centre is T x.
Over y any continuous approximate lift supplies a centre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Banach.Frechet

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A variable neighbourhood of a graph, with the radius evaluated on the
second coordinate. -/
def tube (T : E →L[ℝ] F) (r : F → ℝ) : Set (E × F) :=
  {p | dist (T p.1) p.2 < r p.2}

variable (T : E →L[ℝ] F) {r : F → ℝ}

theorem isOpen_tube (hr : Continuous r) : IsOpen (tube T r) :=
  isOpen_lt ((T.continuous.comp continuous_fst).dist continuous_snd) (hr.comp continuous_snd)

theorem closure_tube (hr : Continuous r) {p : E × F} (h : p ∈ closure (tube T r)) :
    dist (T p.1) p.2 ≤ r p.2 :=
  closure_minimal (t := {q : E × F | dist (T q.1) q.2 ≤ r q.2})
    (fun _ hp ↦ le_of_lt (show dist _ _ < _ from hp))
    (isClosed_le ((T.continuous.comp continuous_fst).dist continuous_snd)
      (hr.comp continuous_snd)) h

private theorem radial_estimate (hp : ∀ y, 0 < r y)
    (hl : ∀ y z, 2 * (r y - r z) ≤ dist y z) {y v : F}
    (hv : dist y (y + v) ≤ r (y + v)) {t : ℝ} (ht : 0 < t) (ht' : t < 1) :
    dist y (y + t • v) < r (y + t • v) := by
  by_cases h : v = 0
  · simpa [h] using hp y
  have hb := hl (y + v) (y + t • v)
  rw [dist_eq_norm, add_sub_add_left_eq_sub,
    show v - t • v = (1 - t) • v by rw [sub_smul, one_smul], norm_smul,
    Real.norm_of_nonneg (sub_pos.mpr ht').le] at hb
  rw [dist_comm, dist_eq_norm, add_sub_cancel_left] at hv
  rw [dist_comm, dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_of_nonneg ht.le]
  linarith [mul_pos (sub_pos.mpr ht') (norm_pos_iff.mpr h)]

theorem radial_fst (hr : Continuous r) (hp : ∀ y, 0 < r y)
    (hl : ∀ y z, 2 * (r y - r z) ≤ dist y z) :
    IsRadialFamily ((translate T.continuous) ⁻¹' tube T r) where
  isOpen := (isOpen_tube T hr).preimage (translate T.continuous).continuous
  zero x := by
    change dist (T x) (T x + 0) < r (T x + 0)
    simpa using hp (T x)
  shrink x v h t ht ht' := by
    let e := translate T.continuous
    have hv : e (x, v) ∈ closure (tube T r) :=
      (closure_minimal (preimage_mono subset_closure)
        (isClosed_closure.preimage e.continuous)) h
    exact radial_estimate hp hl (closure_tube T hr hv) ht ht'

private theorem convex_estimate {x v : E} {y : F} {a t : ℝ} (hx : dist (T x) y < a)
    (hv : dist (T (x + v)) y ≤ a) (ht : 0 < t) (ht' : t < 1) :
    dist (T (x + t • v)) y < a := by
  rw [dist_eq_norm] at hx hv ⊢
  have he : T (x + t • v) - y = (1 - t) • (T x - y) + t • (T (x + v) - y) := by
    rw [map_add, map_smul, map_add]
    module
  rw [he]
  refine (norm_add_le ..).trans_lt ?_
  rw [norm_smul, norm_smul, Real.norm_of_nonneg (sub_pos.mpr ht').le, Real.norm_of_nonneg ht.le]
  linarith [mul_lt_mul_of_pos_left hx (sub_pos.mpr ht'), mul_le_mul_of_nonneg_left hv ht.le]

theorem radial_snd (hr : Continuous r) {s : F → E} (hs : Continuous s)
    (ha : ∀ y, dist (T (s y)) y < r y) :
    IsRadialFamily (((translate hs).trans (Homeomorph.prodComm _ _)) ⁻¹' tube T r) where
  isOpen := (isOpen_tube T hr).preimage
    ((translate hs).trans (Homeomorph.prodComm _ _)).continuous
  zero y := by
    change dist (T (s y + 0)) y < r y
    simpa using ha y
  shrink y v h t ht ht' := by
    let e := (translate hs).trans (Homeomorph.prodComm _ _)
    have hv : e (y, v) ∈ closure (tube T r) :=
      (closure_minimal (preimage_mono subset_closure)
        (isClosed_closure.preimage e.continuous)) h
    exact convex_estimate T (ha y) (closure_tube T hr hv) ht ht'

end TopologyByExample.Banach.Frechet
