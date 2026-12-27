/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceMinimal.Triangles
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.UnitInterval

/-!
# Constructing polygonal crossings in general position

Start with a continuous crossing in an open set. A polygonal
approximation can be put in general position by a simultaneous
perturbation, and any crossing of its edges admits a shortcut.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.SurfaceMinimal

noncomputable section

/-!
## Clipping a crossing to its walls

Stop at the first visit to the right wall, and discard everything before
the last preceding visit to the left wall.
-/

section

variable {a b s t : ℝ} {f : ℝ → ℝ}

private theorem level_compact (hf : ContinuousOn f (Icc a b)) (s : ℝ) :
    IsCompact (Icc a b ∩ f ⁻¹' {s}) :=
  isCompact_Icc.of_isClosed_subset
    (hf.preimage_isClosed_of_isClosed isClosed_Icc isClosed_singleton) inter_subset_left

theorem clipped (hab : a ≤ b) (hf : ContinuousOn f (Icc a b))
    (ha : f a ≤ s) (hst : s < t) (hb : t ≤ f b) :
    ∃ l r : ℝ, l ≤ r ∧ Icc l r ⊆ Icc a b ∧ f l = s ∧ f r = t ∧ MapsTo f (Icc l r) (Icc s t) := by
  obtain ⟨x, hx, he⟩ := intermediate_value_Icc hab hf (show t ∈ _ from ⟨ha.trans hst.le, hb⟩)
  obtain ⟨r, ⟨⟨har, hrb⟩, hr⟩, hmin⟩ :=
    (level_compact hf t).exists_isLeast ⟨x, hx, he⟩
  change f r = t at hr
  have hfr := hf.mono (Icc_subset_Icc le_rfl hrb)
  obtain ⟨y, hy, he'⟩ := intermediate_value_Icc har hfr (show s ∈ _ from ⟨ha, hr ▸ hst.le⟩)
  obtain ⟨l, ⟨⟨hal, hlr⟩, hl⟩, hmax⟩ :=
    (level_compact hfr s).exists_isGreatest ⟨y, hy, he'⟩
  change f l = s at hl
  refine ⟨l, r, hlr, Icc_subset_Icc hal hrb, hl, hr, ?_⟩
  rintro z ⟨hlz, hzr⟩
  have haz := hal.trans hlz
  constructor
  · by_contra! hz
    obtain ⟨w, hw, hw'⟩ := intermediate_value_Icc hzr
      (hfr.mono (Icc_subset_Icc haz le_rfl)) (show s ∈ _ from ⟨hz.le, hr ▸ hst.le⟩)
    have hwz : w ≤ z := (hmax ⟨⟨haz.trans hw.1, hw.2⟩, hw'⟩).trans hlz
    exact hz.ne ((hw.1.antisymm hwz) ▸ hw')
  by_contra! hz
  obtain ⟨w, hw, hw'⟩ := intermediate_value_Icc haz
    (hfr.mono (Icc_subset_Icc le_rfl hzr)) (show t ∈ _ from ⟨ha.trans hst.le, hz.le⟩)
  have hzw : z ≤ w := hzr.trans (hmin ⟨⟨hw.1, hw.2.trans (hzr.trans hrb)⟩, hw'⟩)
  exact hz.ne' ((hw.2.antisymm hzw) ▸ hw')

end

/-!
## Polygonal approximation between walls

Subdivide a clipped path so consecutive points lie in common small
neighbourhoods whose chords stay in the prescribed open set.
-/

section

theorem route_of_path {a b s t d u : ℝ} {O : Set Plane} (hO : IsOpen O)
    (hab : a ≤ b) (γ : ℝ → Plane) (hc : ContinuousOn γ (Icc a b))
    (ha : (γ a).1 ≤ s) (hst : s < t) (hb : t ≤ (γ b).1)
    (hy : ∀ z ∈ Icc a b, (γ z).2 ∈ Ioo d u) (ho : MapsTo γ (Icc a b) O) :
    ∃ N P, Route s t d u O P N := by
  obtain ⟨l, r, hlr, hsub, hl, hr, hst'⟩ := clipped hab hc.fst ha hst hb
  let g : Icc l r → Plane := fun z ↦ γ z
  have hg : Continuous g := continuousOn_iff_continuous_domRestrict.mp (hc.mono hsub)
  choose V hV hm hs using fun x : Icc l r ↦ small_strokes hO (g x) (ho (hsub x.property))
  obtain ⟨v, h₀, hv, ⟨N, hN⟩, hp⟩ := exists_monotone_Icc_subset_open_cover_Icc hlr
    (c := fun x ↦ g ⁻¹' V x) (fun x ↦ (hV x).preimage hg)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  refine ⟨N, g ∘ v, ?_, ?_, ?_, ?_⟩
  · simpa only [Function.comp_apply, g, h₀] using hl
  · simpa only [Function.comp_apply, g, hN N le_rfl] using hr
  · exact fun i _ ↦ ⟨hst' (v i).property, hy _ (hsub (v i).property)⟩
  intro i _
  obtain ⟨x, hx⟩ := hp i
  have e := hv (Nat.le_succ i)
  exact hs x _ (hx (left_mem_Icc.mpr e)) _ (hx (right_mem_Icc.mpr e))

end

/-!
## General position by motion towards a parabola

Along a linear motion of three vertices the determinant is a quadratic.
If three distinct target vertices lie on a parabola then the determinant
is nonzero for all small positive parameters.
-/

section

private theorem quadratic {a b c : ℝ} (he : a + b + c ≠ 0) :
    ∀ᶠ r in 𝓝[>] (0 : ℝ), a + r * (b + r * c) ≠ 0 := by
  by_cases ha : a = 0
  · rw [ha, zero_add] at he
    simp only [ha, zero_add]
    have hr : ∀ᶠ r in 𝓝[>] (0 : ℝ), 0 < r := self_mem_nhdsWithin
    by_cases hb : b = 0
    · rw [hb, zero_add] at he
      filter_upwards [hr] with r h
      rw [hb, zero_add]
      exact mul_ne_zero h.ne' (mul_ne_zero h.ne' he)
    have hc : Continuous fun r : ℝ ↦ b + r * c := by fun_prop
    have he' : ∀ᶠ r in 𝓝[>] (0 : ℝ), b + r * c ≠ 0 :=
      hc.continuousWithinAt.eventually_ne (by simpa using hb)
    filter_upwards [hr, he'] with r h h'
    exact mul_ne_zero h.ne' h'
  have hc : Continuous fun r : ℝ ↦ a + r * (b + r * c) := by fun_prop
  exact hc.continuousWithinAt.eventually_ne (by simpa using ha)

private theorem motion {a b c p q w : Plane} (h : turn p q w ≠ 0) :
    ∀ᶠ r in 𝓝[>] (0 : ℝ), turn (mix a p r) (mix b q r) (mix c w r) ≠ 0 := by
  let A := turn a b c
  let C := turn (p - a) (q - b) (w - c)
  let B := turn p q w - A - C
  filter_upwards [quadratic (a := A) (b := B) (c := C)
    (by convert h using 1; unfold B; ring)] with r hr
  convert hr using 1
  simp only [A, B, C, turn, mix, Prod.fst_sub, Prod.snd_sub]
  ring

/-- Reference configuration in general position. -/
def parabola (s v : ℝ) (i : ℕ) : Plane := (s + v * i, (i : ℝ) ^ 2)

theorem parabola_general (s : ℝ) {v : ℝ} (hv : v ≠ 0) (N : ℕ) : General (parabola s v) N := by
  intro i _ j _ k _ hij hjk hik
  have e : turn (parabola s v i) (parabola s v j) (parabola s v k) =
      v * ((j : ℝ) - i) * ((k : ℝ) - i) * ((k : ℝ) - j) := by
    simp only [turn, parabola]
    ring
  rw [e]
  exact mul_ne_zero (mul_ne_zero (mul_ne_zero hv
    (sub_ne_zero.mpr (by exact_mod_cast hij.symm)))
    (sub_ne_zero.mpr (by exact_mod_cast hik.symm))) (sub_ne_zero.mpr (by exact_mod_cast hjk.symm))

theorem eventually_range {N : ℕ} {p : ℕ → ℝ → Prop}
    (h : ∀ i ≤ N, ∀ᶠ r in 𝓝[>] (0 : ℝ), p i r) :
    ∀ᶠ r in 𝓝[>] (0 : ℝ), ∀ i ≤ N, p i r :=
  (eventually_all_finite (finite_Iic N)).mpr h

theorem eventually_general {Q : ℕ → Plane} {N : ℕ} (P : ℕ → Plane) (hg : General Q N) :
    ∀ᶠ r in 𝓝[>] (0 : ℝ), General (fun i ↦ mix (P i) (Q i) r) N := by
  unfold General
  apply eventually_range
  intro i hi
  apply eventually_range
  intro j hj
  apply eventually_range
  intro k hk
  apply eventually_all.mpr
  intro hij
  apply eventually_all.mpr
  intro hjk
  apply eventually_all.mpr
  intro hik
  exact motion (hg i hi j hj k hk hij hjk hik)

end

/-!
## Perturbing the vertices of a route

The parabola has the required wall coordinates and strictly increases
in the horizontal direction. A short motion towards it puts all internal
vertices strictly between the walls and ensures general position.
-/

section

variable {s t d u : ℝ} {O : Set Plane} {P : ℕ → Plane} {N : ℕ}

theorem Route.positive (h : Route s t d u O P N) (hst : s < t) : 0 < N := by
  by_contra! e
  have f := h.finish
  rw [Nat.eq_zero_of_le_zero e, h.start] at f
  exact hst.ne f

private theorem Route.stable (h : Route s t d u O P N) (hO : IsOpen O) (Q : ℕ → Plane) :
    ∀ᶠ r in 𝓝[>] (0 : ℝ), ∀ i ≤ N,
      (mix (P i) (Q i) r).2 ∈ Ioo d u ∧
      (i < N → stroke (mix (P i) (Q i) r) (mix (P (i+1)) (Q (i+1)) r) ⊆ O) := by
  apply eventually_range
  intro i hi
  have hc := continuous_mix (P i) (Q i)
  apply Eventually.and
  · exact hc.snd.continuousWithinAt (isOpen_Ioo.mem_nhds (by simpa using (h.slab i hi).2))
  apply eventually_all.mpr
  intro hi'
  exact (hc.prodMk (continuous_mix _ _)).continuousWithinAt.eventually
    (stable_stroke hO (by simpa using h.edge i hi'))

theorem Route.perturb (h : Route s t d u O P N) (hst : s < t) (hO : IsOpen O) :
    ∃ R : ℕ → Plane, Route s t d u O R N ∧ General R N ∧
      (∀ i ≤ N, 0 < i → s < (R i).1) ∧ (∀ i < N, (R i).1 < t) := by
  have hn : 0 < (N : ℝ) := by exact_mod_cast h.positive hst
  let v := (t - s) / N
  have hv : 0 < v := div_pos (sub_pos.mpr hst) hn
  let Q := parabola s v
  have h₀ : (Q 0).1 = s := by simp [Q, parabola]
  have hN : (Q N).1 = t := by simp [Q, parabola, v, div_mul_cancel₀ _ hn.ne']
  have hm : StrictMono fun i ↦ (Q i).1 := by
    intro i j hij
    exact add_lt_add_right (mul_lt_mul_of_pos_left (Nat.cast_lt.mpr hij) hv) _
  obtain ⟨r, ⟨h₁, h₂⟩, hr⟩ := (((h.stable hO Q).and
    (eventually_general P (parabola_general s hv.ne' N))).and (Ioo_mem_nhdsGT zero_lt_one)).exists
  let R (i : ℕ) := mix (P i) (Q i) r
  have hx : ∀ i ≤ N, (R i).1 ∈ Icc s t := by
    intro i hi
    have e : (Q i).1 ∈ Icc s t :=
      ⟨h₀ ▸ hm.monotone (Nat.zero_le i), hN ▸ hm.monotone hi⟩
    exact mix_icc (h.slab i hi).1 e (Ioo_subset_Icc_self hr)
  refine ⟨R, ⟨?_, ?_, fun i hi ↦ ⟨hx i hi, (h₁ i hi).1⟩,
    fun i hi ↦ (h₁ i hi.le).2 hi⟩, h₂, ?_, ?_⟩
  · simp only [R, mix, h.start, h₀]
    ring
  · simp only [R, mix, h.finish, hN]
    ring
  · intro i hi hp
    have hi' : s < (Q i).1 := h₀ ▸ hm hp
    simp only [R, mix]
    linarith only [mul_le_mul_of_nonneg_left (h.slab i hi).1.1 (sub_nonneg.mpr hr.2.le),
      mul_lt_mul_of_pos_left hi' hr.1]
  intro i hi
  have hi' : (Q i).1 < t := hN ▸ hm hi
  simp only [R, mix]
  linarith only [mul_le_mul_of_nonneg_left (h.slab i hi.le).1.2 (sub_nonneg.mpr hr.2.le),
    mul_lt_mul_of_pos_left hi' hr.1]

end

/-!
## Shortcutting polygonal crossings

A transverse self-intersection permits the removal of at least one
vertex without changing the prescribed open set.
-/

section

variable {s t d u : ℝ} {O : Set Plane} {P : ℕ → Plane} {N i j : ℕ}

private theorem Route.cut (h : Route s t d u O P N)
    (hij : i ≤ j) (hj : j < N) (hc : Cross (P i) (P (i + 1)) (P j) (P (j + 1))) :
    ∃ M < N, ∃ Q, Route s t d u O Q M := by
  have he : i ≠ j := by rintro rfl; simp [Cross, Split] at hc
  have he' : i + 1 ≠ j := by rintro rfl; simp [Cross, Split] at hc
  obtain ⟨a, ha, b, hb, hab⟩ := hc.meet
  let y := mix (P i) (P (i + 1)) a
  have hy : y ∈ SurfaceMinimal.slab s t d u :=
    mix_slab (h.slab i (by omega)) (h.slab (i + 1) (by omega)) (Ioo_subset_Icc_self ha)
  have ha' : stroke (P i) y ⊆ O :=
    (prefix_stroke (Ioo_subset_Icc_self ha)).trans (h.edge i (by omega))
  have hb' : stroke y (P (j + 1)) ⊆ O := by
    rw [show y = _ from hab]
    exact (suffix_stroke (Ioo_subset_Icc_self hb)).trans (h.edge j hj)
  let p := j - (i + 1)
  let M := N - p
  let Q k := if k ≤ i then P k else if k = i + 1 then y else P (k+p)
  have h₁ : ∀ k ≤ i, Q k = P k := fun k hk ↦ ite_eq_left hk
  have h₂ : Q (i + 1) = y := by simp [Q]
  have h₃ : ∀ k, i + 1 < k → Q k = P (k+p) := by
    intro k hk
    simp only [Q, ite_eq_right (show ¬k ≤ i by omega), ite_eq_right hk.ne']
  refine ⟨M, by omega, Q, ?_, ?_, ?_, ?_⟩
  · rw [h₁ _ (Nat.zero_le _), h.start]
  · rw [h₃ _ (by omega), show M + p = N by omega, h.finish]
  · intro k hk
    by_cases hki : k ≤ i
    · rw [h₁ _ hki]
      exact h.slab _ (by omega)
    rcases (show i+1 ≤ k by omega).eq_or_lt with rfl | hki'
    · rw [h₂]
      exact hy
    rw [h₃ _ hki']
    exact h.slab _ (by omega)
  intro k hk
  rcases lt_trichotomy k i with hki | rfl | hki
  · rw [h₁ _ hki.le, h₁ _ hki]
    exact h.edge _ (by omega)
  · rw [h₁ _ le_rfl, h₂]
    exact ha'
  rcases (show i+1 ≤ k by omega).eq_or_lt with rfl | hki'
  · rw [h₂, h₃ _ (by omega), show i+1+1+p = j+1 by omega]
    exact hb'
  rw [h₃ _ hki', h₃ _ (by omega), show k+1+p = k+p+1 by omega]
  exact h.edge _ (by omega)

theorem Route.simple (h : Route s t d u O P N)
    (hm : ∀ M < N, ∀ Q, ¬Route s t d u O Q M) (i : ℕ) (hi : i < N) :
    Clear P N i (i + 1) := by
  intro j hj hc
  have he : ∃ M < N, ∃ Q, Route s t d u O Q M := by
    rcases le_total i j with he | he
    · exact h.cut he hj hc
    exact h.cut he hi hc.symm
  obtain ⟨M, hM, Q, hQ⟩ := he
  exact hm M hM Q hQ

end

end
end TopologyByExample.SurfaceMinimal
