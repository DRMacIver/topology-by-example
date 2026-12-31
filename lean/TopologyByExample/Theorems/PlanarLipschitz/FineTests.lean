/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Barrier
public import TopologyByExample.Theorems.PlanarLipschitz.Chains
public import TopologyByExample.Theorems.PlanarLipschitz.Detour
import Mathlib.Tactic.Linarith

/-!
# Sign tests at arbitrarily close radii

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K : Set ℂ} {C : Carrier K} {f : ℂ → ℂ} {δ r s t b : ℝ} {p q z : ℂ}

/-- The existing lifts also work outside a larger thickening. This lets
the segment from p to q exclude a positive sign as soon as the two
s-balls overlap, at observation points far enough from p. -/
theorem Bearings.negative_of_overlap (B : Bearings C (thickening δ K))
    (hp : p ∈ K) (hq : q ∈ K) (hs : δ ≤ s) (hs' : s ≤ 1)
    (hz : z ∈ C.exterior (thickening s K))
    (hd : dist p q < 2 * s) (hd' : dist p q < b)
    (hb : b ≤ dist z p) (hb' : b ≤ dist C.o p) : B.gap p q z < 0 := by
  have ho := C.remote (thickening_mono hs' K)
  have hsub := thickening_mono hs K
  let B' : Bearings C (thickening s K) :=
    ⟨B.L, B.cont, fun x hx y hy ↦ B.coe x hx y (fun hy' ↦ hy (hsub hy')),
      B.normal, B.inside.trans hsub, C.sub ho⟩
  have hball (x) (hx : x ∈ K) : ball x s ⊆ thickening s K :=
    fun _ h ↦ mem_thickening_iff.mpr ⟨x, hx, mem_ball.mp h⟩
  have hj : JoinedIn (thickening s K ∩ ball p b) p q :=
    join_balls (mem_ball_self (dist_nonneg.trans_lt hd'))
      (mem_ball.mpr ((dist_comm q p).trans_lt hd')) (hball p hp) (hball q hq) hd
  exact B'.negative_of_joined hp hq C.preconnected C.sub ho hz hb hb' hj

/-- Two radii have distinct roles. The larger bound 8δ controls where
the sign can change. The next exterior s can be much closer than this. -/
structure FineTest (C : Carrier K) (δ a r s : ℝ) (p : ℂ) (g : ℂ → ℝ) : Prop
    extends Barrier C δ a r (8 * δ) p g where
  /-- Negativity at later exteriors away from the centre of the test. -/
  later : ∀ u, s ≤ u → u ≤ 1 → ∀ z ∈ C.exterior (thickening u K),
    8 * δ ≤ dist z p → g z < 0

/-- The next radius s only needs to exceed half of the image distances
for pairs at distance less than twice the covering radius t. -/
theorem Displacement.fine_test (D : Displacement K f)
    (B : Bearings D.toCarrier (thickening δ K)) (hδ : 0 < δ) (hr : 2 * δ ≤ r)
    (ht : r < t) (hs : t ≤ s) (hs' : s ≤ 4 * δ) (hR : 4 * δ ≤ D.R)
    (h : ∀ x ∈ K, ∀ y ∈ K, dist x y < 2 * t → dist (f x) (f y) < 2 * s) :
    ∃ p g, FineTest D.toCarrier δ D.a r s p g := by
  obtain ⟨x, hx, y, hy, hd, hb⟩ :=
    D.barrier_pair B (by linarith) (by linarith) ht (by linarith)
  have hd' := h x hx y hy hd
  have hsep : dist (f x) (f y) < 8 * δ := by linarith
  refine ⟨_, _, ⟨hb (8 * δ) (by linarith) hsep.le, ?_⟩⟩
  intro u hu hu' z hz hz'
  refine B.negative_of_overlap (D.maps hx) (D.maps hy) (by linarith) hu' hz
    (by linarith) hsep hz' ?_
  rw [dist_comm]
  linarith [D.far (D.maps hx), D.radius_small, D.scale_lt, D.pos]

end TopologyByExample.PlanarLipschitz
