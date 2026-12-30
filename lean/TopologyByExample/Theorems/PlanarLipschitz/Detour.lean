/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Bearings
import Mathlib.Tactic.Linarith

/-!
# A large gap forces a detour

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open unitInterval

variable {K W E : Set ℂ} {C : Carrier K} {p q z : ℂ} {r : ℝ}

/-- From a distant point the angular change of a path confined to a
ball about its initial point is acute in the real lift. -/
theorem acute_change {γ : Path p q} (hc : ∀ t, γ t ∈ ball p r)
    (hd : r ≤ dist z p) : |change γ z| < 1 / 4 := by
  have h : z ∉ range γ := by
    rintro ⟨t, rfl⟩
    exact (mem_ball.mp (hc t)).not_ge hd
  have hf := angle_continuous γ.continuous h
  refine lift_acute isPreconnected_univ (angleLift_continuous hf).continuousOn
    (mem_univ 0) (mem_univ 1) ?_
  intro t _
  rw [angleLift_coe hf, angleLift_coe hf, γ.source]
  have hz (t : I) : z ≠ γ t := fun e ↦ h ⟨_, e.symm⟩
  have hp := hz 0
  rw [γ.source] at hp
  refine acute (sub_ne_zero.mpr (hz t)) (sub_ne_zero.mpr hp) (Or.inr ?_)
  rw [sub_sub_sub_cancel_left, ← dist_eq_norm, dist_comm p, ← dist_eq_norm]
  exact (mem_ball.mp (hc t)).le.trans hd

namespace Bearings

variable (B : Bearings C W)

theorem gap_comm (p q z : ℂ) : B.gap p q z = B.gap q p z := by
  unfold gap
  rw [abs_sub_comm]

/-- A path in the neighbourhood that stays near one endpoint forces the
exterior lifts to be close at every sufficiently distant exterior point. -/
theorem negative_of_joined (hp : p ∈ K) (hq : q ∈ K) (he : IsPreconnected E)
    (hs : E ⊆ Wᶜ) (ho : C.o ∈ E) (hz : z ∈ E)
    (hd : r ≤ dist z p) (hd' : r ≤ dist C.o p)
    (hj : JoinedIn (W ∩ ball p r) p q) : B.gap p q z < 0 := by
  obtain ⟨γ, hγ⟩ := hj
  have hin (w : ℂ) (hw : w ∈ E) : w ∉ range γ := by
    rintro ⟨t, rfl⟩
    exact hs hw (hγ t).1
  have hc := (change_continuousOn γ.continuous).mono (show E ⊆ (range γ)ᶜ from @hin)
  have hEq (w : ℂ) (hw : w ∈ E) :
      (change γ w : Turn) = ↑(B.L q w - B.L p w) := by
    rw [change_coe γ.continuous (hin w hw), γ.source, γ.target, B.residue hq hp (hs hw)]
  have ha := acute_change (γ := γ) (fun t ↦ (hγ t).2) hd'
  have hb : |B.L q C.o - B.L p C.o| < 1 / 4 := sub_neg.mp (B.remote_gap hq hp)
  have heq : change γ C.o = B.L q C.o - B.L p C.o := turn_eq_of_abs (hEq C.o ho) (by
    rw [abs_lt] at ha hb ⊢
    constructor <;> linarith)
  have ht := turn_sub_const he hc ((B.cont _ hq).sub (B.cont _ hp)).continuousOn
    hEq hz ho
  rw [Pi.sub_apply, Pi.sub_apply, heq, sub_self] at ht
  rw [B.gap_comm, gap, ← sub_eq_zero.mp ht]
  exact sub_neg.mpr (acute_change (γ := γ) (fun t ↦ (hγ t).2) hd)

end Bearings

end TopologyByExample.PlanarLipschitz
