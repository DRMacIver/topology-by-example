/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.Resolved.Combs
import Mathlib.Tactic

/-!
# A monotonely refinable map between two different combs

Let `Y` be the comb over `[0,1]` with teeth of height `1/n` at the points `1/n`, `n ≥ 2`, and let
`X` be the comb over `[-1,1]` that consists of `Y` and of a copy of `Y` moved to the left by one.
The teeth of `X` accumulate at two points and those of `Y` at one point, so `X` and `Y` are not
homeomorphic. Let `r : X → Y` be the identity on `Y`, and let it take the other comb to the point
`(0,0)`. For given `k` a monotone map `g : X → Y` which is near to `r` is obtained as follows: the
part of `Y` over `[0, 1/(k+1)]` is shrunk to the point `(1/(k+1), 0)`, and the copy of `Y` on the
left is mapped onto this part by the homeomorphism `x ↦ x / (1 + k x)`, which takes `1/n` to
`1/(n+k)`. The fibres of `g` are points, except for one of diameter at most `1/(k+1)`. So `r` is
monotonely refinable. This answers a question of E. E. Grace, Problem 137 of the Houston Problem
Book.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Filter Topology unitInterval TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TwoCombs

open Combs HoustonAndNadlerContinua

/-- The positions of the teeth. -/
public noncomputable def c (n : ℕ) : ℝ := 1 / (n + 2)

public theorem c_pos (n : ℕ) : 0 < c n := by unfold c; positivity

public theorem c_lt_one (n : ℕ) : c n < 1 := by
  unfold c
  rw [div_lt_one (by positivity)]
  linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)]

public theorem tendsto_c : Tendsto c atTop (𝓝 0) := by
  have h := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp (tendsto_add_atTop_nat 1)
  refine h.congr fun n ↦ ?_
  simp only [comp_apply, c]
  push_cast
  congr 1
  ring

public theorem c_ne_of_irrational {u : ℝ} (hu : Irrational u) (n : ℕ) : u ≠ c n := by
  have h : c n = ((1 / (n + 2) : ℚ) : ℝ) := by unfold c; push_cast; rfl
  rw [h]; exact hu.ne_rat _

open Classical in
/-- The heights of the teeth of `Y`. -/
public noncomputable def φ (x : ℝ) : ℝ := if ∃ n, x = c n then x else 0

public theorem φ_c (n : ℕ) : φ (c n) = c n := ite_eq_left ⟨n, rfl⟩

public theorem φ_of_not {x : ℝ} (h : ¬ ∃ n, x = c n) : φ x = 0 := ite_eq_right h

private theorem φ_le {x : ℝ} (h : 0 ≤ x) : φ x ≤ x := by
  unfold φ; split_ifs
  · exact le_rfl
  · exact h

public theorem null_φ : Null φ := by
  refine ⟨fun x ↦ ?_, fun x ↦ ?_, fun ε hε ↦ ?_⟩
  · by_cases h : ∃ n, x = c n
    · obtain ⟨n, rfl⟩ := h; rw [φ_c]; exact (c_pos n).le
    · rw [φ_of_not h]
  · by_cases h : ∃ n, x = c n
    · obtain ⟨n, rfl⟩ := h; rw [φ_c]; exact (c_lt_one n).le
    · rw [φ_of_not h]; exact zero_le_one
  · obtain ⟨N, hN⟩ := eventually_atTop.1 (tendsto_c.eventually_lt_const hε)
    refine ((finite_Iio N).image c).subset fun x hx ↦ ?_
    by_cases h : ∃ n, x = c n
    · obtain ⟨n, rfl⟩ := h
      refine ⟨n, show n < N from not_le.1 fun hn ↦ ?_, rfl⟩
      have : ε ≤ c n := φ_c n ▸ hx
      exact absurd (hN n hn) (not_lt.2 this)
    · exact absurd (show ε ≤ 0 from φ_of_not h ▸ hx) (not_le.2 hε)

/-- Near a point other than zero there are no other teeth. -/
public theorem φ_isolated {s : ℝ} (hs : 0 < s) :
    ∃ δ > 0, ∀ x, x ≠ s → |x - s| < δ → φ x = 0 := by
  obtain ⟨δ, hδ, hiso⟩ := null_φ.isolate s (half_pos hs)
  refine ⟨min δ (s / 2), lt_min hδ (half_pos hs), fun x hne hx ↦ ?_⟩
  refine φ_of_not fun ⟨n, hn⟩ ↦ ?_
  have h1 := hiso x hne (hx.trans_le (min_le_left _ _))
  rw [hn, φ_c, ← hn] at h1
  linarith [(abs_lt.1 (hx.trans_le (min_le_right _ _))).1]

/-- The heights of the teeth of `X`. -/
private noncomputable def φ' (x : ℝ) : ℝ := if 0 < x then φ x else φ (x + 1)

private theorem φ'_pos {x : ℝ} (h : 0 < x) : φ' x = φ x := ite_eq_left h

private theorem φ'_nonpos {x : ℝ} (h : x ≤ 0) : φ' x = φ (x + 1) := ite_eq_right (not_lt.2 h)

private theorem φ'_zero : φ' 0 = 0 := by
  rw [φ'_nonpos le_rfl, zero_add]
  refine φ_of_not fun ⟨n, hn⟩ ↦ ?_
  exact (c_lt_one n).ne hn.symm

private theorem null_φ' : Null φ' := by
  refine ⟨fun x ↦ ?_, fun x ↦ ?_, fun ε hε ↦ ?_⟩
  · unfold φ'; split_ifs <;> exact null_φ.nonneg _
  · unfold φ'; split_ifs <;> exact null_φ.le_one _
  · refine ((null_φ.finite ε hε).union ((null_φ.finite ε hε).image (· - 1))).subset fun x hx ↦ ?_
    replace hx : ε ≤ φ' x := hx
    rcases lt_or_ge 0 x with h | h
    · rw [φ'_pos h] at hx; exact Or.inl hx
    · rw [φ'_nonpos h] at hx; exact Or.inr ⟨x + 1, hx, by ring⟩

private noncomputable abbrev Y : Set (ℝ × ℝ) := Comb 0 1 φ
private noncomputable abbrev X : Set (ℝ × ℝ) := Comb (-1) 1 φ'

private theorem snd_le {p : ℝ × ℝ} (hp : p ∈ X) (h : 0 ≤ p.1) : p.2 ≤ p.1 := by
  refine hp.2.2.trans ?_
  rcases h.eq_or_lt with h | h
  · rw [← h, φ'_zero]
  · rw [φ'_pos h]; exact φ_le h.le

section Approximation

variable (k : ℕ)

private noncomputable def q : ℝ := 1 / (k + 1)

private theorem q_pos : 0 < q k := by unfold q; positivity

/-- The denominator on the left. -/
private noncomputable def den (x : ℝ) : ℝ := 1 + k * max (x + 1) 0

private theorem den_pos (x : ℝ) : 0 < den k x := by
  unfold den
  have : 0 ≤ k * max (x + 1) 0 := mul_nonneg k.cast_nonneg (le_max_right _ _)
  linarith

private theorem den_eq {x : ℝ} (h : -1 ≤ x) : den k x = 1 + k * (x + 1) := by
  rw [den, max_eq_left (by linarith)]

private noncomputable def lam (x : ℝ) : ℝ := max 0 (min 1 ((k + 1) * (k + 2) * x - (k + 1)))

private noncomputable def left (p : ℝ × ℝ) : ℝ × ℝ := ((p.1 + 1) / den k p.1, p.2 / den k p.1)

private noncomputable def right (p : ℝ × ℝ) : ℝ × ℝ := (max p.1 (q k), p.2 * lam k p.1)

/-- The approximation. -/
private noncomputable def G (p : ℝ × ℝ) : ℝ × ℝ := if p.1 ≤ 0 then left k p else right k p

private theorem G_zero {p : ℝ × ℝ} (hp : p ∈ X) (h : p.1 = 0) :
    left k p = (q k, 0) ∧ right k p = (q k, 0) := by
  have h2 : p.2 = 0 := (h ▸ snd_le hp h.ge).antisymm hp.2.1
  constructor
  · unfold left
    rw [den_eq k (by linarith), h, h2, zero_add, zero_div, mul_one, q, add_comm (1 : ℝ)]
  · unfold right
    rw [h, h2, zero_mul, max_eq_right (q_pos k).le]

private theorem lam_eq_one {x : ℝ} (h : q k ≤ x) : lam k x = 1 := by
  have h1 : (0 : ℝ) < k + 1 := by positivity
  have h2 : 1 ≤ x * (k + 1) := (div_le_iff₀ h1).1 h
  have h3 : (1 : ℝ) ≤ (k + 1) * (k + 2) * x - (k + 1) := by nlinarith
  rw [lam, min_eq_left h3, max_eq_right zero_le_one]

private theorem snd_mul_lam {p : ℝ × ℝ} (hp : p ∈ X) (h0 : 0 < p.1) (h : p.1 < q k) :
    p.2 * lam k p.1 = 0 := by
  have h1 := hp.2.2
  rw [φ'_pos h0] at h1
  by_cases hc : ∃ n, p.1 = c n
  · obtain ⟨n, hn⟩ := hc
    have h2 : (k : ℝ) + 1 < n + 2 := by
      rw [hn] at h
      exact (one_div_lt_one_div (by positivity) (by positivity)).1 h
    have h3 : (k : ℝ) + 2 ≤ n + 2 := by
      have : k + 1 < n + 2 := by exact_mod_cast h2
      exact_mod_cast (by omega : k + 2 ≤ n + 2)
    have h4 : p.1 * (k + 2) ≤ 1 := by
      rw [hn, c, one_div, inv_mul_le_iff₀ (by positivity), mul_one]; exact h3
    have h5 : ((k : ℝ) + 1) * (k + 2) * p.1 - (k + 1) ≤ 0 := by
      nlinarith [(k.cast_nonneg : (0 : ℝ) ≤ k)]
    rw [lam, max_eq_left ((min_le_right _ _).trans h5), mul_zero]
  · rw [φ_of_not hc] at h1
    rw [h1.antisymm hp.2.1, zero_mul]

private theorem continuous_G : Continuous fun p : ↥X ↦ G k p.val := by
  have h0 (x : ℝ) : den k x ≠ 0 := (den_pos k x).ne'
  have h1 : Continuous (den k) := by unfold den; fun_prop
  have h2 : Continuous (left k) := by
    unfold left
    exact ((by fun_prop : Continuous fun p : ℝ × ℝ ↦ p.1 + 1).div (by fun_prop) fun p ↦ h0 _).prodMk
      (continuous_snd.div (by fun_prop) fun p ↦ h0 _)
  have h3 : Continuous (right k) := by unfold right lam; fun_prop
  refine Continuous.if_le (h2.comp continuous_subtypeVal) (h3.comp continuous_subtypeVal)
    (by fun_prop) continuous_const fun p hp ↦ ?_
  rw [(G_zero k p.property hp).1, (G_zero k p.property hp).2]

/-- The three parts of the space. -/
private theorem G_cases {p : ℝ × ℝ} (hp : p ∈ X) :
    (p.1 < 0 ∧ G k p = left k p ∧ (G k p).1 < q k) ∨
    ((0 ≤ p.1 ∧ p.1 ≤ q k ∧ (p.1 = q k → p.2 = 0)) ∧ G k p = (q k, 0)) ∨
    (q k ≤ p.1 ∧ G k p = p) := by
  rcases lt_trichotomy p.1 0 with h | h | h
  · have h1 : G k p = left k p := ite_eq_left h.le
    refine Or.inl ⟨h, h1, ?_⟩
    rw [h1]
    change (p.1 + 1) / den k p.1 < 1 / (k + 1)
    rw [div_lt_div_iff₀ (den_pos k _) (by positivity), den_eq k hp.1.1]
    nlinarith
  · refine Or.inr (Or.inl ⟨⟨h.ge, h ▸ (q_pos k).le, fun h' ↦ ?_⟩, ?_⟩)
    · exact absurd (h.symm.trans h') (q_pos k).ne
    · rw [G, ite_eq_left h.le, (G_zero k hp h).1]
  · have h1 : G k p = right k p := ite_eq_right (not_le.2 h)
    rcases lt_or_ge p.1 (q k) with h2 | h2
    · refine Or.inr (Or.inl ⟨⟨h.le, h2.le, fun h' ↦ absurd h' h2.ne⟩, ?_⟩)
      rw [h1, right, snd_mul_lam k hp h h2, max_eq_right h2.le]
    · refine Or.inr (Or.inr ⟨h2, ?_⟩)
      rw [h1, right, lam_eq_one k h2, mul_one, max_eq_left h2]

private theorem left_tooth (n : ℕ) : c n / (1 + k * c n) = c (n + k) := by
  unfold c; push_cast; field_simp; ring

private theorem q_mem : (q k, (0 : ℝ)) ∈ Y := by
  refine base_mem null_φ ⟨(q_pos k).le, ?_⟩
  rw [q, div_le_one (by positivity)]
  linarith [(k.cast_nonneg : (0 : ℝ) ≤ k)]

private theorem G_mem {p : ℝ × ℝ} (hp : p ∈ X) : G k p ∈ Y := by
  rcases G_cases k hp with ⟨h, h1, h2⟩ | ⟨-, h⟩ | ⟨h, h1⟩
  · have h3 := den_pos k p.1
    have h4 : 0 ≤ (G k p).1 := by
      rw [h1]; exact div_nonneg (by linarith [hp.1.1]) h3.le
    refine ⟨⟨h4, h2.le.trans (q_mem k).1.2⟩, ?_, ?_⟩
    · rw [h1]; exact div_nonneg hp.2.1 h3.le
    · have h5 := hp.2.2
      rw [φ'_nonpos h.le] at h5
      by_cases hc : ∃ n, p.1 + 1 = c n
      · obtain ⟨n, hn⟩ := hc
        rw [hn, φ_c] at h5
        rw [h1]
        change p.2 / den k p.1 ≤ φ ((p.1 + 1) / den k p.1)
        rw [den_eq k hp.1.1, hn, left_tooth, φ_c, ← left_tooth]
        have : 0 < 1 + k * c n := by rw [← hn, ← den_eq k hp.1.1]; exact h3
        exact div_le_div_of_nonneg_right h5 this.le
      · rw [φ_of_not hc] at h5
        rw [h1]
        change p.2 / den k p.1 ≤ _
        rw [h5.antisymm hp.2.1, zero_div]; exact null_φ.nonneg _
  · rw [h]; exact q_mem k
  · rw [h1]
    have h2 : 0 < p.1 := (q_pos k).trans_le h
    exact ⟨⟨h2.le, hp.1.2⟩, hp.2.1, φ'_pos h2 ▸ hp.2.2⟩

private noncomputable def g (p : ↥X) : ↥Y := ⟨G k p.val, G_mem k p.property⟩

private theorem g_surjective : Surjective (g k) := by
  rintro ⟨⟨s, y⟩, ⟨hs0, hs1⟩, hy0, hy⟩
  replace hs0 : 0 ≤ s := hs0
  replace hs1 : s ≤ 1 := hs1
  replace hy0 : 0 ≤ y := hy0
  replace hy : y ≤ φ s := hy
  rcases lt_or_ge s (q k) with h | h
  · have h1 : s * (k + 1) < 1 := (lt_div_iff₀ (by positivity)).1 h
    have h2 : 0 < 1 - k * s := by linarith
    -- the preimage lies on the left
    have h3 : s / (1 - k * s) < 1 := (div_lt_one h2).2 (by linarith)
    have h4 : 0 ≤ s / (1 - k * s) := div_nonneg hs0 h2.le
    have h5 : 1 + k * (s / (1 - k * s)) = 1 / (1 - k * s) := by field_simp; ring
    have hp : (s / (1 - k * s) - 1, y / (1 - k * s)) ∈ X := by
      refine ⟨⟨by linarith, by linarith⟩, div_nonneg hy0 h2.le, ?_⟩
      change y / (1 - k * s) ≤ φ' (s / (1 - k * s) - 1)
      rw [φ'_nonpos (by linarith), sub_add_cancel]
      by_cases hc : ∃ n, s = c n
      · obtain ⟨n, rfl⟩ := hc
        rw [φ_c] at hy
        have h6 : (k : ℝ) + 1 < n + 2 := by
          exact (one_div_lt_one_div (by positivity) (by positivity)).1 h
        obtain ⟨m, rfl⟩ : ∃ m, n = m + k := by
          have : k + 1 < n + 2 := by exact_mod_cast h6
          exact ⟨n - k, by omega⟩
        have h7 : c (m + k) / (1 - k * c (m + k)) = c m := by
          rw [div_eq_iff h2.ne']
          unfold c; push_cast; field_simp; ring
        rw [h7, φ_c, ← h7]
        exact div_le_div_of_nonneg_right hy h2.le
      · rw [φ_of_not hc] at hy
        rw [hy.antisymm hy0, zero_div]; exact null_φ.nonneg _
    refine ⟨⟨_, hp⟩, Subtype.ext ?_⟩
    change G k _ = _
    rw [G, ite_eq_left (by change s / (1 - k * s) - 1 ≤ 0; linarith), left,
      den_eq k (by change -1 ≤ s / (1 - k * s) - 1; linarith)]
    simp only [sub_add_cancel]
    rw [h5]
    have h6 (v : ℝ) : v / (1 - k * s) / (1 / (1 - k * s)) = v := by
      rw [div_div_div_cancel_right₀ h2.ne', div_one]
    rw [h6, h6]
  · have h1 : 0 < s := (q_pos k).trans_le h
    have hp : (s, y) ∈ X := ⟨⟨by linarith, hs1⟩, hy0, (φ'_pos h1).symm ▸ hy⟩
    refine ⟨⟨_, hp⟩, Subtype.ext ?_⟩
    rcases G_cases k hp with ⟨h2, -⟩ | ⟨⟨-, h2, h3⟩, h4⟩ | ⟨-, h2⟩
    · exact absurd h2 (not_lt.2 h1.le)
    · have h5 : s = q k := h2.antisymm h
      have h6 : y = 0 := h3 h5
      change G k (s, y) = (s, y)
      rw [h4, h5, h6]
    · exact h2

/-- Points with the same image are equal or belong to the part that is shrunk. -/
private theorem G_eq {p p' : ℝ × ℝ} (hp : p ∈ X) (hp' : p' ∈ X) (h : G k p = G k p')
    (hne : G k p ≠ (q k, 0)) : p = p' := by
  rcases G_cases k hp with ⟨h0, h1, h2⟩ | ⟨-, h1⟩ | ⟨h0, h1⟩
  · rcases G_cases k hp' with ⟨h0', h1', h2'⟩ | ⟨-, h1'⟩ | ⟨h0', h1'⟩
    · rw [h1, h1'] at h
      have e1 : (p.1 + 1) / den k p.1 = (p'.1 + 1) / den k p'.1 := congrArg Prod.fst h
      have e2 : p.2 / den k p.1 = p'.2 / den k p'.1 := congrArg Prod.snd h
      rw [div_eq_div_iff (den_pos k _).ne' (den_pos k _).ne', den_eq k hp.1.1,
        den_eq k hp'.1.1] at e1
      have e3 : p.1 = p'.1 := by linarith
      rw [e3] at e2
      exact Prod.ext e3 ((div_left_inj₀ (den_pos k _).ne').1 e2)
    · exact absurd (h.trans h1') hne
    · rw [h, h1'] at h2; exact absurd h2 (not_lt.2 h0')
  · exact absurd h1 hne
  · rcases G_cases k hp' with ⟨h0', h1', h2'⟩ | ⟨-, h1'⟩ | ⟨h0', h1'⟩
    · rw [← h, h1] at h2'; exact absurd h2' (not_lt.2 h0)
    · exact absurd (h.trans h1') hne
    · rw [← h1, h, h1']

private theorem isMonotoneMap_g : IsMonotoneMap (g k) := by
  refine ⟨Continuous.subtype_mk (continuous_G k) _, g_surjective k, fun z ↦ ?_⟩
  obtain ⟨p, hp⟩ := g_surjective k z
  refine ⟨⟨p, hp⟩, ?_⟩
  by_cases hz : z.val = (q k, 0)
  · -- the part that is shrunk
    have himg : Subtype.val '' (g k ⁻¹' {z}) =
        {p : ℝ × ℝ | p ∈ X ∧ 0 ≤ p.1 ∧ p.1 ≤ q k ∧ (p.1 = q k → p.2 = 0)} := by
      ext p
      constructor
      · rintro ⟨p, hp, rfl⟩
        have h1 : G k p.val = (q k, 0) := (congrArg Subtype.val hp).trans hz
        refine ⟨p.property, ?_⟩
        rcases G_cases k p.property with ⟨-, -, h2⟩ | ⟨h2, -⟩ | ⟨h2, h3⟩
        · rw [h1] at h2; exact absurd h2 (lt_irrefl _)
        · exact h2
        · have h4 : p.val = (q k, 0) := h3.symm.trans h1
          rw [h4]; exact ⟨(q_pos k).le, le_rfl, fun _ ↦ rfl⟩
      · rintro ⟨hp, h0, h1, h2⟩
        refine ⟨⟨p, hp⟩, Subtype.ext (Eq.trans ?_ hz.symm), rfl⟩
        change G k p = _
        rcases G_cases k hp with ⟨h3, -⟩ | ⟨-, h3⟩ | ⟨h3, h4⟩
        · exact absurd h3 (not_lt.2 h0)
        · exact h3
        · have h5 := h1.antisymm h3
          rw [h4]; exact Prod.ext h5 (h2 h5)
    rw [← IsInducing.subtypeVal.isPreconnected_image, himg]
    refine isPreconnected_of_down (fun p hp ↦ hp.1.2.1) (fun p hp y hy hy' ↦
      ⟨⟨hp.1.1, hy, hy'.trans hp.1.2.2⟩, hp.2.1, hp.2.2.1, fun h ↦ ?_⟩) ?_
    · exact (hy'.trans (hp.2.2.2 h).le).antisymm hy
    · convert! isPreconnected_Icc (a := (0 : ℝ)) (b := q k) using 1
      ext x
      constructor
      · exact fun h ↦ ⟨h.2.1, h.2.2.1⟩
      · exact fun h ↦ ⟨base_mem null_φ' ⟨by linarith [h.1], h.2.trans (q_mem k).1.2⟩, h.1, h.2,
          fun _ ↦ rfl⟩
  · refine Set.Subsingleton.isPreconnected fun p hp p' hp' ↦ ?_
    have h1 : G k p.val = z.val := congrArg Subtype.val hp
    have h2 : G k p'.val = z.val := congrArg Subtype.val hp'
    exact Subtype.ext (G_eq k p.property p'.property (h1.trans h2.symm) (h1 ▸ hz))

private theorem dist_box {u v : ℝ × ℝ} (hu : u.1 ∈ Icc 0 (q k)) (hu' : u.2 ∈ Icc 0 (q k))
    (hv : v.1 ∈ Icc 0 (q k)) (hv' : v.2 ∈ Icc 0 (q k)) : dist u v ≤ q k := by
  rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
  exact max_le (abs_sub_le_iff.2 ⟨by linarith [hu.2, hv.1], by linarith [hu.1, hv.2]⟩)
    (abs_sub_le_iff.2 ⟨by linarith [hu'.2, hv'.1], by linarith [hu'.1, hv'.2]⟩)

private theorem dist_fibre {p p' : ↥X} (h : g k p = g k p') : dist p p' ≤ q k := by
  have h1 : G k p.val = G k p'.val := congrArg Subtype.val h
  by_cases hz : G k p.val = (q k, 0)
  · have box {p : ℝ × ℝ} (hp : p ∈ X) (hz : G k p = (q k, 0)) :
        p.1 ∈ Icc 0 (q k) ∧ p.2 ∈ Icc 0 (q k) := by
      rcases G_cases k hp with ⟨-, -, h2⟩ | ⟨h2, -⟩ | ⟨h2, h3⟩
      · rw [hz] at h2; exact absurd h2 (lt_irrefl _)
      · exact ⟨⟨h2.1, h2.2.1⟩, hp.2.1, (snd_le hp h2.1).trans h2.2.1⟩
      · rw [h3.symm.trans hz]
        exact ⟨⟨(q_pos k).le, le_rfl⟩, ⟨le_rfl, (q_pos k).le⟩⟩
    have h2 := box p.property hz
    have h3 := box p'.property (h1 ▸ hz)
    exact dist_box k h2.1 h2.2 h3.1 h3.2
  · rw [Subtype.ext (G_eq k p.property p'.property h1 hz), dist_self]; exact (q_pos k).le

end Approximation

private noncomputable def R (p : ℝ × ℝ) : ℝ × ℝ := (max p.1 0, min p.2 (max p.1 0))

private theorem R_nonneg {p : ℝ × ℝ} (hp : p ∈ X) (h : 0 ≤ p.1) : R p = p := by
  unfold R
  rw [max_eq_left h, min_eq_left (snd_le hp h)]

private theorem R_nonpos {p : ℝ × ℝ} (hp : p ∈ X) (h : p.1 ≤ 0) : R p = (0, 0) := by
  unfold R
  rw [max_eq_right h, min_eq_right hp.2.1]

private theorem R_mem {p : ℝ × ℝ} (hp : p ∈ X) : R p ∈ Y := by
  rcases le_or_gt p.1 0 with h | h
  · rw [R_nonpos hp h]; exact base_mem null_φ ⟨le_rfl, zero_le_one⟩
  · rw [R_nonneg hp h.le]; exact ⟨⟨h.le, hp.1.2⟩, hp.2.1, φ'_pos h ▸ hp.2.2⟩

private noncomputable def r (p : ↥X) : ↥Y := ⟨R p.val, R_mem p.property⟩

private theorem continuous_r : Continuous r :=
  Continuous.subtype_mk (by unfold R; fun_prop) _

private theorem r_surjective : Surjective r := by
  rintro ⟨z, hz⟩
  rcases hz.1.1.eq_or_lt with h | h
  · have h1 : z = (0, 0) := Prod.ext h.symm (by
      have := hz.2.2
      rw [← h, φ_of_not fun ⟨n, hn⟩ ↦ (c_pos n).ne hn] at this
      exact this.antisymm hz.2.1)
    have hp : ((0 : ℝ), (0 : ℝ)) ∈ X := base_mem null_φ' ⟨by norm_num, zero_le_one⟩
    exact ⟨⟨_, hp⟩, Subtype.ext ((R_nonneg hp le_rfl).trans h1.symm)⟩
  · have hp : z ∈ X := ⟨⟨by linarith, hz.1.2⟩, hz.2.1, (φ'_pos h).symm ▸ hz.2.2⟩
    exact ⟨⟨_, hp⟩, Subtype.ext (R_nonneg hp h.le)⟩

private theorem dist_g_r (k : ℕ) (p : ↥X) : dist (g k p) (r p) ≤ q k := by
  change dist (G k p.val) (R p.val) ≤ q k
  have hq := (q_pos k).le
  rcases G_cases k p.property with ⟨h, h1, h2⟩ | ⟨h, h1⟩ | ⟨h, h1⟩
  · rw [R_nonpos p.property h.le]
    have h3 := G_mem k p.property
    exact dist_box k ⟨h3.1.1, h2.le⟩ ⟨h3.2.1, h3.2.2.trans ((φ_le h3.1.1).trans h2.le)⟩
      ⟨le_rfl, hq⟩ ⟨le_rfl, hq⟩
  · rw [h1, R_nonneg p.property h.1]
    exact dist_box k ⟨hq, le_rfl⟩ ⟨le_rfl, hq⟩ ⟨h.1, h.2.1⟩
      ⟨p.property.2.1, (snd_le p.property h.1).trans h.2.1⟩
  · rw [h1, R_nonneg p.property (hq.trans h), dist_self]; exact hq

private theorem isMonotonelyRefinable_r : IsMonotonelyRefinable r := by
  refine ⟨continuous_r, r_surjective, fun ε hε ↦ ?_⟩
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
  exact ⟨g k, isMonotoneMap_g k, fun p ↦ (dist_g_r k p).trans_lt hk,
    fun z p p' h h' ↦ (dist_fibre k (h.trans h'.symm)).trans_lt hk⟩

/-- Ramification points of `Y` accumulate only at the end of the base. -/
private theorem Y_isolated {z : ↥Y} (hz : z.val ≠ (0, 0)) :
    ∃ U : Set ↥Y, IsOpen U ∧ z ∈ U ∧ ∀ w ∈ U, w ≠ z → ¬ Opit2Ch18To37.IsRamificationPoint w := by
  have h0 : 0 < z.val.1 := by
    refine lt_of_le_of_ne z.property.1.1 fun h ↦ hz (Prod.ext h.symm ?_)
    have := z.property.2.2
    rw [← h, φ_of_not fun ⟨n, hn⟩ ↦ (c_pos n).ne hn] at this
    exact this.antisymm z.property.2.1
  obtain ⟨δ₁, hδ₁, hiso⟩ := null_φ.isolate z.val.1 (half_pos h0)
  obtain ⟨δ, hδ, h1, h2⟩ : ∃ δ > 0, δ ≤ δ₁ ∧ δ ≤ z.val.1 / 2 :=
    ⟨min δ₁ (z.val.1 / 2), lt_min hδ₁ (half_pos h0), min_le_left _ _, min_le_right _ _⟩
  have hflat (x : ℝ) (hne : x ≠ z.val.1) (hx : |x - z.val.1| < δ) : φ x = 0 := by
    by_contra hcon
    have h3 : ∃ n, x = c n := by
      by_contra h; exact hcon (φ_of_not h)
    obtain ⟨n, rfl⟩ := h3
    have h4 := hiso _ hne (hx.trans_le h1)
    rw [φ_c] at h4
    linarith [(abs_lt.1 hx).1]
  have hopen : IsOpen {w : ↥Y | |w.val.1 - z.val.1| < δ} :=
    isOpen_lt (by fun_prop) continuous_const
  by_cases hy : z.val.2 = 0
  · refine ⟨_, hopen, show |z.val.1 - z.val.1| < δ by simpa using hδ, fun w hw hwz ↦ ?_⟩
    replace hw : |w.val.1 - z.val.1| < δ := hw
    by_cases hx : w.val.1 = z.val.1
    · refine not_isRamificationPoint_tooth null_φ (lt_of_le_of_ne w.property.2.1 fun h ↦ hwz ?_)
      exact Subtype.ext (Prod.ext hx (h.symm.trans hy.symm))
    · have h3 : 0 < min (δ - |w.val.1 - z.val.1|) |w.val.1 - z.val.1| :=
        lt_min (sub_pos.2 hw) (abs_pos.2 (sub_ne_zero.2 hx))
      refine not_isRamificationPoint_flat h3 fun x hx' ↦ hflat x ?_ ?_
      · rintro rfl
        rw [abs_sub_comm] at hx'
        exact absurd (hx'.trans_le (min_le_right _ _)) (lt_irrefl _)
      · have h4 := hx'.trans_le (min_le_left _ _)
        have h5 := abs_sub_le x w.val.1 z.val.1
        linarith
  · have hopen' : IsOpen {w : ↥Y | 0 < w.val.2} := isOpen_lt continuous_const (by fun_prop)
    exact ⟨_, hopen', lt_of_le_of_ne z.property.2.1 (Ne.symm hy), fun w hw _ ↦
      not_isRamificationPoint_tooth null_φ hw⟩

/-- A limit of ramification points in `X`. -/
private theorem X_limit {x₀ : ℝ} (h0 : x₀ = 0 ∨ x₀ = -1) {U : Set ↥X} (hU : IsOpen U)
    (h : (⟨(x₀, 0), base_mem null_φ' (by rcases h0 with rfl | rfl <;> norm_num)⟩ : ↥X) ∈ U) :
    ∃ w ∈ U, w.val.1 ≠ x₀ ∧ Opit2Ch18To37.IsRamificationPoint w := by
  have hx₀ : x₀ ∈ Icc (-1 : ℝ) 0 := by rcases h0 with rfl | rfl <;> norm_num
  have hmem (n : ℕ) : x₀ + c n ∈ Ioo (-1 : ℝ) 1 :=
    ⟨by linarith [hx₀.1, c_pos n], by linarith [hx₀.2, c_lt_one n]⟩
  let w (n : ℕ) : ↥X := ⟨(x₀ + c n, 0), base_mem null_φ' (Ioo_subset_Icc_self (hmem n))⟩
  have hw : Tendsto w atTop
      (𝓝 ⟨(x₀, 0), base_mem null_φ' (by rcases h0 with rfl | rfl <;> norm_num)⟩) := by
    refine tendsto_subtype_rng.2 (Tendsto.prodMk_nhds ?_ tendsto_const_nhds)
    simpa using tendsto_const_nhds (x := x₀) |>.add tendsto_c
  obtain ⟨n, hn⟩ := (hw.eventually_mem (hU.mem_nhds h)).exists
  refine ⟨w n, hn, ?_, isRamificationPoint null_φ' (z := w n) rfl (hmem n).1 (hmem n).2 ?_⟩
  · change x₀ + c n ≠ x₀
    linarith [c_pos n]
  · change 0 < φ' (x₀ + c n)
    rcases h0 with rfl | rfl
    · rw [zero_add, φ'_pos (c_pos n), φ_c]; exact c_pos n
    · rw [φ'_nonpos (by linarith [c_lt_one n]), show -1 + c n + 1 = c n by ring, φ_c]
      exact c_pos n

private theorem not_homeomorphic : IsEmpty (↥X ≃ₜ ↥Y) := by
  refine ⟨fun h ↦ ?_⟩
  let p (x₀ : ℝ) (h0 : x₀ = 0 ∨ x₀ = -1) : ↥X :=
    ⟨(x₀, 0), base_mem null_φ' (by rcases h0 with rfl | rfl <;> norm_num)⟩
  have key (x₀ : ℝ) (h0 : x₀ = 0 ∨ x₀ = -1) : (h (p x₀ h0)).val = (0, 0) := by
    by_contra hne
    obtain ⟨U, hU, hzU, hUw⟩ := Y_isolated hne
    obtain ⟨w, hw, hwx, hwr⟩ := X_limit h0 (hU.preimage h.continuous) hzU
    refine hUw (h w) hw (fun he ↦ hwx ?_) (image_isRamificationPoint h.isEmbedding hwr)
    exact congrArg (fun z : ↥X ↦ z.val.1) (h.injective he)
  have h1 : p 0 (Or.inl rfl) = p (-1) (Or.inr rfl) :=
    h.injective (Subtype.ext ((key 0 (Or.inl rfl)).trans (key (-1) (Or.inr rfl)).symm))
  have h2 : (0 : ℝ) = -1 := congrArg (fun z : ↥X ↦ z.val.1) h1
  norm_num at h2

/-- **TBE-OP-4439.** There is a monotonely refinable map between two regular curves of finite order
that are not homeomorphic. -/
public theorem op4439 : GraceMonotonelyRefinableMapBetweenDistinctRegularCurves := by
  have hreg {a b : ℝ} {ψ : ℝ → ℝ} (hψ : Null ψ) (hab : a < b) :
      IsRegularCurveFiniteOrder ↥(Comb a b ψ) := by
    refine ⟨isMetricContinuum hψ hab, fun z ↦ ⟨3, fun W hW hz ↦ ?_⟩⟩
    obtain ⟨U, hU, hzU, hUW, -, hf, hc, -⟩ := exists_nbhd hψ z hW hz
    exact ⟨U, hU, hzU, hUW, hf, hc⟩
  exact ⟨↥X, ↥Y, inferInstance, inferInstance, r, hreg null_φ' (by norm_num),
    hreg null_φ zero_lt_one, isMonotonelyRefinable_r, not_homeomorphic⟩

end TopologyByExample.OpenProblems.Resolved.TwoCombs
