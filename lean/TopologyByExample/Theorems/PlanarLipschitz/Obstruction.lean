/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Bearings
import Mathlib.Topology.Piecewise
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith

/-!
# An exterior obstruction on the overlap of two small neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K W E : Set ℂ} {f : ℂ → ℂ} {q : ℂ}

/-- The direction from an interior point of a bounded region has no
continuous real lift on the frontier. -/
theorem not_lifts_frontier (hc : IsClosed E) (hb : Bornology.IsBounded Eᶜ) (hq : q ∉ E) :
    ¬LiftsOn (bearing q) (frontier E) := by
  classical
  rintro ⟨u, hu, he⟩
  obtain ⟨g, hg, hgu⟩ := extend_real isClosed_frontier hu
  have h : ContinuousOn (bearing q) (closure (Eᶜ)ᶜ) := by
    rw [compl_compl, hc.closure_eq]
    exact fun z hz ↦ (bearing_at
      (show z ≠ q from fun e ↦ hq (e ▸ hz))).continuousWithinAt
  have heq (z) (hz : z ∈ frontier Eᶜ) : (g z : Turn) = bearing q z := by
    rw [frontier_compl] at hz
    rw [hgu hz, he z hz]
  exact not_extend_bearing q hb
    (continuous_piecewise heq (turn_cover.continuous.comp hg).continuousOn h)
    (fun _ hx ↦ piecewise_eq_of_notMem _ _ _ hx)

namespace Displacement

variable (D : Displacement K f) (B : Bearings D.toCarrier W) {x y z : ℂ}

/-- A point remaining near a centre stays far from its image. -/
theorem distant (hx : x ∈ K) (h : dist z x < D.R) : 2 * D.a < dist z (f x) := by
  linarith [D.radius_small, D.pos, D.sep x hx, dist_triangle_left x (f x) z]

private theorem correction (hx : x ∈ K) (h : dist z x < D.R) :
    |principal (bearing (f x) z - bearing (f x) x)| < 1 / 4 := by
  have hd := D.sep x hx
  have he := D.distant hx h
  exact acute_positions (dist_pos.mp (by linarith [D.pos]))
    (dist_pos.mp (by linarith [D.pos])) (by linarith [D.radius_small, D.pos])

/-- A local representative of the direction from the base point. -/
def representative (x z : ℂ) : ℝ :=
  D.A x + principal (bearing (f x) z - bearing (f x) x) - B.L (f x) z

private theorem representative_coe (hx : x ∈ K) (hz : z ∉ W) :
    (D.representative B x z : Turn) = bearing D.q z := by
  rw [representative, AddCircle.coe_sub, AddCircle.coe_add,
    D.arg x hx, principal_coe, B.coe _ (D.maps hx) _ hz]
  abel

private theorem representative_continuous (hx : x ∈ K) (h : dist z x < D.R) :
    ContinuousAt (D.representative B x) z := by
  have hn : z ≠ f x := dist_pos.mp (by linarith [D.distant hx h, D.pos])
  have hp := principal_continuousAt (turn_ne_half (D.correction hx h))
  have hc : ContinuousAt (fun w ↦ bearing (f x) w - bearing (f x) x) z :=
    (bearing_at hn).sub continuousAt_const
  have hv := hp.comp (f := fun w ↦ bearing (f x) w - bearing (f x) x) hc
  exact (continuousAt_const.add hv).sub (B.cont _ (D.maps hx)).continuousAt

private theorem compatible (hx : x ∈ K) (hy : y ∈ K) (hz : z ∉ W)
    (hx' : dist z x < D.R) (hy' : dist z y < D.R) (hg : B.gap (f x) (f y) z < 0) :
    D.representative B x z = D.representative B y z := by
  refine turn_eq_of_abs ((D.representative_coe B hx hz).trans
    (D.representative_coe B hy hz).symm) ?_
  have ht := (D.osc _ hx _ hy (by linarith [dist_triangle_left x y z])).2
  have h₁ := D.correction hx hx'
  have h₂ := D.correction hy hy'
  have h₃ := sub_neg.mp hg
  unfold representative
  rw [abs_lt] at ht h₁ h₂ h₃ ⊢
  constructor <;> linarith

/-- Some overlap on the frontier carries incompatible lifts. No geometric
regularity of the frontier is needed. -/
theorem obstruction (hc : IsClosed E) (hb : Bornology.IsBounded Eᶜ) (hs : E ⊆ Wᶜ)
    {U : ℂ → Set ℂ} (ho : ∀ x ∈ K, IsOpen (U x)) (hu : ∀ x ∈ K, U x ⊆ ball x D.R)
    (hcover : ∀ z ∈ frontier E, ∃ x ∈ K, z ∈ U x) :
    ∃ z ∈ frontier E, ∃ x ∈ K, ∃ y ∈ K, z ∈ U x ∧ z ∈ U y ∧ 0 ≤ B.gap (f x) (f y) z := by
  classical
  by_contra! hn
  choose! p hp hmem using hcover
  have hsub (z : ℂ) (hz : z ∈ frontier E) : z ∉ W := hs (hc.frontier_subset hz)
  refine not_lifts_frontier hc hb (q := D.q) (fun h ↦ hs h (B.inside D.base))
    ⟨fun z ↦ D.representative B (p z) z, ?_, fun z hz ↦
      D.representative_coe B (hp z hz) (hsub z hz)⟩
  intro z hz
  have hpz := hp z hz
  have h := D.representative_continuous B hpz (mem_ball.mp (hu _ hpz (hmem z hz)))
  refine h.continuousWithinAt.congr_of_eventuallyEq_of_mem ?_ hz
  filter_upwards [self_mem_nhdsWithin,
    mem_nhdsWithin_of_mem_nhds ((ho _ hpz).mem_nhds (hmem z hz))] with w hw hw'
  exact D.compatible B (hp w hw) hpz (hsub _ hw)
    (mem_ball.mp (hu _ (hp w hw) (hmem w hw))) (mem_ball.mp (hu _ hpz hw'))
    (hn _ hw _ (hp w hw) _ hpz (hmem w hw) hw')

end Displacement

end TopologyByExample.PlanarLipschitz
