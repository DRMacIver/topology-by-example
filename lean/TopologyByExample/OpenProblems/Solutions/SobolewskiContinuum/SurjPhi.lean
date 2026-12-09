/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.SurjAux
public import TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.SurjTour

/-!
# A weakly chainable uniquely arcwise connected continuum: the parameter space maps onto `X`

We define a map `Phi : (ℝ × ℝ) × ℝ → ℝ⁴`, continuous on the parameter space `Kset = Sset × W`,
with `Phi '' Kset = Xset` and `Phi = Fmap` on the limit segments `a ∈ {0, 2}`. This is the map
from Sobolewski's booklet onto the continuum (M. Sobolewski, *A weakly chainable uniquely
arcwise connected continuum without the fixed point property*, Fund. Math. 228 (2015), 81–86,
read in full), adapted to the agents' own concrete model with bridges: on the page `w` the
map is the page parametrisation `pt s w`, except in small windows. On the page `acc k` the
window of half-width `eta k = 1 / (8 (k + 1))` around `sk k` is reparametrised to stall at
`sk k` while it runs out along the bridge `k` and back; on the page `acc 0 = 2` a second window
around `s = 0` stalls at `Q` while it runs over the whole 5-od. The pages `±1` are unchanged.

`Phi` is written as `Fmap` plus a correction; the correction on the page `acc k` (`k ≥ 1`) has
sup norm at most `8 / (k + 1)`, which gives continuity at the pages `±1`; the other pages are
isolated in `W`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Surj

/-! ### The bridge windows -/

/-- The half-width of the window on the page `acc k`. -/
noncomputable def eta (k : ℕ) : ℝ := 1 / (8 * ((k : ℝ) + 1))

/-- The windows have positive width. -/
theorem eta_pos (k : ℕ) : 0 < eta k := by unfold eta; positivity

/-- The windows have half-width at most `1/8`. -/
theorem eta_le (k : ℕ) : eta k ≤ 1 / 8 := by
  unfold eta
  exact one_div_le_one_div_of_le (by norm_num) (by linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)])

/-- The general point of the `(c, d)`-half-circles of the bridge `k`, over the parameter `t`. -/
noncomputable def gp (k : ℕ) (t θ : ℝ) : E4 :=
  (alpha t, -Real.cos (π * t),
    psi (alpha t) * ((wPlus k + wMinus k) / 2 + (wPlus k - wMinus k) / 2 * Real.cos θ),
    psi (alpha t) * ((wPlus k - wMinus k) / 2 * Real.sin θ))

/-- The bridge-type points depend continuously on the parameter and the angle. -/
theorem continuous_gp (k : ℕ) : Continuous fun p : ℝ × ℝ ↦ gp k p.1 p.2 := by
  unfold gp psi
  have := continuous_alpha
  fun_prop

/-- The angle on the bridge `k` corresponding to the tent height `β`, measured from the end on
the page `acc k`. -/
noncomputable def thetaK (k : ℕ) (β : ℝ) : ℝ := if Even k then π * β else π * (1 - β)

/-- The bridge angle is continuous in the tent height. -/
theorem continuous_thetaK (k : ℕ) : Continuous (thetaK k) := by
  unfold thetaK; split_ifs <;> fun_prop

/-- The bridge angle lies in `[0, π]`. -/
theorem thetaK_mem (k : ℕ) {β : ℝ} (hβ : β ∈ Icc (0 : ℝ) 1) : thetaK k β ∈ Icc 0 π := by
  have := pi_pos
  obtain ⟨h0, h1⟩ := hβ
  unfold thetaK; split_ifs
  · exact ⟨by positivity, by nlinarith⟩
  · exact ⟨by nlinarith, by nlinarith⟩

/-- At tent height `0` the bridge-type point is the page point of the page `acc k`. -/
theorem gp_thetaK_zero (k : ℕ) (t : ℝ) : gp k t (thetaK k 0) = pt t (acc k) := by
  unfold gp thetaK pt wPlus wMinus
  split_ifs <;> simp only [mul_zero, sub_zero, mul_one, Real.cos_zero, Real.sin_zero,
    Real.cos_pi, Real.sin_pi, Prod.mk.injEq, true_and, and_true] <;> ring

/-- The page `acc k`, with its window around `sk k` running out along the bridge `k`. -/
noncomputable def psiK (k : ℕ) (s : ℝ) : E4 :=
  gp k (stall (sk k) (eta k) s) (thetaK k (tent (sk k) (eta k) s))

/-- The correction on the page `acc k` due to the bridge window. -/
noncomputable def cb (k : ℕ) (s : ℝ) : E4 := psiK k s - pt s (acc k)

/-- The page `acc k` with its window is continuous in the parameter. -/
theorem continuous_psiK (k : ℕ) : Continuous (psiK k) :=
  (continuous_gp k).comp ((continuous_stall _ _).prodMk
    ((continuous_thetaK k).comp (continuous_tent _ _)))

/-- The bridge correction is continuous. -/
theorem continuous_cb (k : ℕ) : Continuous (cb k) :=
  (continuous_psiK k).sub (continuous_pt.comp (continuous_id.prodMk continuous_const))

/-- Outside the window the page `acc k` is unchanged. -/
theorem psiK_of_le {k : ℕ} {s : ℝ} (h : eta k ≤ |s - sk k|) : psiK k s = pt s (acc k) := by
  have he := eta_pos k
  rw [psiK, stall_of_le he.le h, tent_of_le he (by linarith), gp_thetaK_zero]

/-- Outside the window the bridge correction vanishes. -/
theorem cb_of_le {k : ℕ} {s : ℝ} (h : eta k ≤ |s - sk k|) : cb k s = 0 := by
  rw [cb, psiK_of_le h, sub_self]

/-- The bridge correction has bounded support. -/
theorem cb_of_abs_ge {k : ℕ} {s : ℝ} (h : |sk k| + 1 ≤ |s|) : cb k s = 0 := by
  refine cb_of_le ?_
  have := abs_sub_abs_le_abs_sub s (sk k)
  linarith [eta_le k]

/-- The page `acc k` with its bridge window stays in the page and the bridge. -/
theorem psiK_mem (k : ℕ) (s : ℝ) : psiK k s ∈ line (acc k) ∪ bridge k := by
  have he := eta_pos k
  by_cases h : eta k / 3 ≤ |s - sk k|
  · left
    rw [psiK, tent_of_le he h, gp_thetaK_zero]
    exact ⟨_, rfl⟩
  · right
    rw [not_le] at h
    rw [psiK, stall_of_abs_le h.le]
    exact ⟨_, thetaK_mem k ⟨tent_nonneg _ _ _, tent_le_one he.le⟩, rfl⟩

/-- Every point of the page `acc k` is reached, in or near the window. -/
theorem psiK_surj_line (k : ℕ) (s' : ℝ) :
    ∃ s, psiK k s = pt s' (acc k) ∧ (s = s' ∨ |s - sk k| ≤ eta k) := by
  have he := eta_pos k
  obtain ⟨s, hs, h3, hor⟩ := stall_surj he (sk k) s'
  exact ⟨s, by rw [psiK, hs, tent_of_le he h3, gp_thetaK_zero], hor⟩

/-- Every point of the bridge `k` is reached in the middle of the window. -/
theorem psiK_surj_bridge (k : ℕ) {θ : ℝ} (hθ : θ ∈ Icc 0 π) :
    ∃ s, |s - sk k| ≤ eta k / 3 ∧ psiK k s = bridgePt k θ := by
  have he := eta_pos k
  have hpi := pi_pos
  obtain ⟨h0, h1⟩ := hθ
  set β : ℝ := if Even k then θ / π else 1 - θ / π with hβ
  have hθπ : θ / π ∈ Icc (0 : ℝ) 1 := ⟨div_nonneg h0 hpi.le, (div_le_one hpi).2 h1⟩
  have hβm : β ∈ Icc (0 : ℝ) 1 := by
    rw [hβ]; split_ifs
    · exact hθπ
    · exact ⟨by linarith [hθπ.2], by linarith [hθπ.1]⟩
  obtain ⟨ht, hs⟩ := tent_eq (c := sk k) he hβm
  refine ⟨_, hs, ?_⟩
  rw [psiK, ht, stall_of_abs_le hs]
  congr 1
  rw [hβ, thetaK]; split_ifs
  · field_simp
  · field_simp; ring

/-- The bridge correction on the page `acc k` is uniformly small for large `k`. -/
theorem norm_cb_le (k : ℕ) (s : ℝ) : ‖cb k s‖ ≤ 8 / ((k : ℝ) + 1) := by
  have hk0 : (0 : ℝ) < (k : ℝ) + 1 := by positivity
  have hpos : 0 < 8 / ((k : ℝ) + 1) := by positivity
  by_cases h : eta k ≤ |s - sk k|
  · rw [cb_of_le h, norm_zero]; exact hpos.le
  rw [not_le] at h
  set t := stall (sk k) (eta k) s with ht
  set θ := thetaK k (tent (sk k) (eta k) s)
  have hts : |t - sk k| ≤ |s - sk k| := abs_stall_sub_le _ _ _
  have hd : |t - s| ≤ 2 * eta k := by
    have := abs_sub_le t (sk k) s
    rw [abs_sub_comm (sk k) s] at this; linarith
  have heta : 2 * eta k = 1 / (4 * ((k : ℝ) + 1)) := by unfold eta; field_simp; ring
  have hsk := abs_sk_ge k
  have he8 := eta_le k
  have hs1 : (k : ℝ) + 1 ≤ 1 + |s| := by
    have := abs_sub_abs_le_abs_sub (sk k) s
    rw [abs_sub_comm] at this; linarith
  have ht1 : (k : ℝ) + 1 ≤ 1 + |t| := by
    have := abs_sub_abs_le_abs_sub (sk k) t
    rw [abs_sub_comm] at this; linarith
  have hps : psi (alpha s) ≤ 2 / ((k : ℝ) + 1) :=
    (psi_alpha_le s).trans (div_le_div_of_nonneg_left zero_le_two hk0 hs1)
  have hpt : psi (alpha t) ≤ 2 / ((k : ℝ) + 1) :=
    (psi_alpha_le t).trans (div_le_div_of_nonneg_left zero_le_two hk0 ht1)
  have hps0 := (psi_alpha_pos s).le
  have hpt0 := (psi_alpha_pos t).le
  have hwp : |wPlus k| ≤ 2 := by unfold wPlus; split_ifs <;> exact abs_acc_le_two _
  have hwm : |wMinus k| ≤ 2 := by unfold wMinus; split_ifs <;> exact abs_acc_le_two _
  have hac := abs_acc_le_two k
  have hc1 := Real.neg_one_le_cos θ
  have hc2 := Real.cos_le_one θ
  have hs1' := Real.neg_one_le_sin θ
  have hs2' := Real.sin_le_one θ
  obtain ⟨hwp1, hwp2⟩ := abs_le.1 hwp
  obtain ⟨hwm1, hwm2⟩ := abs_le.1 hwm
  obtain ⟨ha1, ha2⟩ := abs_le.1 hac
  have hm : |(wPlus k + wMinus k) / 2 + (wPlus k - wMinus k) / 2 * Real.cos θ| ≤ 2 := by
    have e1 : (wPlus k + wMinus k) / 2 + (wPlus k - wMinus k) / 2 * Real.cos θ =
        (1 + Real.cos θ) / 2 * wPlus k + (1 - Real.cos θ) / 2 * wMinus k := by ring
    rw [e1, abs_le]
    constructor <;> nlinarith
  have hh : |(wPlus k - wMinus k) / 2 * Real.sin θ| ≤ 2 := by
    rw [abs_le]; constructor <;> nlinarith
  have k8 : 1 / (4 * ((k : ℝ) + 1)) ≤ 8 / ((k : ℝ) + 1) := by
    rw [div_le_div_iff₀ (by positivity) hk0]; nlinarith
  have k4 : 4 * (2 / ((k : ℝ) + 1)) = 8 / ((k : ℝ) + 1) := by ring
  change ‖gp k t θ - pt s (acc k)‖ ≤ _
  simp only [gp, pt, Prod.mk_sub_mk, sub_zero]
  refine norm_prod_le_iff.2 ⟨?_, norm_prod_le_iff.2 ⟨?_, norm_prod_le_iff.2 ⟨?_, ?_⟩⟩⟩
  · simp only [Real.norm_eq_abs]
    exact (abs_alpha_sub_le t s).trans (hd.trans (heta ▸ k8))
  · simp only [Real.norm_eq_abs]
    rw [neg_sub_neg, abs_sub_comm]
    refine (abs_cos_sub_cos_le _ _).trans ?_
    rw [← mul_sub, abs_mul, abs_of_pos pi_pos, abs_sub_comm]
    have := Real.pi_le_four
    calc π * |s - t| ≤ 4 * (2 * eta k) := by rw [abs_sub_comm]; nlinarith [abs_nonneg (t - s)]
      _ ≤ 8 / ((k : ℝ) + 1) := by rw [heta]; field_simp; nlinarith
  · simp only [Real.norm_eq_abs]
    refine (abs_sub _ _).trans ?_
    rw [abs_mul, abs_mul, abs_of_nonneg hpt0, abs_of_nonneg hps0]
    have := mul_le_mul hpt hm (abs_nonneg _) (by positivity)
    have := mul_le_mul hps hac (abs_nonneg _) (by positivity)
    linarith
  · simp only [Real.norm_eq_abs]
    rw [abs_mul, abs_of_nonneg hpt0]
    have := mul_le_mul hpt hh (abs_nonneg _) (by positivity)
    linarith

/-! ### The 5-od window on the page `acc 0 = 2` -/

/-- The parameter of the tour of the 5-od along the window `[-1/12, 1/12]`. -/
noncomputable def clampT (s : ℝ) : ℝ := max 0 (min 10 (60 * s + 5))

/-- The tour parameter lies in `[0, 10]`. -/
theorem clampT_mem (s : ℝ) : clampT s ∈ Icc (0 : ℝ) 10 :=
  ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩

/-- The tour parameter takes every value of `[0, 10]`. -/
theorem clampT_eq {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 10) : clampT ((t - 5) / 60) = t := by
  rw [clampT, show 60 * ((t - 5) / 60) + 5 = t by ring, min_eq_right ht.2, max_eq_right ht.1]

/-- Outside `[-1/12, 1/12]` the tour sits at `Q`. -/
theorem tour_clampT {s : ℝ} (h : 1 / 12 ≤ |s|) : tour (clampT s) = pt 0 (acc 0) := by
  have hQ : pt 0 (acc 0) = (1, -1, 2, 0) := by
    simp [pt, acc_zero, alpha, psi]; norm_num
  rw [hQ]
  rcases le_total 0 s with hs | hs
  · rw [abs_of_nonneg hs] at h
    rw [clampT, min_eq_left (by linarith), max_eq_right (by norm_num), tour_ten]
  · rw [abs_of_nonpos hs] at h
    rw [clampT, min_eq_right (by linarith), max_eq_left (by linarith), tour_zero]

/-- The correction on the page `acc 0` due to the 5-od window. -/
noncomputable def cP (s : ℝ) : E4 :=
  (pt (stall 0 (1 / 4) s) (acc 0) - pt s (acc 0)) + (tour (clampT s) - pt 0 (acc 0))

/-- The 5-od correction is continuous. -/
theorem continuous_cP : Continuous cP := by
  unfold cP
  have hpt := continuous_pt
  have hst := continuous_stall 0 (1 / 4)
  have hcl : Continuous clampT := by unfold clampT; fun_prop
  exact ((hpt.comp (hst.prodMk continuous_const)).sub (hpt.comp
    (continuous_id.prodMk continuous_const))).add ((continuous_tour.comp hcl).sub continuous_const)

/-- The 5-od correction vanishes outside `[-1/4, 1/4]`. -/
theorem cP_of_le {s : ℝ} (h : 1 / 4 ≤ |s|) : cP s = 0 := by
  rw [cP, stall_of_le (by norm_num) (by rwa [sub_zero]), tour_clampT (by linarith)]
  simp

/-! ### The correction and the map -/

open Classical in
/-- The correction on the page `w`, as a function of the page parameter. -/
noncomputable def corrS (w : ℝ) (s : ℝ) : E4 :=
  (if w ∈ range acc then cb (Function.invFun acc w) s else 0) +
    (if w = acc 0 then cP s else 0)

/-- The correction on the page `acc k`. -/
theorem corrS_acc (k : ℕ) : corrS (acc k) = fun s ↦ cb k s + if k = 0 then cP s else 0 := by
  funext s
  simp only [corrS, mem_range_self, ite_true, Function.leftInverse_invFun acc_injective k,
    acc_injective.eq_iff]

/-- The page `1` is unchanged. -/
theorem corrS_one : corrS 1 = fun _ ↦ 0 := by
  funext s
  have h1 : (1 : ℝ) ∉ range acc := by rintro ⟨k, hk⟩; exact acc_ne_one k hk
  have h2 : (1 : ℝ) ≠ acc 0 := by rw [acc_zero]; norm_num
  simp [corrS, h1, h2]

/-- The page `-1` is unchanged. -/
theorem corrS_neg_one : corrS (-1) = fun _ ↦ 0 := by
  funext s
  have h1 : (-1 : ℝ) ∉ range acc := by rintro ⟨k, hk⟩; exact acc_ne_neg_one k hk
  have h2 : (-1 : ℝ) ≠ acc 0 := by rw [acc_zero]; norm_num
  simp [corrS, h1, h2]

/-- The map from the parameter space onto `X`. -/
noncomputable def Phi (x : (ℝ × ℝ) × ℝ) : E4 := Fmap x + liftA (corrS x.2) x.1.1

/-- On the limit segments, `Phi` is `Fmap`. -/
theorem Phi_of_boundary {x : (ℝ × ℝ) × ℝ} (h : x.1.1 = 0 ∨ x.1.1 = 2) : Phi x = Fmap x := by
  have : x.1.1 ∉ Ioo (0 : ℝ) 2 := by
    rintro ⟨h0, h2⟩; rcases h with h | h <;> rw [h] at h0 h2 <;> linarith
  simp [Phi, liftA, this]

/-- On a page, `Phi` is the page point plus the correction. -/
theorem Phi_page {x : (ℝ × ℝ) × ℝ} (hx : x ∈ Kset) (ha : x.1.1 ∈ Ioo (0 : ℝ) 2) :
    Phi x = pt (sInv x.1.1) x.2 + corrS x.2 (sInv x.1.1) := by
  obtain ⟨⟨a, b⟩, w⟩ := x
  have hb : b = sigma a := hx.1.2.2 ha
  simp only [Phi, liftA, ha, ite_true]
  rw [pt_eq_Fmap, ← sigma_alpha, alpha_sInv ha, hb]

/-- `Phi` at the parameter point of `pt s w`. -/
theorem Phi_alpha {s w : ℝ} : Phi ((alpha s, -Real.cos (π * s)), w) = pt s w + corrS w s := by
  have ha := alpha_mem_Ioo s
  simp only [Phi, liftA, ha, ite_true, sInv_alpha]
  rfl

/-- On the page `acc k`, away from the 5-od window, `Phi` follows `psiK k`. -/
theorem pageVal_acc {k : ℕ} {s : ℝ} (h : k = 0 → 1 / 4 ≤ |s|) :
    pt s (acc k) + corrS (acc k) s = psiK k s := by
  rw [corrS_acc]
  have : (if k = 0 then cP s else 0) = 0 := by
    split_ifs with hk
    · exact cP_of_le (h hk)
    · rfl
  simp only [this, add_zero, cb]
  abel

/-- On the page `acc 0`, near `s = 0`, `Phi` follows the 5-od window. -/
theorem pageVal_zero {s : ℝ} (h : |s| ≤ 1 / 2) :
    pt s (acc 0) + corrS (acc 0) s =
      pt (stall 0 (1 / 4) s) (acc 0) + (tour (clampT s) - pt 0 (acc 0)) := by
  have hc : cb 0 s = 0 := by
    refine cb_of_le ?_
    have hs : sk 0 = 1 := by norm_num [sk]
    rw [hs, abs_sub_comm]
    have := abs_sub_abs_le_abs_sub 1 s
    rw [abs_one] at this
    linarith [eta_le 0]
  rw [corrS_acc]
  simp only [hc, ite_true, zero_add, cP]
  abel

/-! ### The image -/

/-- The accordion indices are page indices. -/
theorem acc_mem_W (k : ℕ) : acc k ∈ W := Or.inr (Or.inr ⟨k, rfl⟩)

/-- The page `acc k` with its bridge window stays in `X`. -/
theorem psiK_mem_Xset (k : ℕ) (s : ℝ) : psiK k s ∈ Xset := by
  rcases psiK_mem k s with h | h
  · exact line_subset_Xset (acc_mem_W k) h
  · exact bridge_subset_Xset k h

/-- A page with its windows stays in `X`. -/
theorem pageVal_mem {w : ℝ} (hw : w ∈ W) (s : ℝ) : pt s w + corrS w s ∈ Xset := by
  rcases hw with rfl | rfl | ⟨k, rfl⟩
  · rw [corrS_one, add_zero]; exact line_subset_Xset (mem_insert _ _) ⟨s, rfl⟩
  · rw [corrS_neg_one, add_zero]
    exact line_subset_Xset (mem_insert_of_mem _ (mem_insert _ _)) ⟨s, rfl⟩
  by_cases hk : k = 0 → 1 / 4 ≤ |s|
  · rw [pageVal_acc hk]; exact psiK_mem_Xset k s
  push Not at hk
  obtain ⟨rfl, hs⟩ := hk
  rw [pageVal_zero (by linarith)]
  by_cases h12 : 1 / 12 ≤ |s|
  · rw [tour_clampT h12, sub_self, add_zero]
    exact line_subset_Xset (acc_mem_W 0) ⟨_, rfl⟩
  · rw [not_le] at h12
    rw [stall_of_abs_le (by rw [sub_zero]; linarith), add_sub_cancel]
    exact fiveOd_subset_Xset (tour_mem (clampT_mem s))

/-- `Phi` maps the parameter space into `X`. -/
theorem Phi_mem {x : (ℝ × ℝ) × ℝ} (hx : x ∈ Kset) : Phi x ∈ Xset := by
  by_cases ha : x.1.1 ∈ Ioo (0 : ℝ) 2
  · rw [Phi_page hx ha]; exact pageVal_mem hx.2 _
  · have hb : x.1.1 = 0 ∨ x.1.1 = 2 := by
      have := hx.1.1
      by_contra h; push Not at h
      exact ha ⟨lt_of_le_of_ne this.1 (Ne.symm h.1), lt_of_le_of_ne this.2 h.2⟩
    rw [Phi_of_boundary hb]
    have : Fmap x ∈ Fmap '' Kset := ⟨x, hx, rfl⟩
    rw [Fmap_image_Kset] at this
    rcases this with h | h
    · exact Or.inl (Or.inl (Or.inl h))
    · exact Or.inl (Or.inl (Or.inr h))

/-- A value of a page with its windows is a value of `Phi` on the parameter space. -/
theorem exists_page {w : ℝ} (hw : w ∈ W) {s : ℝ} {y : E4} (h : pt s w + corrS w s = y) :
    ∃ x ∈ Kset, Phi x = y :=
  ⟨((alpha s, -Real.cos (π * s)), w), ⟨mem_Sset_alpha s, hw⟩, by rw [Phi_alpha, h]⟩

/-- `Phi` maps the parameter space onto `X`. -/
theorem Phi_image : Phi '' Kset = Xset := by
  refine Subset.antisymm (image_subset_iff.2 fun x hx ↦ Phi_mem hx) ?_
  intro y hy
  rcases hy with ((((⟨b, hb, rfl⟩ | ⟨b, hb, rfl⟩) | hy) | hy) | hy)
  · refine ⟨((0, b), 1), ⟨⟨⟨le_rfl, by norm_num⟩, hb, fun h ↦ (lt_irrefl _ h.1).elim⟩,
      mem_insert _ _⟩, ?_⟩
    rw [Phi_of_boundary (Or.inl rfl)]; simp [Fmap, psi]
  · refine ⟨((2, b), 1), ⟨⟨⟨by norm_num, le_rfl⟩, hb, fun h ↦ (lt_irrefl _ h.2).elim⟩,
      mem_insert _ _⟩, ?_⟩
    rw [Phi_of_boundary (Or.inr rfl)]; simp [Fmap, psi]
  · obtain ⟨w, hw, s', rfl⟩ := mem_iUnion₂.1 hy
    rcases hw with rfl | rfl | ⟨k, rfl⟩
    · exact exists_page (mem_insert _ _) (s := s') (by rw [corrS_one, add_zero])
    · exact exists_page (mem_insert_of_mem _ (mem_insert _ _)) (s := s')
        (by rw [corrS_neg_one, add_zero])
    by_cases hk : k = 0 ∧ |s'| ≤ 1 / 2
    · obtain ⟨rfl, hs'⟩ := hk
      obtain ⟨s, hs, h3, hor⟩ := stall_surj (by norm_num : (0 : ℝ) < 1 / 4) 0 s'
      rw [sub_zero] at h3 hor
      norm_num at h3
      have hs2 : |s| ≤ 1 / 2 := by rcases hor with rfl | h <;> linarith
      refine exists_page (acc_mem_W 0) (s := s) ?_
      rw [pageVal_zero hs2, hs, tour_clampT h3, sub_self, add_zero]
    · obtain ⟨s, hs, hor⟩ := psiK_surj_line k s'
      refine exists_page (acc_mem_W k) (s := s) ?_
      rw [pageVal_acc, hs]
      rintro rfl
      have h2 : 1 / 2 < |s'| := by
        by_contra h; exact hk ⟨rfl, not_lt.1 h⟩
      have hs0 : sk 0 = 1 := by norm_num [sk]
      rcases hor with rfl | h
      · linarith
      · rw [hs0] at h
        have := abs_sub_abs_le_abs_sub 1 s
        rw [abs_one, abs_sub_comm] at this
        linarith [eta_le 0]
  · obtain ⟨k, θ, hθ, rfl⟩ := mem_iUnion.1 hy
    obtain ⟨s, hs, hψ⟩ := psiK_surj_bridge k hθ
    refine exists_page (acc_mem_W k) (s := s) ?_
    rw [pageVal_acc, hψ]
    rintro rfl
    have hs0 : sk 0 = 1 := by norm_num [sk]
    rw [hs0] at hs
    have := abs_sub_abs_le_abs_sub 1 s
    rw [abs_one, abs_sub_comm] at this
    linarith [eta_le 0]
  · obtain ⟨t, ht, rfl⟩ := tour_surj hy
    have hs : |(t - 5) / 60| ≤ 1 / 12 := by
      rw [abs_le]; constructor <;> linarith [ht.1, ht.2]
    refine exists_page (acc_mem_W 0) (s := (t - 5) / 60) ?_
    rw [pageVal_zero (by linarith), clampT_eq ht,
      stall_of_abs_le (by rw [sub_zero]; linarith), add_sub_cancel]

/-! ### Continuity -/

/-- The correction on the page `acc k` is continuous. -/
theorem continuous_corrS_acc (k : ℕ) : Continuous (corrS (acc k)) := by
  rw [corrS_acc]
  split_ifs
  · exact (continuous_cb k).add continuous_cP
  · exact (continuous_cb k).add continuous_const

/-- The correction on the page `acc k` has bounded support. -/
theorem corrS_acc_of_abs_ge (k : ℕ) {s : ℝ} (h : |sk k| + 1 ≤ |s|) : corrS (acc k) s = 0 := by
  rw [corrS_acc]
  simp only [cb_of_abs_ge h, zero_add]
  split_ifs
  · exact cP_of_le (by linarith [abs_nonneg (sk k)])
  · rfl

/-- Near the pages `±1` the correction tends to `0`. -/
theorem tendsto_corr_pm_one {x₀ : (ℝ × ℝ) × ℝ} (hw₀ : x₀.2 = 1 ∨ x₀.2 = -1) :
    Tendsto (fun x : (ℝ × ℝ) × ℝ ↦ liftA (corrS x.2) x.1.1) (𝓝[Kset] x₀) (𝓝 0) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨n, hn⟩ := exists_nat_gt (8 / ε)
  set N := n + 1
  have hN : 8 / ((N : ℝ) + 1) < ε := by
    rw [div_lt_iff₀ (by positivity)]
    rw [div_lt_iff₀ hε] at hn
    push_cast [N]; nlinarith
  have hev : ∀ᶠ x in 𝓝 x₀, ∀ k < N, x.2 ≠ acc k :=
    (continuous_snd.tendsto x₀).eventually (eventually_ne_acc N hw₀)
  filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds hev] with x hxK hxN
  rw [dist_zero_right]
  rcases hxK.2 with h | h | ⟨k, hk⟩
  · rw [h, corrS_one, liftA_zero, norm_zero]; exact hε
  · rw [h, corrS_neg_one, liftA_zero, norm_zero]; exact hε
  have hkN : N ≤ k := by
    by_contra hlt; exact hxN k (not_le.1 hlt) hk.symm
  have hk0 : k ≠ 0 := by omega
  rw [← hk, corrS_acc]
  simp only [hk0, ite_false, add_zero]
  refine lt_of_le_of_lt (norm_liftA_le (by positivity) (norm_cb_le k) _) (lt_of_le_of_lt ?_ hN)
  have : (N : ℝ) ≤ k := by exact_mod_cast hkN
  exact div_le_div_of_nonneg_left (by norm_num) (by positivity) (by linarith)

/-- `Phi` is continuous on the parameter space. -/
theorem continuousOn_Phi : ContinuousOn Phi Kset := by
  intro x₀ hx₀
  rcases hx₀.2 with h | h | ⟨k, hk⟩
  · have h0 : Phi x₀ = Fmap x₀ + 0 := by rw [Phi, h, corrS_one, liftA_zero]
    have := Tendsto.add (continuous_Fmap.continuousWithinAt (s := Kset) (x := x₀))
      (tendsto_corr_pm_one (Or.inl h))
    rw [ContinuousWithinAt, h0]
    exact this
  · have h0 : Phi x₀ = Fmap x₀ + 0 := by rw [Phi, h, corrS_neg_one, liftA_zero]
    have := Tendsto.add (continuous_Fmap.continuousWithinAt (s := Kset) (x := x₀))
      (tendsto_corr_pm_one (Or.inr h))
    rw [ContinuousWithinAt, h0]
    exact this
  · obtain ⟨r, hr, hiso⟩ := acc_isolated k
    set G : (ℝ × ℝ) × ℝ → E4 := fun x ↦ Fmap x + liftA (corrS (acc k)) x.1.1
    have hG : Continuous G := continuous_Fmap.add
      ((continuous_liftA (continuous_corrS_acc k) (|sk k| + 1)
        fun s hs ↦ corrS_acc_of_abs_ge k hs).comp (continuous_fst.comp continuous_fst))
    have hball : ∀ᶠ x in 𝓝 x₀, x.2 ∈ Metric.ball (acc k) r :=
      (continuous_snd.tendsto x₀).eventually
        (Metric.isOpen_ball.mem_nhds (by rw [hk]; exact Metric.mem_ball_self hr))
    have hev : Phi =ᶠ[𝓝[Kset] x₀] G := by
      filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds hball] with x hxK hxb
      have : x.2 = acc k := hiso _ hxK.2 (by rw [← Real.dist_eq]; exact hxb)
      simp only [Phi, G, this]
    have h0 : Phi x₀ = G x₀ := by simp only [Phi, G, hk]
    exact hG.continuousWithinAt.congr_of_eventuallyEq hev h0

/-- **The parameter space maps continuously onto `X`**, by a map equal to `Fmap` on the limit
segments. -/
theorem Phi_spec : ContinuousOn Phi Kset ∧ Phi '' Kset = Xset ∧
    ∀ x : (ℝ × ℝ) × ℝ, (x.1.1 = 0 ∨ x.1.1 = 2) → Phi x = Fmap x :=
  ⟨continuousOn_Phi, Phi_image, fun _ ↦ Phi_of_boundary⟩

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Surj
