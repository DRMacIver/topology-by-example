/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Displacement
import Mathlib.Tactic.Linarith

/-!
# Normalising the exterior argument differences

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K W E : Set ℂ} {C : Carrier K}

/-- A family of real lifts of differences of bearings, normalised at a
point far from the continuum. The extensions to the whole plane will be
used for intermediate value arguments. -/
structure Bearings (C : Carrier K) (W : Set ℂ) where
  /-- Lift with first centre `p`, evaluated at `z`. -/
  L : ℂ → ℂ → ℝ
  /-- Each lift is continuous. -/
  cont : ∀ p ∈ K, Continuous (L p)
  /-- The real lift has the correct residue outside the neighbourhood. -/
  coe : ∀ p ∈ K, ∀ z ∉ W, (L p z : Turn) = bearing p z - bearing C.q z
  /-- The absolute value is small at the distant point. -/
  normal : ∀ p ∈ K, |L p C.o| < 1 / 4
  /-- The neighbourhood contains the continuum. -/
  inside : K ⊆ W
  /-- The distant point lies outside the neighbourhood. -/
  away : C.o ∉ W

/-- Moving the centre through an open connected neighbourhood produces
the required real lifts on its complement. -/
theorem bearings (C : Carrier K) (ho : IsOpen W) (hc : IsPreconnected W) (hi : K ⊆ W)
    (hw : W ⊆ thickening 1 K) : Nonempty (Bearings C W) := by
  have h₀ : C.o ∉ W := C.away hw C.norm_o.ge
  have hconn : IsPathConnected W :=
    ho.isConnected_iff_isPathConnected.mp ⟨⟨_, hi C.base⟩, hc⟩
  have h (p : ℂ) : ∃ l : ℂ → ℝ, p ∈ K → Continuous l ∧
      (∀ z ∉ W, (l z : Turn) = bearing p z - bearing C.q z) ∧ |l C.o| < 1 / 4 := by
    by_cases hp : p ∈ K
    · have hj : JoinedIn (Wᶜ)ᶜ C.q p := by
        rw [compl_compl]
        exact hconn.joinedIn _ (hi C.base) _ (hi hp)
      obtain ⟨u, hu, he⟩ := shift_bearing hj
      obtain ⟨v, hv, hvu⟩ := extend_real ho.isClosed_compl hu
      let a := principal (bearing p C.o - bearing C.q C.o)
      refine ⟨fun z ↦ v z - v C.o + a, fun _ ↦
        ⟨(hv.sub continuous_const).add continuous_const, ?_, ?_⟩⟩
      · intro z hz
        simp [a, hvu (show z ∈ Wᶜ from hz), hvu (show C.o ∈ Wᶜ from h₀),
          he z hz, he C.o h₀]
      · simp only [sub_self, zero_add]
        exact acute_centres (fun h ↦ C.outside_o (h.symm ▸ hp))
          (fun h ↦ C.outside_o (h.symm ▸ C.base))
          (by rw [dist_comm C.o]; exact C.farther hp C.base)
    · exact ⟨fun _ ↦ 0, fun hp' ↦ (hp hp').elim⟩
  choose L hL using h
  exact ⟨⟨L, fun p hp ↦ (hL p hp).1, fun p hp ↦ (hL p hp).2.1,
    fun p hp ↦ (hL p hp).2.2, hi, h₀⟩⟩

namespace Bearings

variable (B : Bearings C W) {p q z : ℂ}

/-- The difference of the two lifts is a lift of the pairwise difference. -/
theorem residue (hp : p ∈ K) (hq : q ∈ K) (hz : z ∉ W) :
    ((B.L p z - B.L q z : ℝ) : Turn) = bearing p z - bearing q z := by
  rw [AddCircle.coe_sub, B.coe _ hp _ hz, B.coe _ hq _ hz, sub_sub_sub_cancel_right]

/-- The sign is positive if the lifted bearings differ by more than a
quarter turn and negative if they differ by less. -/
def gap (p q z : ℂ) : ℝ := |B.L p z - B.L q z| - 1 / 4

theorem continuous_gap (hp : p ∈ K) (hq : q ∈ K) : Continuous (B.gap p q) :=
  ((B.cont _ hp).sub (B.cont _ hq)).abs.sub continuous_const

theorem close (hp : p ∈ K) (hq : q ∈ K) (hz : z ∉ W)
    (hd : dist p q ≤ dist z p) (hu : |B.L p z - B.L q z| ≤ 1 / 2) :
    |B.L p z - B.L q z| < 1 / 4 := by
  have ha := acute_centres
    (show z ≠ p from fun h ↦ hz (h.symm ▸ B.inside hp))
    (show z ≠ q from fun h ↦ hz (h.symm ▸ B.inside hq)) hd
  have he : B.L p z - B.L q z = principal (bearing p z - bearing q z) :=
    turn_eq_of_abs ((B.residue hp hq hz).trans (principal_coe _).symm) (by
      rw [abs_lt]
      rw [abs_lt] at ha
      rw [abs_le] at hu
      constructor <;> linarith)
  rwa [he]

/-- Away from the two centres, the separation test cannot be at threshold. -/
theorem gap_ne (hp : p ∈ K) (hq : q ∈ K) (hz : z ∉ W)
    (hd : dist p q ≤ dist z p) : B.gap p q z ≠ 0 := by
  intro h
  unfold gap at h
  exact (B.close hp hq hz hd (by linarith)).ne (sub_eq_zero.mp h)

theorem remote_gap (hp : p ∈ K) (hq : q ∈ K) : B.gap p q C.o < 0 := by
  apply sub_neg.mpr
  refine B.close hp hq B.away ?_ ?_
  · rw [dist_comm C.o]
    exact C.farther hp hq
  · have h := B.normal _ hp
    have h' := B.normal _ hq
    rw [abs_lt] at h h'
    rw [abs_le]
    constructor <;> linarith

/-- On a connected set containing the distant point, a separated pair
forces the set to pass between the centres at their distance scale. -/
theorem negative (hp : p ∈ K) (hq : q ∈ K) (he : IsPreconnected E)
    (hs : E ⊆ Wᶜ) (ho : C.o ∈ E) (hz : z ∈ E)
    (hd : ∀ w ∈ E, dist p q ≤ dist w p) : B.gap p q z < 0 := by
  by_contra! hn
  obtain ⟨w, hw, hw'⟩ := he.intermediate_value ho hz (B.continuous_gap hp hq).continuousOn
    (show (0 : ℝ) ∈ Icc (B.gap p q C.o) (B.gap p q z) from ⟨(B.remote_gap hp hq).le, hn⟩)
  exact B.gap_ne hp hq (hs hw) (hd w hw) hw'

end Bearings

end TopologyByExample.PlanarLipschitz
