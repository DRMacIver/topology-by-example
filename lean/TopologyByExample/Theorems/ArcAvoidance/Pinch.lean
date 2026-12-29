/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcAvoidance.Plateau
public import TopologyByExample.Theorems.FixedPointSupportedSpace
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A localized monotone compression in one coordinate

Truncate the final displacement by a cone of slope one outside the
working compactum. Along every horizontal line the resulting map
remains nondecreasing. All intermediate maps are strictly increasing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric

namespace TopologyByExample.FixedPointIndex.ArcAvoidance
open scoped unitInterval

local notation "V" => ℝ × ℝ × ℝ

variable {Q : Set V} {δ : ℝ} {f : ℝ → ℝ}

/-- Truncation by the distance to a prescribed compact set. -/
def bound (Q : Set V) (δ : ℝ) (f : ℝ → ℝ) (p : ℝ × ℝ) (s : ℝ) : ℝ :=
  min (f s) (s + max 0 (δ - infDist (s, p) Q))

private theorem bound_mono (Q : Set V) (δ : ℝ) (hf : Monotone f) (p : ℝ × ℝ) :
    Monotone (bound Q δ f p) := by
  intro x y h
  have hd := infDist_le_infDist_add_dist (s := Q) (x := (y, p)) (y := (x, p))
  rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, Real.dist_eq,
    abs_of_nonneg (sub_nonneg.mpr h)] at hd
  refine min_le_min (hf h) ?_
  rw [← max_add_add_left, ← max_add_add_left]
  exact max_le_max (by linarith) (by linarith)

private theorem bound_control (Q : Set V)
    (hd : ∀ x, x ≤ f x ∧ f x ≤ x + δ) (p : ℝ × ℝ) (s : ℝ) :
    s ≤ bound Q δ f p s ∧ bound Q δ f p s ≤ s + δ :=
  ⟨le_min (hd s).1 (le_add_of_nonneg_right (le_max_left _ _)),
    (min_le_left _ _).trans (hd s).2⟩

private theorem bound_continuous (Q : Set V) (δ : ℝ) (hf : Continuous f) :
    Continuous fun x : V ↦ bound Q δ f x.2 x.1 :=
  (hf.comp continuous_fst).min (continuous_fst.add
    (continuous_const.max (continuous_const.sub (continuous_infDist_pt Q))))

/-- Localized interpolation of the first coordinate. -/
def pinch (Q : Set V) (δ : ℝ) (f : ℝ → ℝ) (t : ℝ) (x : V) : V :=
  (approach t (bound Q δ f x.2) x.1, x.2)

theorem pinch_continuous (Q : Set V) (δ : ℝ) (hf : Continuous f) :
    Continuous fun p : ℝ × V ↦ pinch Q δ f p.1 p.2 := by
  have h := (bound_continuous Q δ hf).comp (continuous_snd (X := ℝ) (Y := V))
  exact ((((continuous_const (y := (1 : ℝ))).sub continuous_fst).mul continuous_snd.fst).add
    (continuous_fst.mul h)).prodMk continuous_snd.snd

theorem pinch_end (hd : ∀ x, x ≤ f x ∧ f x ≤ x + δ) {x : V} (hx : x ∈ Q) :
    pinch Q δ f 1 x = (f x.1, x.2) := by
  have hh : infDist (x.1, x.2) Q = 0 := infDist_zero_of_mem hx
  have hδ : 0 ≤ δ := by linarith [(hd 0).1, (hd 0).2]
  simp only [pinch, approach, bound, hh, sub_zero, max_eq_right hδ, min_eq_left (hd _).2,
    sub_self, zero_mul, one_mul, zero_add]

theorem pinch_dist (Q : Set V) (hd : ∀ x, x ≤ f x ∧ f x ≤ x + δ)
    {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) (x : V) : dist (pinch Q δ f t x) x ≤ δ := by
  obtain ⟨hl, hu⟩ := approach_bounds (bound_control Q hd x.2) ht x.1
  rw [pinch, Prod.dist_eq, dist_self, max_eq_left dist_nonneg, Real.dist_eq,
    abs_of_nonneg (sub_nonneg.mpr hl)]
  linarith

private theorem pinch_bijective (Q : Set V) (hf : Continuous f) (hm : Monotone f)
    (hd : ∀ x, x ≤ f x ∧ f x ≤ x + δ) {t : ℝ} (ht : t ∈ Ico (0 : ℝ) 1) :
    Bijective (pinch Q δ f t) := by
  constructor
  · rintro ⟨x, p⟩ ⟨y, q⟩ h
    obtain rfl : p = q := congrArg Prod.snd h
    exact Prod.ext ((approach_strict (bound_mono Q δ hm p) ht).injective
      (congrArg Prod.fst h)) rfl
  · rintro ⟨y, p⟩
    have hc : Continuous (bound Q δ f p) :=
      (bound_continuous Q δ hf).comp (continuous_id.prodMk continuous_const)
    obtain ⟨x, hx⟩ := approach_surjective hc (bound_control Q hd p) (Ico_subset_Icc_self ht) y
    exact ⟨(x, p), Prod.ext hx rfl⟩

theorem pinch_motion (hq : Q.Nonempty) (hf : Continuous f) (hm : Monotone f)
    (hd : ∀ x, x ≤ f x ∧ f x ≤ x + δ) {t : ℝ} (ht : t ∈ Ico (0 : ℝ) 1) :
    ∃ H ∈ Isotopy.supportedIn (cthickening δ Q), (∀ s x, dist (H.map s x) x ≤ δ) ∧
      ∀ x, H.map 1 x = pinch Q δ f t x := by
  let F (s : I) := pinch Q δ f ((s : ℝ) * t)
  have hi (s : I) : (s : ℝ) * t ∈ Ico (0 : ℝ) 1 :=
    ⟨mul_nonneg s.property.1 ht.1, (mul_le_of_le_one_left ht.1 s.property.2).trans_lt ht.2⟩
  have hc : Continuous fun p : I × V ↦ F p.1 p.2 :=
    (pinch_continuous Q δ hf).comp
      (((continuous_subtypeVal.comp continuous_fst).mul continuous_const).prodMk continuous_snd)
  have h₀ (x) : F 0 x = x := by simp [F, pinch, approach]
  have hD (s : I) (x : V) := pinch_dist Q hd (Ico_subset_Icc_self (hi s)) x
  obtain ⟨H, he⟩ := Isotopy.exists_of_bounded F hc h₀
    (fun s ↦ pinch_bijective Q hf hm hd (hi s)) hD
  refine ⟨H, fun s x hx ↦ ?_, fun s x ↦ by rw [he]; exact hD s x, fun x ↦ ?_⟩
  · have hh : δ ≤ infDist x Q := by
      by_contra! h
      obtain ⟨z, hz, hz'⟩ := (infDist_lt_iff hq).mp h
      exact hx (mem_cthickening_of_dist_le _ z _ _ hz hz'.le)
    have hb : bound Q δ f x.2 x.1 = x.1 := by
      unfold bound
      rw [Prod.mk.eta, max_eq_left (sub_nonpos.mpr hh), add_zero, min_eq_right (hd _).1]
    rw [he]
    exact Prod.ext (show approach ((s : ℝ) * t) (bound Q δ f x.2) x.1 = x.1 by
      rw [approach, hb]; ring) rfl
  · rw [he]
    change pinch Q δ f (1 * t) x = _
    rw [one_mul]

end TopologyByExample.FixedPointIndex.ArcAvoidance
