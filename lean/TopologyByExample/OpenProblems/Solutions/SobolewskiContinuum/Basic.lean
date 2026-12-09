/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Defs

/-!
# A weakly chainable uniquely arcwise connected continuum: the pieces

Basic facts about the concrete model, inside `ℝ⁴`, of the continuum of M. Sobolewski
(*A weakly chainable uniquely arcwise connected continuum without the fixed point property*,
Fund. Math. 228 (2015), 81–86; read in full): coordinates of the pages, the bridges
and the arms of the 5-od, the incidences between these pieces, compactness of the continuum and
closedness of the finite stages. The concrete model (pages joined by bridges instead of
Sobolewski's identifications) is the agents' own, and so are all the arguments here.

Auxiliary lemmas live in the namespace `SobolewskiContinuum.Uac`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

namespace Uac

/-! ### Accordion indices and bridge parameters -/

theorem acc_of_even {k : ℕ} (hk : Even k) : acc k = 1 + 1 / ((k / 2 : ℕ) + 1 : ℝ) := by
  simp [acc, hk]

theorem acc_of_odd {k : ℕ} (hk : ¬Even k) : acc k = -1 - 1 / ((k / 2 : ℕ) + 1 : ℝ) := by
  simp [acc, hk]

theorem inv_pos' (k : ℕ) : 0 < 1 / ((k / 2 : ℕ) + 1 : ℝ) := by positivity

theorem one_lt_acc {k : ℕ} (hk : Even k) : 1 < acc k := by
  rw [acc_of_even hk]; linarith [inv_pos' k]

theorem acc_lt_neg_one {k : ℕ} (hk : ¬Even k) : acc k < -1 := by
  rw [acc_of_odd hk]; linarith [inv_pos' k]

theorem abs_acc (k : ℕ) : |acc k| = 1 + 1 / ((k / 2 : ℕ) + 1 : ℝ) := by
  by_cases hk : Even k
  · rw [abs_of_pos (by linarith [one_lt_acc hk]), acc_of_even hk]
  · rw [abs_of_neg (by linarith [acc_lt_neg_one hk]), acc_of_odd hk]; ring

theorem one_lt_abs_acc (k : ℕ) : 1 < |acc k| := by
  rw [abs_acc]; linarith [inv_pos' k]

theorem acc_ne_one (k : ℕ) : acc k ≠ 1 := fun h ↦ by
  have := one_lt_abs_acc k; rw [h] at this; norm_num at this

theorem acc_ne_neg_one (k : ℕ) : acc k ≠ -1 := fun h ↦ by
  have := one_lt_abs_acc k; rw [h] at this; norm_num at this

theorem acc_zero : acc 0 = 2 := by norm_num [acc]

theorem acc_injective : Function.Injective acc := by
  intro k j h
  have hpar : (Even k ↔ Even j) := by
    constructor
    · intro hk; by_contra hj
      have := one_lt_acc hk; have := acc_lt_neg_one hj; linarith
    · intro hj; by_contra hk
      have := one_lt_acc hj; have := acc_lt_neg_one hk; linarith
  have habs := congrArg (fun x ↦ |x|) h
  simp only [abs_acc] at habs
  have h1 : ((k / 2 : ℕ) + 1 : ℝ) = ((j / 2 : ℕ) + 1 : ℝ) := by
    have hk := inv_pos' k; have hj := inv_pos' j
    have : 1 / ((k / 2 : ℕ) + 1 : ℝ) = 1 / ((j / 2 : ℕ) + 1 : ℝ) := by linarith
    rwa [one_div, one_div, inv_inj] at this
  have h2 : k / 2 = j / 2 := by exact_mod_cast (add_right_cancel h1)
  rcases Nat.even_or_odd k with hk | hk
  · have hj := hpar.1 hk
    rw [← Nat.two_mul_div_two_of_even hk, ← Nat.two_mul_div_two_of_even hj, h2]
  · have hj : ¬Even j := fun hj ↦ (Nat.not_even_iff_odd.2 hk) (hpar.2 hj)
    rw [Nat.not_even_iff_odd] at hj
    rw [← Nat.two_mul_div_two_add_one_of_odd hk, ← Nat.two_mul_div_two_add_one_of_odd hj, h2]

/-- Far accordion pages are close to the pages `±1`. -/
theorem eventually_abs_acc_lt {ε : ℝ} (hε : 0 < ε) : ∃ K, ∀ k ≥ K, |acc k| < 1 + ε := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  refine ⟨2 * n, fun k hk ↦ ?_⟩
  rw [abs_acc]
  have : (n : ℝ) ≤ (k / 2 : ℕ) := by exact_mod_cast (by omega : n ≤ k / 2)
  have : 1 / ((k / 2 : ℕ) + 1 : ℝ) ≤ 1 / ((n : ℝ) + 1) :=
    one_div_le_one_div_of_le (by positivity) (by linarith)
  linarith

theorem sk_of_even {k : ℕ} (hk : Even k) : sk k = k + 1 := by
  have h : 2 * (k / 2) = k := Nat.two_mul_div_two_of_even hk
  have h' : (2 * ((k / 2 : ℕ) : ℝ)) = k := by exact_mod_cast h
  simp [sk, hk, h']

theorem sk_of_odd {k : ℕ} (hk : ¬Even k) : sk k = -(k + 2) := by
  have h : 2 * (k / 2) + 1 = k := Nat.two_mul_div_two_add_one_of_odd (Nat.not_even_iff_odd.1 hk)
  have h' : (2 * ((k / 2 : ℕ) : ℝ)) + 1 = k := by exact_mod_cast h
  simp only [sk, hk, ↓reduceIte]
  linarith

theorem cos_pi_sk (k : ℕ) : Real.cos (π * sk k) = -1 := by
  by_cases hk : Even k
  · have ho : Odd (k + 1) := hk.add_one
    rw [sk_of_even hk, show π * ((k : ℝ) + 1) = ((k + 1 : ℕ) : ℝ) * π by push_cast; ring,
      Real.cos_nat_mul_pi, ho.neg_one_pow]
  · have ho : Odd (k + 2) := (Nat.not_even_iff_odd.1 hk).add_even even_two
    rw [sk_of_odd hk, show π * -((k : ℝ) + 2) = -(((k + 2 : ℕ) : ℝ) * π) by push_cast; ring,
      Real.cos_neg, Real.cos_nat_mul_pi, ho.neg_one_pow]

theorem alpha_sk_of_even {k : ℕ} (hk : Even k) : alpha (sk k) = 2 - 1 / ((k : ℝ) + 2) := by
  rw [sk_of_even hk, alpha_of_nonneg (by positivity)]; ring_nf

theorem alpha_sk_of_odd {k : ℕ} (hk : ¬Even k) : alpha (sk k) = 1 / ((k : ℝ) + 3) := by
  rw [sk_of_odd hk, alpha_of_nonpos (by linarith [(k.cast_nonneg : (0 : ℝ) ≤ k)])]; ring_nf

theorem alpha_sk_injective : Function.Injective fun k ↦ alpha (sk k) := by
  intro k j h
  simp only at h
  have hk0 : (0 : ℝ) ≤ k := k.cast_nonneg
  have hj0 : (0 : ℝ) ≤ j := j.cast_nonneg
  have key : ∀ k j : ℕ, Even k → ¬Even j → alpha (sk k) ≠ alpha (sk j) := by
    intro k j hk hj h
    rw [alpha_sk_of_even hk, alpha_sk_of_odd hj] at h
    have hk0 : (0 : ℝ) ≤ k := k.cast_nonneg
    have hj0 : (0 : ℝ) ≤ j := j.cast_nonneg
    have h1 : 1 / ((k : ℝ) + 2) ≤ 1 / 2 := one_div_le_one_div_of_le (by norm_num) (by linarith)
    have h2 : 1 / ((j : ℝ) + 3) ≤ 1 / 3 := one_div_le_one_div_of_le (by norm_num) (by linarith)
    linarith
  by_cases hk : Even k <;> by_cases hj : Even j
  · rw [alpha_sk_of_even hk, alpha_sk_of_even hj] at h
    have : 1 / ((k : ℝ) + 2) = 1 / ((j : ℝ) + 2) := by linarith
    rw [one_div, one_div, inv_inj] at this
    exact_mod_cast add_right_cancel this
  · exact (key k j hk hj h).elim
  · exact (key j k hj hk h.symm).elim
  · rw [alpha_sk_of_odd hk, alpha_sk_of_odd hj] at h
    rw [one_div, one_div, inv_inj] at h
    exact_mod_cast add_right_cancel h

/-- Far bridges are close to the limit segments. -/
theorem eventually_alpha_sk {δ : ℝ} (hδ : 0 < δ) :
    ∃ K, ∀ k ≥ K, alpha (sk k) ≤ δ ∨ 2 - δ ≤ alpha (sk k) := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  refine ⟨n, fun k hk ↦ ?_⟩
  have hk' : (n : ℝ) ≤ k := by exact_mod_cast hk
  by_cases he : Even k
  · right; rw [alpha_sk_of_even he]
    have : 1 / ((k : ℝ) + 2) ≤ 1 / ((n : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by linarith)
    linarith
  · left; rw [alpha_sk_of_odd he]
    have : 1 / ((k : ℝ) + 3) ≤ 1 / ((n : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by linarith)
    linarith

theorem one_lt_wPlus (k : ℕ) : 1 < wPlus k := by
  by_cases hk : Even k
  · simp only [wPlus, hk, ↓reduceIte]; exact one_lt_acc hk
  · simp only [wPlus, hk, ↓reduceIte]; exact one_lt_acc (Nat.even_add_one.2 hk)

theorem wMinus_lt_neg_one (k : ℕ) : wMinus k < -1 := by
  by_cases hk : Even k
  · simp only [wMinus, hk, ↓reduceIte]
    exact acc_lt_neg_one (fun h ↦ (Nat.even_add_one.1 h) hk)
  · simp only [wMinus, hk, ↓reduceIte]; exact acc_lt_neg_one hk

/-- The two pages joined by the bridge `k` are `acc k` and `acc (k + 1)`. -/
theorem wPlus_wMinus (k : ℕ) :
    (wPlus k = acc k ∧ wMinus k = acc (k + 1)) ∨ (wPlus k = acc (k + 1) ∧ wMinus k = acc k) := by
  by_cases hk : Even k
  · left; simp [wPlus, wMinus, hk]
  · right; simp [wPlus, wMinus, hk]

/-! ### Pages -/

@[simp] theorem pt_fst (s w : ℝ) : (pt s w).1 = alpha s := rfl
@[simp] theorem pt_b (s w : ℝ) : (pt s w).2.1 = -Real.cos (π * s) := rfl
@[simp] theorem pt_c (s w : ℝ) : (pt s w).2.2.1 = psi (alpha s) * w := rfl
@[simp] theorem pt_d (s w : ℝ) : (pt s w).2.2.2 = 0 := rfl

theorem pt_inj {s w s' w' : ℝ} (h : pt s w = pt s' w') : s = s' ∧ w = w' := by
  have h1 : s = s' := alpha_injective (congrArg Prod.fst h)
  subst h1
  have h3 := congrArg (fun q : E4 ↦ q.2.2.1) h
  simp only [pt_c] at h3
  exact ⟨rfl, mul_left_cancel₀ (psi_alpha_pos s).ne' h3⟩

theorem mem_line {q : E4} {w : ℝ} : q ∈ line w ↔ ∃ s, pt s w = q := Iff.rfl

theorem pt_mem_line (s w : ℝ) : pt s w ∈ line w := ⟨s, rfl⟩

theorem line_disjoint {w w' : ℝ} (h : w ≠ w') : Disjoint (line w) (line w') := by
  rw [Set.disjoint_left]
  rintro _ ⟨s, rfl⟩ ⟨s', h'⟩
  exact h (pt_inj h').2.symm

/-- The page index of a point: `c / ψ(a)`. -/
noncomputable def omega (q : E4) : ℝ := q.2.2.1 / psi q.1

theorem omega_pt (s w : ℝ) : omega (pt s w) = w := by
  simp only [omega, pt_c, pt_fst]; field_simp [(psi_alpha_pos s).ne']

theorem fst_mem_Ioo_of_mem_line {q : E4} {w : ℝ} (h : q ∈ line w) : q.1 ∈ Ioo (0 : ℝ) 2 := by
  obtain ⟨s, rfl⟩ := h; exact alpha_mem_Ioo s

theorem b_eq_sigma_of_mem_line {q : E4} {w : ℝ} (h : q ∈ line w) : q.2.1 = sigma q.1 := by
  obtain ⟨s, rfl⟩ := h; simp [sigma_alpha]

theorem d_eq_zero_of_mem_line {q : E4} {w : ℝ} (h : q ∈ line w) : q.2.2.2 = 0 := by
  obtain ⟨s, rfl⟩ := h; rfl

theorem omega_of_mem_line {q : E4} {w : ℝ} (h : q ∈ line w) : omega q = w := by
  obtain ⟨s, rfl⟩ := h; exact omega_pt s w

theorem neg_one_le_b_of_mem_line {q : E4} {w : ℝ} (h : q ∈ line w) : -1 ≤ q.2.1 := by
  obtain ⟨s, rfl⟩ := h; simp only [pt_b]; linarith [Real.cos_le_one (π * s)]

/-- A point over `(0, 2)` with `b = σ(a)` and `d = 0` lies on the page of index `ω`. -/
theorem mem_line_omega {q : E4} (h1 : q.1 ∈ Ioo (0 : ℝ) 2) (h2 : q.2.1 = sigma q.1)
    (h3 : q.2.2.2 = 0) : q ∈ line (omega q) := by
  refine ⟨sInv q.1, ?_⟩
  obtain ⟨a, b, c, d⟩ := q
  simp only at h1 h2 h3
  have hp := psi_pos h1
  simp only [pt, omega, alpha_sInv h1, h2, h3, ← sigma_alpha (sInv a)]
  refine Prod.ext rfl (Prod.ext rfl (Prod.ext ?_ rfl))
  simp only
  field_simp

/-! ### Bridges -/

theorem bridgePt_zero (k : ℕ) : bridgePt k 0 = pt (sk k) (wPlus k) := by
  simp only [bridgePt, pt, Real.cos_zero, Real.sin_zero]
  refine Prod.ext rfl (Prod.ext rfl (Prod.ext ?_ ?_)) <;> simp only <;> ring

theorem bridgePt_pi (k : ℕ) : bridgePt k π = pt (sk k) (wMinus k) := by
  simp only [bridgePt, pt, Real.cos_pi, Real.sin_pi]
  refine Prod.ext rfl (Prod.ext rfl (Prod.ext ?_ ?_)) <;> simp only <;> ring

theorem continuous_bridgePt (k : ℕ) : Continuous (bridgePt k) := by
  unfold bridgePt; fun_prop

theorem isCompact_bridge (k : ℕ) : IsCompact (bridge k) :=
  isCompact_Icc.image (continuous_bridgePt k)

theorem fst_of_mem_bridge {q : E4} {k : ℕ} (h : q ∈ bridge k) : q.1 = alpha (sk k) := by
  obtain ⟨θ, -, rfl⟩ := h; rfl

theorem b_of_mem_bridge {q : E4} {k : ℕ} (h : q ∈ bridge k) : q.2.1 = 1 := by
  obtain ⟨θ, -, rfl⟩ := h; simp [bridgePt, cos_pi_sk]

theorem b_eq_sigma_of_mem_bridge {q : E4} {k : ℕ} (h : q ∈ bridge k) : q.2.1 = sigma q.1 := by
  rw [b_of_mem_bridge h, fst_of_mem_bridge h, sigma_alpha, cos_pi_sk]; norm_num

theorem half_diff_pos (k : ℕ) : 0 < (wPlus k - wMinus k) / 2 := by
  linarith [one_lt_wPlus k, wMinus_lt_neg_one k]

/-- A point of a bridge with `d = 0` is one of its two ends. -/
theorem eq_end_of_mem_bridge {q : E4} {k : ℕ} (h : q ∈ bridge k) (hd : q.2.2.2 = 0) :
    q = pt (sk k) (wPlus k) ∨ q = pt (sk k) (wMinus k) := by
  obtain ⟨θ, hθ, rfl⟩ := h
  have hd' : psi (alpha (sk k)) * ((wPlus k - wMinus k) / 2 * Real.sin θ) = 0 := hd
  have hs : Real.sin θ = 0 := by
    rcases mul_eq_zero.1 hd' with h | h
    · exact absurd h (psi_alpha_pos _).ne'
    · rcases mul_eq_zero.1 h with h | h
      · exact absurd h (half_diff_pos k).ne'
      · exact h
  rcases eq_or_lt_of_le hθ.1 with h0 | h0
  · left; rw [← h0, bridgePt_zero]
  rcases eq_or_lt_of_le hθ.2 with hπ | hπ
  · right; rw [hπ, bridgePt_pi]
  exact absurd hs (Real.sin_pos_of_pos_of_lt_pi h0 hπ).ne'

theorem bridge_inter_line {q : E4} {k : ℕ} {w : ℝ} (h : q ∈ bridge k) (hl : q ∈ line w) :
    q = pt (sk k) w ∧ (w = wPlus k ∨ w = wMinus k) := by
  obtain ⟨s, rfl⟩ := hl
  rcases eq_end_of_mem_bridge h rfl with h' | h'
  · obtain ⟨rfl, rfl⟩ := pt_inj h'; exact ⟨rfl, Or.inl rfl⟩
  · obtain ⟨rfl, rfl⟩ := pt_inj h'; exact ⟨rfl, Or.inr rfl⟩

theorem bridge_disjoint {k j : ℕ} (h : k ≠ j) : Disjoint (bridge k) (bridge j) := by
  rw [Set.disjoint_left]
  intro q hk hj
  exact h (alpha_sk_injective ((fst_of_mem_bridge hk).symm.trans (fst_of_mem_bridge hj)))

theorem injOn_c_bridge (k : ℕ) : InjOn (fun q : E4 ↦ q.2.2.1) (bridge k) := by
  rintro _ ⟨θ, hθ, rfl⟩ _ ⟨θ', hθ', rfl⟩ h
  simp only [bridgePt] at h
  have hp := psi_alpha_pos (sk k)
  have hd := half_diff_pos k
  have hc : Real.cos θ = Real.cos θ' := by
    have := mul_left_cancel₀ hp.ne' h
    have := add_left_cancel this
    exact mul_left_cancel₀ hd.ne' this
  rw [Real.injOn_cos hθ hθ' hc]

/-! ### The 5-od -/

theorem mem_segment4 {x y q : E4} : q ∈ segment ℝ x y ↔ ∃ θ ∈ Icc (0 : ℝ) 1,
    q.1 = x.1 + θ * (y.1 - x.1) ∧ q.2.1 = x.2.1 + θ * (y.2.1 - x.2.1) ∧
      q.2.2.1 = x.2.2.1 + θ * (y.2.2.1 - x.2.2.1) ∧
        q.2.2.2 = x.2.2.2 + θ * (y.2.2.2 - x.2.2.2) := by
  rw [segment_eq_image', mem_image]
  constructor
  · rintro ⟨θ, hθ, rfl⟩
    exact ⟨θ, hθ, by simp, by simp, by simp, by simp⟩
  · rintro ⟨θ, hθ, h1, h2, h3, h4⟩
    refine ⟨θ, hθ, Prod.ext ?_ (Prod.ext ?_ (Prod.ext ?_ ?_))⟩ <;> simp [*]

/-- The profile of the arms ending at `A`, `C`, `Q`. -/
noncomputable def gA (b : ℝ) : ℝ := min 1 (b + 3)

theorem gA_nonneg {b : ℝ} (hb : -3 ≤ b) : 0 ≤ gA b := le_min zero_le_one (by linarith)

theorem gA_eq_zero {b : ℝ} (h : gA b = 0) : b = -3 := by
  unfold gA at h
  rcases min_cases (1 : ℝ) (b + 3) with ⟨h1, -⟩ | ⟨h1, -⟩ <;> rw [h1] at h <;> linarith

theorem gA_of_le {b : ℝ} (hb : -2 ≤ b) : gA b = 1 := min_eq_left (by linarith)

theorem gA_of_ge {b : ℝ} (hb : b ≤ -2) : gA b = b + 3 := min_eq_right (by linarith)

/-- Coordinate description of the arms ending at `A`, `C`, `Q`: `a = 1`, `c = m · gA b`. -/
def ArmP (m : ℝ) (q : E4) : Prop :=
  q.1 = 1 ∧ q.2.1 ∈ Icc (-3 : ℝ) (-1) ∧ q.2.2.1 = m * gA q.2.1 ∧ q.2.2.2 = 0

theorem arm_eq (m : ℝ) :
    segment ℝ ((1 : ℝ), (-1 : ℝ), m, (0 : ℝ)) (1, -2, m, 0) ∪ segment ℝ (1, -2, m, 0) ptO =
      {q | ArmP m q} := by
  ext q
  simp only [mem_union, mem_segment4, ptO, mem_ofPred_eq, ArmP, mem_Icc]
  constructor
  · rintro (⟨θ, hθ, h1, h2, h3, h4⟩ | ⟨θ, hθ, h1, h2, h3, h4⟩)
    · rw [h2, gA_of_le (by linarith [hθ.2])]
      exact ⟨by linarith, ⟨by linarith [hθ.2], by linarith [hθ.1]⟩, by linarith, by linarith⟩
    · rw [h2, gA_of_ge (by linarith [hθ.1])]
      exact ⟨by linarith, ⟨by linarith [hθ.2], by linarith [hθ.1]⟩, by rw [h3]; ring,
        by linarith⟩
  · rintro ⟨h1, ⟨hb1, hb2⟩, h3, h4⟩
    rcases le_total (-2) q.2.1 with hb | hb
    · left
      rw [gA_of_le hb] at h3
      exact ⟨-1 - q.2.1, ⟨by linarith, by linarith⟩, by linarith, by ring, by linarith,
        by linarith⟩
    · right
      rw [gA_of_ge hb] at h3
      exact ⟨-2 - q.2.1, ⟨by linarith, by linarith⟩, by linarith, by ring, by rw [h3]; ring,
        by linarith⟩

theorem armA_eq : armA = {q | ArmP 1 q} := arm_eq 1
theorem armC_eq : armC = {q | ArmP (-1) q} := arm_eq (-1)
theorem armQ_eq : armQ = {q | ArmP 2 q} := arm_eq 2

/-- Coordinate description of the arms ending at `D` (`e = 0`, `lo = 0`, `hi = 1`) and `B`
(`e = 2`, `lo = 1`, `hi = 2`). -/
def ArmH (e lo hi : ℝ) (q : E4) : Prop :=
  q.2.2.1 = 0 ∧ q.2.2.2 = 0 ∧
    ((q.1 = e ∧ q.2.1 ∈ Icc (-3 : ℝ) (-1)) ∨ (q.2.1 = -3 ∧ q.1 ∈ Icc lo hi))

theorem armD_eq : armD = {q | ArmH 0 0 1 q} := by
  ext q
  simp only [armD, mem_union, mem_segment4, ptO, mem_ofPred_eq, ArmH, mem_Icc]
  constructor
  · rintro (⟨θ, hθ, h1, h2, h3, h4⟩ | ⟨θ, hθ, h1, h2, h3, h4⟩)
    · exact ⟨by linarith, by linarith, Or.inl ⟨by linarith,
        ⟨by linarith [hθ.2], by linarith [hθ.1]⟩⟩⟩
    · exact ⟨by linarith, by linarith, Or.inr ⟨by linarith,
        ⟨by linarith [hθ.1], by linarith [hθ.2]⟩⟩⟩
  · rintro ⟨h3, h4, ⟨h1, hb1, hb2⟩ | ⟨h2, ha1, ha2⟩⟩
    · exact Or.inl ⟨(-1 - q.2.1) / 2, ⟨by linarith, by linarith⟩, by linarith, by ring,
        by linarith, by linarith⟩
    · exact Or.inr ⟨q.1, ⟨ha1, ha2⟩, by ring, by linarith, by linarith, by linarith⟩

theorem armB_eq : armB = {q | ArmH 2 1 2 q} := by
  ext q
  simp only [armB, mem_union, mem_segment4, ptO, mem_ofPred_eq, ArmH, mem_Icc]
  constructor
  · rintro (⟨θ, hθ, h1, h2, h3, h4⟩ | ⟨θ, hθ, h1, h2, h3, h4⟩)
    · exact ⟨by linarith, by linarith, Or.inl ⟨by linarith,
        ⟨by linarith [hθ.2], by linarith [hθ.1]⟩⟩⟩
    · exact ⟨by linarith, by linarith, Or.inr ⟨by linarith,
        ⟨by linarith [hθ.2], by linarith [hθ.1]⟩⟩⟩
  · rintro ⟨h3, h4, ⟨h1, hb1, hb2⟩ | ⟨h2, ha1, ha2⟩⟩
    · exact Or.inl ⟨(-1 - q.2.1) / 2, ⟨by linarith, by linarith⟩, by linarith, by ring,
        by linarith, by linarith⟩
    · exact Or.inr ⟨2 - q.1, ⟨by linarith, by linarith⟩, by ring, by linarith, by linarith,
        by linarith⟩

theorem b_le_of_armP {m : ℝ} {q : E4} (h : ArmP m q) : q.2.1 ≤ -1 := h.2.1.2
theorem b_le_of_armH {e lo hi : ℝ} {q : E4} (h : ArmH e lo hi q) : q.2.1 ≤ -1 := by
  rcases h.2.2 with h | h
  · exact h.2.2
  · linarith [h.1]

/-- The 5-od as a union of coordinate pieces. -/
theorem mem_fiveOd {q : E4} : q ∈ fiveOd ↔
    ArmP 1 q ∨ ArmH 2 1 2 q ∨ ArmP (-1) q ∨ ArmH 0 0 1 q ∨ ArmP 2 q := by
  simp only [fiveOd, armA_eq, armB_eq, armC_eq, armD_eq, armQ_eq, mem_union, mem_ofPred_eq]
  tauto

theorem b_le_of_mem_fiveOd {q : E4} (h : q ∈ fiveOd) : q.2.1 ≤ -1 := by
  rcases mem_fiveOd.1 h with h | h | h | h | h <;>
    first | exact b_le_of_armP h | exact b_le_of_armH h

theorem fst_mem_Icc_of_mem_fiveOd {q : E4} (h : q ∈ fiveOd) : q.1 ∈ Icc (0 : ℝ) 2 := by
  rcases mem_fiveOd.1 h with h | h | h | h | h
  · rw [h.1]; norm_num
  · rcases h.2.2 with h | h
    · rw [h.1]; norm_num
    · exact ⟨by linarith [h.2.1], h.2.2⟩
  · rw [h.1]; norm_num
  · rcases h.2.2 with h | h
    · rw [h.1]; norm_num
    · exact ⟨h.2.1, by linarith [h.2.2]⟩
  · rw [h.1]; norm_num

/-- Points of the 5-od at height `-1` are its five ends. -/
theorem eq_of_mem_fiveOd_b {q : E4} (h : q ∈ fiveOd) (hb : q.2.1 = -1) :
    q = (1, -1, 1, 0) ∨ q = (2, -1, 0, 0) ∨ q = (1, -1, -1, 0) ∨ q = (0, -1, 0, 0) ∨
      q = (1, -1, 2, 0) := by
  obtain ⟨a, b, c, d⟩ := q
  simp only at hb
  subst hb
  rcases mem_fiveOd.1 h with h | h | h | h | h
  · obtain ⟨h1, -, h3, h4⟩ := h
    simp only at h1 h3 h4
    rw [gA_of_le (by norm_num)] at h3
    left; simp [h1, h3, h4]
  · obtain ⟨h3, h4, ⟨h1, -⟩ | ⟨h2, -⟩⟩ := h
    · simp only at h1 h3 h4; right; left; simp [h1, h3, h4]
    · norm_num at h2
  · obtain ⟨h1, -, h3, h4⟩ := h
    simp only at h1 h3 h4
    rw [gA_of_le (by norm_num)] at h3
    right; right; left; simp [h1, h3, h4]
  · obtain ⟨h3, h4, ⟨h1, -⟩ | ⟨h2, -⟩⟩ := h
    · simp only at h1 h3 h4; right; right; right; left; simp [h1, h3, h4]
    · norm_num at h2
  · obtain ⟨h1, -, h3, h4⟩ := h
    simp only at h1 h3 h4
    rw [gA_of_le (by norm_num)] at h3
    right; right; right; right; simp [h1, h3, h4]

theorem psi_alpha_zero : psi (alpha 0) = 1 := by norm_num [alpha, psi]

theorem pt_zero (w : ℝ) : pt 0 w = (1, -1, w, 0) := by
  simp [pt, alpha, psi]; norm_num

/-- A page point in the 5-od is one of `A = pt 0 1`, `C = pt 0 (-1)`, `Q = pt 0 2`. -/
theorem pt_mem_fiveOd {s w : ℝ} (h : pt s w ∈ fiveOd) : s = 0 ∧ (w = 1 ∨ w = -1 ∨ w = 2) := by
  have hb : (pt s w).2.1 = -1 :=
    le_antisymm (b_le_of_mem_fiveOd h) (neg_one_le_b_of_mem_line (pt_mem_line s w))
  have ha := alpha_mem_Ioo s
  rcases eq_of_mem_fiveOd_b h hb with h' | h' | h' | h' | h' <;>
    have h1 := congrArg Prod.fst h' <;> have h3 := congrArg (fun q : E4 ↦ q.2.2.1) h' <;>
    simp only [pt_fst, pt_c] at h1 h3
  · have hs : s = 0 := alpha_injective (by rw [h1]; simp [alpha])
    subst hs; rw [psi_alpha_zero, one_mul] at h3; exact ⟨rfl, Or.inl h3⟩
  · linarith [ha.2]
  · have hs : s = 0 := alpha_injective (by rw [h1]; simp [alpha])
    subst hs; rw [psi_alpha_zero, one_mul] at h3; exact ⟨rfl, Or.inr (Or.inl h3)⟩
  · linarith [ha.1]
  · have hs : s = 0 := alpha_injective (by rw [h1]; simp [alpha])
    subst hs; rw [psi_alpha_zero, one_mul] at h3; exact ⟨rfl, Or.inr (Or.inr h3)⟩

theorem isCompact_segment4 (x y : E4) : IsCompact (segment ℝ x y) := by
  rw [segment_eq_image']; exact isCompact_Icc.image (by fun_prop)

theorem isCompact_arm (m : ℝ) : IsCompact {q | ArmP m q} := by
  rw [← arm_eq]; exact (isCompact_segment4 _ _).union (isCompact_segment4 _ _)

theorem isCompact_fiveOd : IsCompact fiveOd := by
  have h : ∀ x y z : E4, IsCompact (segment ℝ x y ∪ segment ℝ y z) :=
    fun _ _ _ ↦ (isCompact_segment4 _ _).union (isCompact_segment4 _ _)
  exact ((((h _ _ _).union (h _ _ _)).union (h _ _ _)).union (h _ _ _)).union (h _ _ _)

/-! ### Limit segments and closures of pages -/

theorem of_mem_segI {q : E4} (h : q ∈ segI) :
    q.1 = 0 ∧ q.2.1 ∈ Icc (-1 : ℝ) 1 ∧ q.2.2.1 = 0 ∧ q.2.2.2 = 0 := by
  obtain ⟨b, hb, rfl⟩ := h; exact ⟨rfl, hb, rfl, rfl⟩

theorem of_mem_segI' {q : E4} (h : q ∈ segI') :
    q.1 = 2 ∧ q.2.1 ∈ Icc (-1 : ℝ) 1 ∧ q.2.2.1 = 0 ∧ q.2.2.2 = 0 := by
  obtain ⟨b, hb, rfl⟩ := h; exact ⟨rfl, hb, rfl, rfl⟩

theorem isCompact_segI : IsCompact segI := isCompact_Icc.image (by fun_prop)
theorem isCompact_segI' : IsCompact segI' := isCompact_Icc.image (by fun_prop)

theorem Fmap_image_subset (V : Set ℝ) :
    Fmap '' (Sset ×ˢ V) ⊆ segI ∪ segI' ∪ ⋃ w ∈ V, line w := by
  rintro x ⟨⟨⟨a, b⟩, w⟩, ⟨⟨ha, hb, hab⟩, hw⟩, rfl⟩
  rcases eq_or_lt_of_le ha.1 with h0 | h0
  · subst h0; left; left; exact ⟨b, hb, by simp [Fmap, psi]⟩
  rcases eq_or_lt_of_le ha.2 with h2 | h2
  · subst h2; left; right; exact ⟨b, hb, by simp [Fmap, psi]⟩
  right
  have hI : a ∈ Ioo (0 : ℝ) 2 := ⟨h0, h2⟩
  refine mem_iUnion₂.2 ⟨w, hw, sInv a, ?_⟩
  change pt (sInv a) w = Fmap ((a, b), w)
  rw [pt_eq_Fmap, ← sigma_alpha, alpha_sInv hI, show b = sigma a from hab hI]

theorem line_subset_Fmap_image (w : ℝ) : line w ⊆ Fmap '' (Sset ×ˢ {w}) := by
  rintro _ ⟨s, rfl⟩
  exact ⟨((alpha s, -Real.cos (π * s)), w), ⟨mem_Sset_alpha s, rfl⟩, rfl⟩

/-- The closure of a page adds at most the two limit segments. -/
theorem closure_line_subset (w : ℝ) : closure (line w) ⊆ line w ∪ segI ∪ segI' := by
  have hc : IsCompact (Fmap '' (Sset ×ˢ {w})) :=
    (isCompact_Sset.prod isCompact_singleton).image continuous_Fmap
  refine (closure_minimal (line_subset_Fmap_image w) hc.isClosed).trans ?_
  refine (Fmap_image_subset {w}).trans ?_
  rintro x ((h | h) | h)
  · exact Or.inl (Or.inr h)
  · exact Or.inr h
  · obtain ⟨w', hw', hx⟩ := mem_iUnion₂.1 h
    rw [mem_singleton_iff.1 hw'] at hx
    exact Or.inl (Or.inl hx)

/-- Adding a page to a closed set containing both limit segments keeps it closed. -/
theorem isClosed_union_line {T : Set E4} (hT : IsClosed T) (hI : segI ∪ segI' ⊆ T) (w : ℝ) :
    IsClosed (T ∪ line w) := by
  rw [← closure_subset_iff_isClosed, closure_union, hT.closure_eq]
  refine union_subset subset_union_left ((closure_line_subset w).trans ?_)
  rintro x ((h | h) | h)
  · exact Or.inr h
  · exact Or.inl (hI (Or.inl h))
  · exact Or.inl (hI (Or.inr h))

/-! ### Compactness of the continuum -/

/-- The parameters of the bridges with even index. -/
noncomputable def brE (m : ℕ) : ℝ × ℝ × ℝ :=
  (alpha (sk (2 * m)), wPlus (2 * m), wMinus (2 * m))

/-- The parameters of the bridges with odd index. -/
noncomputable def brO (m : ℕ) : ℝ × ℝ × ℝ :=
  (alpha (sk (2 * m + 1)), wPlus (2 * m + 1), wMinus (2 * m + 1))

theorem even_two_mul' (m : ℕ) : Even (2 * m) := even_two_mul m
theorem not_even_two_mul_add_one (m : ℕ) : ¬Even (2 * m + 1) := Nat.not_even_bit1 m

theorem tendsto_brE : Tendsto brE atTop (𝓝 (2, 1, -1)) := by
  have h1 : (fun m : ℕ ↦ alpha (sk (2 * m))) =
      fun m : ℕ ↦ 2 - (1 / 2) * (1 / ((m : ℝ) + 1)) := by
    funext m; rw [alpha_sk_of_even (even_two_mul' m)]; push_cast; field_simp
  have h2 : (fun m : ℕ ↦ wPlus (2 * m)) = fun m : ℕ ↦ 1 + 1 / ((m : ℝ) + 1) := by
    funext m; simp [wPlus, even_two_mul' m, acc_even]
  have h3 : (fun m : ℕ ↦ wMinus (2 * m)) = fun m : ℕ ↦ -1 - 1 / ((m : ℝ) + 1) := by
    funext m; simp [wMinus, even_two_mul' m, acc_odd]
  refine Tendsto.prodMk_nhds ?_ (Tendsto.prodMk_nhds ?_ ?_)
  · rw [h1]
    simpa using (tendsto_const_nhds (x := (2 : ℝ))).sub (tendsto_inv_succ.const_mul (1 / 2 : ℝ))
  · rw [h2]; simpa using tendsto_inv_succ.const_add (1 : ℝ)
  · rw [h3]; simpa using (tendsto_const_nhds (x := (-1 : ℝ))).sub tendsto_inv_succ

theorem tendsto_brO : Tendsto brO atTop (𝓝 (0, 1, -1)) := by
  have hs : Tendsto (fun m : ℕ ↦ 1 / ((m : ℝ) + 1 + 1)) atTop (𝓝 0) := by
    have := tendsto_inv_succ.comp (tendsto_add_atTop_nat 1)
    refine this.congr fun m ↦ ?_
    simp
  have h1 : (fun m : ℕ ↦ alpha (sk (2 * m + 1))) =
      fun m : ℕ ↦ (1 / 2) * (1 / ((m : ℝ) + 1 + 1)) := by
    funext m; rw [alpha_sk_of_odd (not_even_two_mul_add_one m)]; push_cast; field_simp; ring
  have h2 : (fun m : ℕ ↦ wPlus (2 * m + 1)) = fun m : ℕ ↦ 1 + 1 / ((m : ℝ) + 1 + 1) := by
    funext m
    have : 2 * m + 1 + 1 = 2 * (m + 1) := by ring
    simp only [wPlus, not_even_two_mul_add_one m, ↓reduceIte, this, acc_even]; push_cast; ring
  have h3 : (fun m : ℕ ↦ wMinus (2 * m + 1)) = fun m : ℕ ↦ -1 - 1 / ((m : ℝ) + 1) := by
    funext m; simp [wMinus, not_even_two_mul_add_one m, acc_odd]
  refine Tendsto.prodMk_nhds ?_ (Tendsto.prodMk_nhds ?_ ?_)
  · rw [h1]; simpa using hs.const_mul (1 / 2 : ℝ)
  · rw [h2]; simpa using hs.const_add (1 : ℝ)
  · rw [h3]; simpa using (tendsto_const_nhds (x := (-1 : ℝ))).sub tendsto_inv_succ

/-- The parameter set of all bridges, with the two degenerate limits. -/
noncomputable def brSet : Set (ℝ × ℝ × ℝ) :=
  insert (2, 1, -1) (range brE) ∪ insert (0, 1, -1) (range brO)

theorem isCompact_brSet : IsCompact brSet :=
  tendsto_brE.isCompact_insert_range.union tendsto_brO.isCompact_insert_range

/-- The bridge map on parameters. -/
noncomputable def brMap (x : (ℝ × ℝ × ℝ) × ℝ) : E4 :=
  (x.1.1, 1, psi x.1.1 * ((x.1.2.1 + x.1.2.2) / 2 + (x.1.2.1 - x.1.2.2) / 2 * Real.cos x.2),
    psi x.1.1 * ((x.1.2.1 - x.1.2.2) / 2 * Real.sin x.2))

theorem continuous_brMap : Continuous brMap := by unfold brMap psi; fun_prop

theorem bridgePt_eq_brMap (k : ℕ) (θ : ℝ) :
    bridgePt k θ = brMap ((alpha (sk k), wPlus k, wMinus k), θ) := by
  simp only [bridgePt, brMap, cos_pi_sk, neg_neg]

theorem brMap_image_subset :
    brMap '' (brSet ×ˢ Icc 0 π) ⊆ (⋃ k, bridge k) ∪ segI ∪ segI' := by
  rintro _ ⟨⟨u, θ⟩, ⟨hu, hθ⟩, rfl⟩
  rcases hu with (rfl | ⟨m, rfl⟩) | (rfl | ⟨m, rfl⟩)
  · right; exact ⟨1, ⟨by norm_num, le_rfl⟩, by simp [brMap, psi]⟩
  · left; left; exact mem_iUnion.2 ⟨2 * m, θ, hθ, bridgePt_eq_brMap _ _⟩
  · left; right; exact ⟨1, ⟨by norm_num, le_rfl⟩, by simp [brMap, psi]⟩
  · left; left; exact mem_iUnion.2 ⟨2 * m + 1, θ, hθ, bridgePt_eq_brMap _ _⟩

theorem bridges_subset_brMap_image : (⋃ k, bridge k) ⊆ brMap '' (brSet ×ˢ Icc 0 π) := by
  intro x hx
  obtain ⟨k, θ, hθ, rfl⟩ := mem_iUnion.1 hx
  refine ⟨((alpha (sk k), wPlus k, wMinus k), θ), ⟨?_, hθ⟩, (bridgePt_eq_brMap k θ).symm⟩
  obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' k
  · exact Or.inl (Or.inr ⟨m, rfl⟩)
  · exact Or.inr (Or.inr ⟨m, rfl⟩)

theorem one_mem_W : (1 : ℝ) ∈ W := mem_insert _ _
theorem neg_one_mem_W : (-1 : ℝ) ∈ W := mem_insert_of_mem _ (mem_insert _ _)
theorem acc_mem_W (k : ℕ) : acc k ∈ W := mem_insert_of_mem _ (mem_insert_of_mem _ ⟨k, rfl⟩)

theorem countable_W : W.Countable :=
  ((countable_range acc).insert _).insert _

end Uac

open Uac

/-! ### Membership in the continuum -/

/-- The left limit segment lies in the continuum. -/
theorem segI_subset_Xset : segI ⊆ Xset := fun _ h ↦ Or.inl (Or.inl (Or.inl (Or.inl h)))

/-- The right limit segment lies in the continuum. -/
theorem segI'_subset_Xset : segI' ⊆ Xset := fun _ h ↦ Or.inl (Or.inl (Or.inl (Or.inr h)))

/-- The pieces of the continuum. -/
theorem mem_Xset {q : E4} : q ∈ Xset ↔ q ∈ segI ∨ q ∈ segI' ∨ (∃ w ∈ W, q ∈ line w) ∨
    (∃ k, q ∈ bridge k) ∨ q ∈ fiveOd := by
  simp only [Xset, mem_union, mem_iUnion, exists_prop, or_assoc]

/-- The continuum is compact. -/
theorem isCompact_Xset : IsCompact Xset := by
  have hK : IsCompact (Fmap '' Kset ∪ brMap '' (brSet ×ˢ Icc 0 π) ∪ fiveOd) :=
    ((isCompact_Kset.image continuous_Fmap).union
      ((isCompact_brSet.prod isCompact_Icc).image continuous_brMap)).union isCompact_fiveOd
  convert hK using 1
  apply Subset.antisymm
  · intro q hq
    rcases mem_Xset.1 hq with h | h | ⟨w, hw, h⟩ | ⟨k, h⟩ | h
    · exact Or.inl (Or.inl (Fmap_image_Kset ▸ Or.inl (Or.inl h)))
    · exact Or.inl (Or.inl (Fmap_image_Kset ▸ Or.inl (Or.inr h)))
    · exact Or.inl (Or.inl (Fmap_image_Kset ▸ Or.inr (mem_iUnion₂.2 ⟨w, hw, h⟩)))
    · exact Or.inl (Or.inr (bridges_subset_brMap_image (mem_iUnion.2 ⟨k, h⟩)))
    · exact Or.inr h
  · rintro q ((h | h) | h)
    · rw [Fmap_image_Kset] at h
      rcases h with (h | h) | h
      · exact segI_subset_Xset h
      · exact segI'_subset_Xset h
      · obtain ⟨w, hw, h⟩ := mem_iUnion₂.1 h
        exact line_subset_Xset hw h
    · rcases brMap_image_subset h with (h | h) | h
      · obtain ⟨k, h⟩ := mem_iUnion.1 h; exact bridge_subset_Xset k h
      · exact segI_subset_Xset h
      · exact segI'_subset_Xset h
    · exact fiveOd_subset_Xset h


end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum
