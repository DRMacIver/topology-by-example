/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.RingQuasiconformal
public import TopologyByExample.Theorems.PlaneTopology.PlaneMotions
import TopologyByExample.Theorems.ComplexDynamics.PlaneSchottky
import MLC.SlodE
import MLC.UzD
import MLC.BersRE
import MLC.RingDTop
import MLC.QSmallA

/-!
# Quasiconformal estimates and the distortion of a holomorphic motion

We use the composition theorem, the ring estimate for weak
quasisymmetry, and the Bers–Royden theorem from Kurik's library.
All estimates are stated for plane homeomorphisms in the original
coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Metric Set Function Topology

namespace TopologyByExample

variable {K L : ℝ} {e d : ℂ ≃ₜ ℂ}

/-- Dilatations multiply under composition. -/
theorem IsRingQuasiconformal.trans (he : IsRingQuasiconformal K e)
    (hd : IsRingQuasiconformal L d) : IsRingQuasiconformal (K * L) (e.trans d) := by
  have hu := MLC.Uz.planeUnif
  have hr := MLC.extRiemann (MLC.Unif.riemannMapping hu MLC.schoenflies)
  exact ⟨one_le_mul_of_one_le_of_one_le he.1 hd.1,
    MLC.QcCompo.qcComp (MLC.RingD.ringQc_of_unif hu) hu hr MLC.schoenflies
      K L e d he.1 hd.1 he.2 hd.2⟩

/-- Small relative distances in the domain give uniformly smaller
relative distances in the range, with a scale depending only on the
dilatation bound. -/
theorem exists_relative_distance_bound (hk : 1 ≤ K) :
    ∃ δ ∈ Ioc (0 : ℝ) 1, ∀ e : ℂ ≃ₜ ℂ, IsRingQuasiconformal K e →
      ∀ a b z, dist z a ≤ δ * dist b a → dist (e z) (e a) ≤ dist (e b) (e a) / 2 := by
  have hu := MLC.Uz.planeUnif
  have hr := MLC.extRiemann (MLC.Unif.riemannMapping hu MLC.schoenflies)
  obtain ⟨δ, hδ, hδ', h⟩ := MLC.QcCompo.qSmall_of_bound
    (MLC.RingD.ringQc_of_unif hu) hu hr hk
  refine ⟨δ, ⟨hδ, hδ'⟩, ?_⟩
  intro e he a b z
  simp only [dist_eq_norm]
  exact h e he.2 a b z

/-- Bers–Royden's distortion bound for a plane motion on a disc.
The distortion tends to one at the base parameter. -/
theorem IsPlaneMotion.isRingQuasiconformal {H : ℂ → ℂ ≃ₜ ℂ} {c b : ℂ} {r : ℝ}
    (h : IsPlaneMotion (ball c r) c H) (hb : b ∈ ball c r) :
    IsRingQuasiconformal ((1 + dist b c / r) / (1 - dist b c / r)) (H b) := by
  have hr : 0 < r := by simpa only [mem_ball, dist_self] using h.mem
  have hr' : (r : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hr.ne'
  let s := (b - c) / (r : ℂ)
  have he : dist b c / r = ‖s‖ := by
    simp only [s, dist_eq_norm, norm_div, Complex.norm_real, Real.norm_of_nonneg hr.le]
  have hs : ‖s‖ < 1 := by rw [← he, div_lt_one hr]; exact mem_ball.mp hb
  rw [he]
  let a (w : ℂ) := c + (r : ℂ) * w
  have ha : MapsTo a (ball 0 1) (ball c r) := by
    intro w hw
    rw [mem_ball, dist_eq_norm]
    unfold a
    rw [add_sub_cancel_left, norm_mul, Complex.norm_real, Real.norm_of_nonneg hr.le]
    exact mul_lt_of_lt_one_right hr (mem_ball_zero_iff.mp hw)
  have h₀ : a 0 = c := by simp [a]
  have h₁ : a s = b := by simp only [s, a, mul_div_cancel₀ _ hr', add_sub_cancel]
  refine ⟨(one_le_div (sub_pos.mpr hs)).mpr (by linarith [norm_nonneg s]), ?_⟩
  apply MLC.BersR.motion_qc plane_schottky (m := fun w z ↦ H (a w) z) _ _ hs (H b)
  · intro z
    rw [h₁]
  · refine ⟨fun z _ ↦ ?_, fun z _ ↦ (h.holomorphic z).comp ?_ ha,
      fun w _ ↦ (H (a w)).injective.injOn⟩
    · rw [h₀, h.base]
    · unfold a
      fun_prop
  · exact fun w _ ↦ (H (a w)).surjective


/-- The constant plane motion gives dilatation one for the identity. -/
theorem IsRingQuasiconformal.refl : IsRingQuasiconformal 1 (Homeomorph.refl ℂ) := by
  have hm : IsPlaneMotion (ball 0 1) 0 (fun _ ↦ Homeomorph.refl ℂ) :=
    ⟨mem_ball_self one_pos, fun _ ↦ rfl, fun _ ↦ differentiableOn_const _,
      continuous_snd.continuousOn, continuous_snd.continuousOn⟩
  simpa using hm.isRingQuasiconformal hm.mem

end TopologyByExample
