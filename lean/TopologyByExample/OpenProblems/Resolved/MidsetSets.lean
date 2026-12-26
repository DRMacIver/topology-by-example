/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import Mathlib.Analysis.InnerProductSpace.l2Space
public import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Analysis.Real.Cardinality

/-!
# Sets in Hilbert space without two equidistant points

We study subsets `S` of the real Hilbert space `ℓ²` in which no two points have two equidistant
points and whose first three coordinates lie on the curve `(θ, θ², θ³)`. As no four points of
this curve are in a plane, a set of this kind with fewer than `𝔠` points can be extended by a point
that is equidistant from two given points of the set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Cardinal
open scoped InnerProductSpace

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.UniqueMidsets

/-! ### Sets of size less than the continuum -/

theorem exists_Ioo_notMem {a b : ℝ} (hab : a < b) {Z : Set ℝ} (hZ : #Z < 𝔠) :
    ∃ t ∈ Ioo a b, t ∉ Z := by
  by_contra! hall
  exact ((mk_Ioo_real hab).ge.trans (mk_le_mk_of_subset hall)).not_gt hZ

theorem mk_iUnion_lt {α ι : Type} {Z : ι → Set α} (hι : #ι < 𝔠)
    (hZ : ∀ i, (Z i).Finite) : #(⋃ i, Z i) < 𝔠 := by
  refine (mk_iUnion_le _).trans_lt ((mul_le_mul_right (ciSup_le' fun i ↦
    (hZ i).lt_aleph0.le) _).trans_lt ?_)
  exact mul_lt_of_lt aleph0_le_continuum hι aleph0_lt_continuum

theorem mk_union_lt {α : Type} {Y Z : Set α} (hY : #Y < 𝔠) (hZ : #Z < 𝔠) :
    #(Y ∪ Z : Set α) < 𝔠 :=
  (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum hY hZ)

/-! ### The Hilbert space -/

/-- The Hilbert space. -/
abbrev E : Type := lp (fun _ : ℕ ↦ ℝ) 2

theorem inner_single (i : ℕ) (a : ℝ) (n : E) : ⟪(lp.single 2 i a : E), n⟫_ℝ = a * n i := by
  rw [lp.inner_single_left]
  simp [mul_comm]

/-- The points of the four-dimensional part. -/
noncomputable def v (θ r : ℝ) : E :=
  lp.single 2 0 θ + lp.single 2 1 (θ ^ 2) + lp.single 2 2 (θ ^ 3) + lp.single 2 3 r

theorem inner_v (θ r : ℝ) (n : E) :
    ⟪v θ r, n⟫_ℝ = θ * n 0 + θ ^ 2 * n 1 + θ ^ 3 * n 2 + r * n 3 := by
  simp only [v, inner_add_left, inner_single]

theorem v_apply (θ r : ℝ) : v θ r 0 = θ ∧ v θ r 1 = θ ^ 2 ∧ v θ r 2 = θ ^ 3 ∧ v θ r 3 = r ∧
    ∀ i, v θ r (i + 4) = 0 := by
  refine ⟨?_, ?_, ?_, ?_, fun i ↦ ?_⟩ <;> simp [v]

theorem dist_eq_iff (z p q : E) :
    dist z p = dist z q ↔ ⟪z, p - q⟫_ℝ = (‖p‖ ^ 2 - ‖q‖ ^ 2) / 2 := by
  rw [dist_eq_norm, dist_eq_norm, ← sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _),
    norm_sub_sq_real, norm_sub_sq_real, inner_sub_right]
  constructor <;> intro h <;> linarith

/-! ### Good sets -/

variable {J : Type} (A : J → Set ℕ)

/-- The conditions on the points and pairs of points. -/
structure Pts (S : Set E) : Prop where
  irr : ∀ x ∈ S, Irrational (x 0)
  sq : ∀ x ∈ S, x 1 = x 0 ^ 2 ∧ x 2 = x 0 ^ 3
  inj₀ : ∀ x ∈ S, ∀ y ∈ S, x 0 = y 0 → x = y
  inj₃ : ∀ x ∈ S, ∀ y ∈ S, x 3 = y 3 → x = y
  supp : ∀ x ∈ S, ∃ j, {i | x (i + 4) ≠ 0} ⊆ A j

/-- No two points have two equidistant points. -/
def AtMostOne (S : Set E) : Prop := ∀ p ∈ S, ∀ q ∈ S, p ≠ q → ∀ x ∈ S, ∀ y ∈ S,
  dist x p = dist x q → dist y p = dist y q → x = y

/-- The two properties that the construction preserves. -/
def Good (S : Set E) : Prop := Pts A S ∧ AtMostOne S

variable {A}

/-- The hyperplanes that a new point has to avoid. -/
theorem Good.extend {S : Set E} (h : Good A S) {z : E} (hirr : Irrational (z 0))
    (hsq : z 1 = z 0 ^ 2 ∧ z 2 = z 0 ^ 3) (h0 : ∀ x ∈ S, x 0 ≠ z 0) (h3 : ∀ x ∈ S, x 3 ≠ z 3)
    (hsupp : ∃ j, {i | z (i + 4) ≠ 0} ⊆ A j)
    (havoid : ∀ p ∈ S, ∀ q ∈ S, p ≠ q → ∀ x ∈ S, ⟪z, p - q⟫_ℝ ≠ ⟪x, p - q⟫_ℝ) :
    Good A (insert z S) := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ?_⟩
  · rintro x (rfl | hx)
    exacts [hirr, h.1.irr x hx]
  · rintro x (rfl | hx)
    exacts [hsq, h.1.sq x hx]
  · rintro x (rfl | hx) y (rfl | hy) hxy
    exacts [rfl, (h0 y hy hxy.symm).elim, (h0 x hx hxy).elim, h.1.inj₀ x hx y hy hxy]
  · rintro x (rfl | hx) y (rfl | hy) hxy
    exacts [rfl, (h3 y hy hxy.symm).elim, (h3 x hx hxy).elim, h.1.inj₃ x hx y hy hxy]
  · rintro x (rfl | hx)
    exacts [hsupp, h.1.supp x hx]
  -- two points equidistant from the new point and an old one
  have key (q : E) (hq : q ∈ S) (hzq : z ≠ q) (x : E) (hx : x ∈ insert z S) (y : E)
      (hy : y ∈ insert z S) (hxz : dist x z = dist x q) (hyz : dist y z = dist y q) : x = y := by
    have hS (w : E) (hw : w ∈ insert z S) (h : dist w z = dist w q) : w ∈ S := by
      rcases hw with rfl | hw
      · rw [dist_self] at h
        exact (hzq (dist_eq_zero.mp h.symm)).elim
      · exact hw
    by_contra hne
    refine havoid x (hS x hx hxz) y (hS y hy hyz) hne q hq ?_
    have h1 := (dist_eq_iff x z q).mp hxz
    have h2 := (dist_eq_iff y z q).mp hyz
    rw [inner_sub_right] at h1 h2 ⊢
    rw [inner_sub_right, real_inner_comm x z, real_inner_comm y z, real_inner_comm x q,
      real_inner_comm y q]
    linarith
  rintro p (rfl | hp) q (rfl | hq) hpq x hx y hy hxp hyp
  · exact (hpq rfl).elim
  · exact key q hq hpq x hx y hy hxp hyp
  · exact key p hp hpq.symm x hx y hy hxp.symm hyp.symm
  · have hz (w : E) (hw : w ∈ S) (hwp : dist w p = dist w q) (hzp : dist z p = dist z q) :
        False := havoid p hp q hq hpq w hw
      (((dist_eq_iff _ _ _).mp hzp).trans ((dist_eq_iff _ _ _).mp hwp).symm)
    rcases hx with rfl | hx <;> rcases hy with rfl | hy
    · rfl
    · exact (hz y hy hyp hxp).elim
    · exact (hz x hx hxp hyp).elim
    · exact h.2 p hp q hq hpq x hx y hy hxp hyp

theorem good_iUnion (ι : Type) (F : ι → Set E) (hF : Directed (· ⊆ ·) F)
    (h : ∀ i, Good A (F i)) : Good A (⋃ i, F i) := by
  have h2 (x : E) (hx : x ∈ ⋃ i, F i) (y : E) (hy : y ∈ ⋃ i, F i) : ∃ i, x ∈ F i ∧ y ∈ F i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy
    obtain ⟨k, hik, hjk⟩ := hF i j
    exact ⟨k, hik hi, hjk hj⟩
  refine ⟨⟨fun x hx ↦ ?_, fun x hx ↦ ?_, fun x hx y hy ↦ ?_, fun x hx y hy ↦ ?_, fun x hx ↦ ?_⟩,
    fun p hp q hq hpq x hx y hy ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact (h i).1.irr x hi
  · obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact (h i).1.sq x hi
  · obtain ⟨i, hi, hj⟩ := h2 x hx y hy
    exact (h i).1.inj₀ x hi y hj
  · obtain ⟨i, hi, hj⟩ := h2 x hx y hy
    exact (h i).1.inj₃ x hi y hj
  · obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact (h i).1.supp x hi
  · obtain ⟨i, hpi, hqi⟩ := h2 p hp q hq
    obtain ⟨j, hxj, hyj⟩ := h2 x hx y hy
    obtain ⟨k, hik, hjk⟩ := hF i j
    exact (h k).2 p (hik hpi) q (hik hqi) hpq x (hjk hxj) y (hjk hyj)

theorem mk_triples {S : Set E} (hS : #S < 𝔠) : #(S × S × S) < 𝔠 := by
  simp only [mk_prod, lift_id]
  have h := mul_lt_of_lt aleph0_le_continuum hS hS
  exact mul_lt_of_lt aleph0_le_continuum hS h

/-! ### Points with a given pair of equidistant points -/

theorem finite_roots {a b c d : ℝ} (h : ¬ (a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0)) :
    {θ : ℝ | θ * a + θ ^ 2 * b + θ ^ 3 * c = d}.Finite := by
  let P : Polynomial ℝ := .C a * .X + .C b * .X ^ 2 + .C c * .X ^ 3 - .C d
  have hP : P ≠ 0 := by
    intro h0
    have hc (i : ℕ) : P.coeff i = 0 := by rw [h0, Polynomial.coeff_zero]
    refine h ⟨?_, ?_, ?_, ?_⟩
    · simpa [P, Polynomial.coeff_X, Polynomial.coeff_C, Polynomial.coeff_X_pow] using hc 1
    · simpa [P, Polynomial.coeff_X, Polynomial.coeff_C, Polynomial.coeff_X_pow] using hc 2
    · simpa [P, Polynomial.coeff_X, Polynomial.coeff_C, Polynomial.coeff_X_pow] using hc 3
    · simpa [P, Polynomial.coeff_X, Polynomial.coeff_C, Polynomial.coeff_X_pow] using hc 0
  refine P.roots.toFinset.finite_toSet.subset fun θ hθ ↦ ?_
  have hθ : θ * a + θ ^ 2 * b + θ ^ 3 * c = d := hθ
  simp only [Finset.mem_coe, Multiset.mem_toFinset, Polynomial.mem_roots hP, Polynomial.IsRoot.def]
  simp only [P, Polynomial.eval_sub, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C,
    Polynomial.eval_X, Polynomial.eval_pow]
  linarith

/-- Two parallel chords of the curve `(θ, θ², θ³)` are equal. -/
theorem chords {a b c d l : ℝ} (hab : a ≠ b) (h1 : a - b = l * (c - d))
    (h2 : a ^ 2 - b ^ 2 = l * (c ^ 2 - d ^ 2)) (h3 : a ^ 3 - b ^ 3 = l * (c ^ 3 - d ^ 3)) :
    (a = c ∧ b = d) ∨ (a = d ∧ b = c) := by
  have hab' : a - b ≠ 0 := sub_ne_zero.mpr hab
  have hs : a + b = c + d := mul_left_cancel₀ hab' (by linear_combination h2 - (c + d) * h1)
  have hp : a ^ 2 + a * b + b ^ 2 = c ^ 2 + c * d + d ^ 2 :=
    mul_left_cancel₀ hab' (by linear_combination h3 - (c ^ 2 + c * d + d ^ 2) * h1)
  have hm : (a - c) * (a - d) = 0 := by
    have hb : b = c + d - a := by linarith
    rw [hb] at hp
    linear_combination hp
  rcases mul_eq_zero.mp hm with h | h
  · exact .inl ⟨by linarith, by linarith⟩
  · exact .inr ⟨by linarith, by linarith⟩

theorem exists_midset_point {S : Set E} (h : Good A S) (hS : #S < 𝔠) [Nonempty J] {p q : E}
    (hp : p ∈ S) (hq : q ∈ S) (hpq : p ≠ q) :
    ∃ z, Good A (insert z S) ∧ dist z p = dist z q := by
  by_cases hex : ∃ x ∈ S, dist x p = dist x q
  · obtain ⟨x, hx, hxp⟩ := hex
    exact ⟨x, by rwa [insert_eq_of_mem hx], hxp⟩
  push Not at hex
  set n := p - q with hn
  let c : ℝ := (‖p‖ ^ 2 - ‖q‖ ^ 2) / 2
  have hn3 : n 3 ≠ 0 := sub_ne_zero.mpr fun h3 ↦ hpq (h.1.inj₃ p hp q hq h3)
  have hn0 : n 0 ≠ 0 := sub_ne_zero.mpr fun h0 ↦ hpq (h.1.inj₀ p hp q hq h0)
  let r (θ : ℝ) : ℝ := (c - (θ * n 0 + θ ^ 2 * n 1 + θ ^ 3 * n 2)) / n 3
  have hr (θ : ℝ) : θ * n 0 + θ ^ 2 * n 1 + θ ^ 3 * n 2 + r θ * n 3 = c := by
    simp only [r]
    field_simp
    ring
  -- the excluded parameters
  have h1 : #(⋃ x : S, {θ : ℝ | θ = x.val 0} : Set ℝ) < 𝔠 := mk_iUnion_lt hS fun x ↦
    (finite_singleton (x.val 0)).subset fun θ hθ ↦ hθ
  have h2 : #(⋃ x : S, {θ : ℝ | θ * n 0 + θ ^ 2 * n 1 + θ ^ 3 * n 2 = c - x.val 3 * n 3} : Set ℝ) <
      𝔠 := mk_iUnion_lt hS fun x ↦ finite_roots fun h ↦ hn0 h.1
  have h3 : #(⋃ i : S × S × S, {θ : ℝ | i.1.val ≠ i.2.1.val ∧
      ⟪v θ (r θ), i.1.val - i.2.1.val⟫_ℝ = ⟪i.2.2.val, i.1.val - i.2.1.val⟫_ℝ} : Set ℝ) < 𝔠 := by
    refine mk_iUnion_lt (mk_triples hS) fun ⟨⟨p', hp'⟩, ⟨q', hq'⟩, ⟨x, hx⟩⟩ ↦ ?_
    by_cases hpq' : p' = q'
    · exact finite_empty.subset fun θ hθ ↦ hθ.1 hpq'
    set n' := p' - q' with hn'
    let l : ℝ := n' 3 / n 3
    have hl : l * n 3 = n' 3 := div_mul_cancel₀ _ hn3
    refine (finite_roots (a := n' 0 - l * n 0) (b := n' 1 - l * n 1) (c := n' 2 - l * n 2)
      (d := ⟪x, n'⟫_ℝ - l * c) ?_).subset fun θ hθ ↦ ?_
    swap
    · have h' : ⟪v θ (r θ), n'⟫_ℝ = ⟪x, n'⟫_ℝ := hθ.2
      rw [inner_v] at h'
      change θ * (n' 0 - l * n 0) + θ ^ 2 * (n' 1 - l * n 1) + θ ^ 3 * (n' 2 - l * n 2) = _
      linear_combination h' - l * hr θ + r θ * hl
    rintro ⟨e0, e1, e2, e3⟩
    have hsub (a b : E) (i : ℕ) : (a - b) i = a i - b i := rfl
    simp only [hn', hn, hsub, (h.1.sq _ hp).1, (h.1.sq _ hp).2, (h.1.sq _ hq).1, (h.1.sq _ hq).2,
      (h.1.sq _ hp').1, (h.1.sq _ hp').2, (h.1.sq _ hq').1, (h.1.sq _ hq').2] at e0 e1 e2
    have hne : p' 0 ≠ q' 0 := fun h0 ↦ hpq' (h.1.inj₀ _ hp' _ hq' h0)
    refine hex x hx ((dist_eq_iff x p q).mpr ?_)
    rcases chords (l := l) hne (sub_eq_zero.mp e0) (sub_eq_zero.mp e1)
      (sub_eq_zero.mp e2) with ⟨ha, hb⟩ | ⟨ha, hb⟩
    · have hpp : p' = p := h.1.inj₀ _ hp' _ hp ha
      have hqq : q' = q := h.1.inj₀ _ hq' _ hq hb
      have hnn : n' = n := by rw [hn', hn, hpp, hqq]
      have hl1 : l = 1 := by simp only [l, hnn]; exact div_self hn3
      rw [hnn, hl1] at e3
      change ⟪x, n⟫_ℝ = c
      linarith
    · have hpp : p' = q := h.1.inj₀ _ hp' _ hq ha
      have hqq : q' = p := h.1.inj₀ _ hq' _ hp hb
      have hnn : n' = -n := by rw [hn', hn, hpp, hqq, neg_sub]
      have hl1 : l = -1 := by
        simp only [l, hnn]
        change -(n 3) / n 3 = -1
        rw [neg_div, div_self hn3]
      rw [hnn, hl1, inner_neg_right] at e3
      change ⟪x, n⟫_ℝ = c
      linarith
  have h4 : #(range ((↑) : ℚ → ℝ)) < 𝔠 :=
    (le_aleph0_iff_set_countable.mpr (countable_range _)).trans_lt aleph0_lt_continuum
  obtain ⟨θ, -, hθ⟩ := exists_Ioo_notMem zero_lt_one
    (mk_union_lt (mk_union_lt h1 h2) (mk_union_lt h3 h4))
  simp only [mem_union, not_or, mem_iUnion, not_exists] at hθ
  obtain ⟨⟨hθ1, hθ2⟩, hθ3, hθ4⟩ := hθ
  obtain ⟨v0, v1, v2, v3, v4⟩ := v_apply θ (r θ)
  refine ⟨v θ (r θ), h.extend ?_ ?_ ?_ ?_ ?_ ?_, ?_⟩
  · rw [v0]
    exact fun ⟨a, ha⟩ ↦ hθ4 (mem_range.mpr ⟨a, ha⟩)
  · rw [v0, v1, v2]
    exact ⟨rfl, rfl⟩
  · intro x hx
    rw [v0]
    exact fun h ↦ hθ1 ⟨x, hx⟩ h.symm
  · intro x hx hx3
    rw [v3] at hx3
    refine hθ2 ⟨x, hx⟩ ?_
    change θ * n 0 + θ ^ 2 * n 1 + θ ^ 3 * n 2 = c - x 3 * n 3
    rw [hx3]
    linarith [hr θ]
  · exact ⟨Classical.arbitrary J, fun i hi ↦ (hi (v4 i)).elim⟩
  · exact fun p' hp' q' hq' hne x hx heq ↦ hθ3 ⟨⟨p', hp'⟩, ⟨q', hq'⟩, ⟨x, hx⟩⟩ ⟨hne, heq⟩
  · exact (dist_eq_iff _ _ _).mpr ((inner_v _ _ _).trans (hr θ))

end TopologyByExample.OpenProblems.Resolved.UniqueMidsets
