/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPlane.Frames
public import TopologyByExample.Spaces.CarpetPlane.Germs
public import TopologyByExample.Spaces.CarpetPlane.Radial
import Mathlib.Tactic.Linarith

/-!
# Elementary germs of radial maps

Off the two diagonals a radius is given by a single signed coordinate. On such
a sector, first scale the transverse coordinate and then change the axial coordinate.
The transverse factor can be extended by positive values away from the germ.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetPlane

open Metric

private theorem transport {f g : P → P} {e : P ≃ₜ P} {x : P} (he : Generated e)
    (h : ∀ z, g (e z) = e (f z)) (hg : SimpleAt g (e x)) : SimpleAt f x := by
  have h₁ : SimpleAt e x := ⟨e, he, EventuallyEq.rfl⟩
  have h₂ : SimpleAt e.symm ((g ∘ e) x) := ⟨e.symm, he.symm, EventuallyEq.rfl⟩
  have ht : e.symm ∘ (g ∘ e) = f := funext fun z ↦ by simp [h]
  exact ht ▸ h₂.comp (hg.comp h₁)

private theorem positive_extension {a : ℝ} {f : ℝ → ℝ} (hf : Continuous f)
    (ha : 0 < a) (hp : 0 < f a) :
    ∃ w : ℝ → ℝ, Continuous w ∧ (∀ t, 0 < w t) ∧ ∀ᶠ t in 𝓝 a, w t = f t / t := by
  let u (t : ℝ) := max t (a / 2)
  have hu : Continuous u := continuous_id.max continuous_const
  have hd : Continuous (fun t ↦ f (u t) / u t) :=
    (hf.comp hu).div hu fun t ↦ ((half_pos ha).trans_le (le_max_right t _)).ne'
  let b := (f a / a) / 2
  have hb : 0 < b := half_pos (div_pos hp ha)
  refine ⟨fun t ↦ max (f (u t) / u t) b, hd.max continuous_const,
    fun _ ↦ hb.trans_le (le_max_right _ _), ?_⟩
  have h₀ : b < f (u a) / u a := by
    simp only [u, max_eq_left (half_lt_self ha).le]
    exact half_lt_self (div_pos hp ha)
  filter_upwards [lt_mem_nhds (half_lt_self ha), (isOpen_lt continuous_const hd).mem_nhds h₀]
    with t ht ht'
  exact (max_eq_left (le_of_lt ht')).trans (by rw [show u t = t from max_eq_left ht.le])

variable {h : ℝ ≃ₜ ℝ} {x c : P}

private theorem right_sector (hh : Generated (axis h)) (hx : |x.2| < x.1)
    (hp : 0 < h (dist x 0)) : SimpleAt (radial 0 h) x := by
  have key (z : P) (hz : |z.2| < z.1) : dist z 0 = z.1 := by
    rw [dist_eq_max]
    simp only [Prod.fst_zero, Prod.snd_zero, sub_zero,
      abs_of_pos ((abs_nonneg z.2).trans_lt hz), max_eq_left hz.le]
  rw [key _ hx] at hp
  obtain ⟨w, hw, hp', hw'⟩ := positive_extension h.continuous
    ((abs_nonneg _).trans_lt hx) hp
  refine ⟨(stretch hw hp').trans (axis h), (Generated.vertical
    (stretch_vertical hw hp')).trans hh, ?_⟩
  filter_upwards [(isOpen_lt continuous_snd.abs continuous_fst).mem_nhds hx,
    (continuous_fst.tendsto x).eventually hw'] with z hz hz'
  change |z.2| < z.1 at hz
  change w z.1 = h z.1 / z.1 at hz'
  rw [radial, key z hz, zero_add, sub_zero]
  apply Prod.ext
  · exact div_mul_cancel₀ _ ((abs_nonneg _).trans_lt hz).ne'
  · change (h z.1 / z.1) * z.2 = z.2 * w z.1
    rw [hz', mul_comm]

private def reverseAxes : P ≃ₜ P where
  toFun z := -z
  invFun z := -z
  left_inv := neg_neg
  right_inv := neg_neg

private theorem horizontal_sector (hh : Generated (axis h)) (hx : |x.2| < |x.1|)
    (hp : 0 < h (dist x 0)) : SimpleAt (radial 0 h) x := by
  rcases le_total 0 x.1 with h₁ | h₁
  · rw [abs_of_nonneg h₁] at hx
    exact right_sector hh hx hp
  rw [abs_of_nonpos h₁] at hx
  have he : Isometry reverseAxes := Isometry.of_dist_eq fun a b ↦ dist_neg_neg a b
  have hn (z : P) : dist (reverseAxes z) 0 = dist z 0 := by
    change dist (-z) 0 = _
    simp
  refine transport (g := radial 0 h) (.rigid he) ?_ (right_sector hh ?_ ?_)
  · intro z
    rw [radial, hn, radial]
    simp [reverseAxes]
  · change |-x.2| < -x.1
    rwa [abs_neg]
  · rwa [hn]

private theorem sector (hh : Generated (axis h)) (hx : |x.2| ≠ |x.1|)
    (hp : 0 < h (dist x 0)) : SimpleAt (radial 0 h) x := by
  rcases hx.lt_or_gt with hn | hn
  · exact horizontal_sector hh hn hp
  have hdist (z : P) : dist (exchange z) 0 = dist z 0 := exchange_isometry.dist_eq z 0
  refine transport (g := radial 0 h) generated_exchange ?_ (horizontal_sector hh hn ?_)
  · intro z
    rw [radial, hdist, radial, zero_add, zero_add, sub_zero, sub_zero]
    rfl
  · rwa [hdist]

private theorem off_diagonal (U : Set P) (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ x ∈ U, |x.2| ≠ |x.1| := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨ε, hε, he⟩ := Metric.mem_nhds_iff.mp (hu.mem_nhds hx)
  by_cases h : |x.2| = |x.1|
  · rcases le_total 0 x.1 with h' | h'
    · refine ⟨(x.1 + ε / 2, x.2), he ?_, ?_⟩
      · rw [mem_ball, dist_eq_max]
        simp [abs_of_pos (half_pos hε), half_lt_self hε, hε]
      · exact ne_of_lt (by linarith [le_abs_self (x.1 + ε / 2), abs_of_nonneg h'])
    · refine ⟨(x.1 - ε / 2, x.2), he ?_, ?_⟩
      · rw [mem_ball, dist_eq_max]
        simp [abs_of_pos (half_pos hε), half_lt_self hε, hε]
      · exact ne_of_lt (by linarith [neg_le_abs (x.1 - ε / 2), abs_of_nonpos h'])
  · exact ⟨x, hx, h⟩

/-- A radial change is elementary on a dense open set wherever the new radius is
positive away from the centre. -/
theorem radial_regularOn {S : Set P} (hh : Generated (axis h))
    (hp : ∀ x ∈ S, x ≠ c → 0 < h (dist x c)) : RegularOn (radial c h) S := by
  intro U hu hn hs
  obtain ⟨z, hz, hz'⟩ := off_diagonal _ (hu.preimage (shift c).continuous)
    (hn.preimage (shift c).surjective)
  have h₀ : z ≠ 0 := by
    rintro rfl
    exact hz' rfl
  have hd (x : P) : dist ((shift c) x) c = dist x 0 := by
    simpa [shift] using (shift_isometry c).dist_eq x 0
  have hne : shift c z ≠ c := dist_ne_zero.mp (by rw [hd]; exact dist_ne_zero.mpr h₀)
  have hv := hp _ (hs hz) hne
  rw [hd] at hv
  refine ⟨shift c z, hz, transport (g := radial 0 h) (.rigid
    (isometry_inverse (shift_isometry c))) ?_ ?_⟩
  · intro y
    change radial 0 h (y - c) = radial c h y - c
    rw [radial, radial, dist_eq_norm, sub_zero, ← dist_eq_norm,
      zero_add, add_sub_cancel_left]
  · rw [(shift c).symm_apply_apply]
    exact sector hh hz' hv

end TopologyByExample.CarpetPlane
