/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.StringMeasure.Points
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Relative measures along a random point

A density assigns to each finite binary sequence `u` a number `d u` between zero and one, the
relative measure of some set in the interval given by `u`. So `d u` is the mean of the values at the
two extensions of `u` by one term. We consider points `a` of the Cantor space which pass all sets of
strings of finite weight in a family closed under arithmetical definitions.

Let the densities `D k` converge to `d`, and let the values of `d` along `a` be bounded away from
one. We show that the values of `D k` along `a` are bounded away from one for infinitely many `k`.
Moreover, if the total measures of the densities `D n` are at most `2⁻ⁿ`, up to a constant, then
their values along `a` are uniformly small for almost all `n`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.RandomKept

open PartitionTight RandomGuess Encodable
open scoped ENNReal

/-- The powers of one half are arbitrarily small. -/
theorem exists_pow_lt {e : ℝ} (he : 0 < e) : ∃ n : ℕ, (2⁻¹ : ℝ) ^ n < e :=
  exists_pow_lt_of_lt_one he (by norm_num)

/-- Comparison of real numbers up to multiples of the powers of one half. -/
theorem le_of_pow {a b c : ℝ} (hc : 0 < c) (h : ∀ n : ℕ, a ≤ b + c * 2⁻¹ ^ n) : a ≤ b := by
  refine le_of_forall_pos_le_add fun e he ↦ ?_
  obtain ⟨n, hn⟩ := exists_pow_lt (div_pos he hc)
  have h1 := (lt_div_iff₀ hc).mp hn
  linarith [h n]

/-- A martingale on the binary tree with values between zero and one. -/
structure IsDensity (d : Str → ℝ) : Prop where
  nonneg : ∀ u, 0 ≤ d u
  le_one : ∀ u, d u ≤ 1
  split : ∀ u, d (u ++ [false]) + d (u ++ [true]) = 2 * d u

/-- The values of the density along the point are bounded away from one, from some level on. -/
def Below (d : Str → ℝ) (a : ℕ → Bool) : Prop := ∃ c < 1, ∃ l₀ : ℕ, ∀ l ≥ l₀, d (seg a l) ≤ c

/-- The point passes all sets of finite weight in the family. -/
def RandomOver (𝒱 : Set (Set ℕ)) (a : ℕ → Bool) : Prop :=
  ∀ E : Set Str, (Ar 𝒱 fun s ↦ s ∈ E) → weight E ≠ ∞ → Passes a E

variable {𝒱 : Set (Set ℕ)} {d d' : Str → ℝ} {D : ℕ → Str → ℝ} {a : ℕ → Bool} {u : Str} {T : Set Str}
  {q : ℝ}

/-! ### Weights -/

/-- No member of the set extends another one. -/
def Antichain (T : Set Str) : Prop := ∀ s ∈ T, ∀ t ∈ T, s <+: t → s = t

private theorem prefix_cases {s u : Str} (h : u <+: s) (hne : u ≠ s) :
    ∃ b : Bool, u ++ [b] <+: s := by
  obtain ⟨t, rfl⟩ := h
  cases t with
  | nil => simp at hne
  | cons b t => exact ⟨b, t, by simp⟩

private theorem sum_le (hd : IsDensity d) (n : ℕ) : ∀ (u : Str) (F : Finset Str),
    Antichain (F : Set Str) → (∀ s ∈ F, u <+: s ∧ s.length ≤ u.length + n) →
      ∑ s ∈ F, d s * 2⁻¹ ^ s.length ≤ d u * 2⁻¹ ^ u.length := by
  classical
  have hpos (s : Str) : 0 ≤ d s * (2⁻¹ : ℝ) ^ s.length := mul_nonneg (hd.nonneg s) (by positivity)
  induction n with
  | zero =>
    intro u F _ hF
    have : F ⊆ {u} := fun s hs ↦ by
      obtain ⟨h1, h2⟩ := hF s hs
      exact Finset.mem_singleton.mpr (h1.eq_of_length_le h2).symm
    exact (Finset.sum_le_sum_of_subset_of_nonneg this fun s _ _ ↦ hpos s).trans (by simp)
  | succ n ih =>
    intro u F hA hF
    by_cases hu : u ∈ F
    · have : F ⊆ {u} := fun s hs ↦ Finset.mem_singleton.mpr (hA u hu s hs (hF s hs).1).symm
      exact (Finset.sum_le_sum_of_subset_of_nonneg this fun s _ _ ↦ hpos s).trans (by simp)
    have key (b : Bool) (F' : Finset Str) (hF' : F' ⊆ F) (h : ∀ s ∈ F', u ++ [b] <+: s) :
        ∑ s ∈ F', d s * 2⁻¹ ^ s.length ≤ d (u ++ [b]) * 2⁻¹ ^ (u.length + 1) := by
      have := ih (u ++ [b]) F' (fun s hs t ht ↦ hA s (hF' hs) t (hF' ht)) fun s hs ↦
        ⟨h s hs, by have := (hF s (hF' hs)).2; simp; omega⟩
      simpa using this
    have h0 := key false _ (Finset.filter_subset (fun s ↦ u ++ [false] <+: s) F) fun s hs ↦
      (Finset.mem_filter.mp hs).2
    have h1 := key true _ (Finset.filter_subset (fun s ↦ ¬ u ++ [false] <+: s) F) fun s hs ↦ by
      obtain ⟨hs, hn⟩ := Finset.mem_filter.mp hs
      obtain ⟨b, hb⟩ := prefix_cases (hF s hs).1 fun h ↦ hu (h ▸ hs)
      cases b with
      | false => exact (hn hb).elim
      | true => exact hb
    rw [← Finset.sum_filter_add_sum_filter_not F fun s ↦ u ++ [false] <+: s]
    refine (add_le_add h0 h1).trans (le_of_eq ?_)
    rw [← add_mul, hd.split, pow_succ]
    ring

/-- The weight of an antichain of extensions of `u` on which the density is at least `q`. -/
theorem weight_antichain_le (hd : IsDensity d) (hq : 0 < q) (hA : Antichain T)
    (hT : ∀ s ∈ T, u <+: s ∧ q ≤ d s) :
    weight T ≤ ENNReal.ofReal (d u / q) * 2⁻¹ ^ u.length := by
  classical
  have hp (n : ℕ) : (2⁻¹ : ℝ≥0∞) ^ n = ENNReal.ofReal (2⁻¹ ^ n) := by
    rw [ENNReal.ofReal_pow (by norm_num), ENNReal.ofReal_inv_of_pos (by norm_num)]
    simp
  unfold weight
  rw [tsum_eq_iSup_sum, iSup_le_iff]
  intro F
  let F' := F.filter (· ∈ T)
  have h1 : ∑ s ∈ F, T.indicator (fun s ↦ (2⁻¹ : ℝ≥0∞) ^ s.length) s =
      ENNReal.ofReal (∑ s ∈ F', 2⁻¹ ^ s.length) := by
    rw [ENNReal.ofReal_sum_of_nonneg fun _ _ ↦ by positivity, Finset.sum_filter]
    exact Finset.sum_congr rfl fun s _ ↦ by simp only [Set.indicator_apply, hp]
  rw [h1, hp, ← ENNReal.ofReal_mul (div_nonneg (hd.nonneg u) hq.le)]
  refine ENNReal.ofReal_le_ofReal ?_
  have hm (s) (hs : s ∈ F') : s ∈ T := (Finset.mem_filter.mp hs).2
  have h2 := sum_le hd (F'.sup List.length) u F' (fun s hs t ht ↦ hA s (hm s hs) t (hm t ht))
    fun s hs ↦ ⟨(hT s (hm s hs)).1,
      (Finset.le_sup (f := List.length) hs).trans (Nat.le_add_left _ _)⟩
  rw [div_mul_eq_mul_div, le_div_iff₀ hq, Finset.sum_mul]
  refine le_trans (Finset.sum_le_sum fun s hs ↦ ?_) h2
  rw [mul_comm]
  exact mul_le_mul_of_nonneg_right (hT s (hm s hs)).2 (by positivity)

/-- The minimal proper extensions of `u` with a given property. -/
def Next (G : Str → Prop) (u w : Str) : Prop :=
  (u <+: w ∧ u.length < w.length ∧ G w) ∧
    ∀ v : Str, v <+: w → u.length < v.length → G v → v = w

/-- The minimal extensions form an antichain. -/
theorem antichain_next (G : Str → Prop) (u : Str) : Antichain {w | Next G u w} :=
  fun _ hs _ ht h ↦ ht.2 _ h hs.1.2.1 hs.1.2.2

/-- If the property holds at arbitrarily long initial segments of `a`, then some initial segment is
a minimal extension of `u`. -/
theorem exists_next {G : Str → Prop} {k l : ℕ} (hl : k < l) (h : G (seg a l)) :
    ∃ l' > k, Next G (seg a k) (seg a l') := by
  classical
  have hex : ∃ l', k < l' ∧ G (seg a l') := ⟨l, hl, h⟩
  obtain ⟨h1, h2⟩ := Nat.find_spec hex
  refine ⟨_, h1, ⟨seg_prefix a h1.le, by simpa using h1, h2⟩, fun v hv hlt hG ↦ ?_⟩
  have he := eq_seg hv
  rw [he] at hG ⊢
  rw [length_seg] at hlt
  rw [le_antisymm (by simpa using hv.length_le) (Nat.find_min' hex ⟨hlt, hG⟩)]

/-! ### Limits of densities -/

/-- One step of the strategy: `k` is the first index from `i` on for which the density at `u` is at
most `q₂`, and `w` is a minimal extension at which it is at least `q₃`, while the value of the limit
is at most `q₁`. -/
private def Move (D : ℕ → Str → ℝ) (d : Str → ℝ) (q₁ q₂ q₃ : ℚ) (i : ℕ) (u w : Str) : Prop :=
  ∃ k : ℕ, (i ≤ k ∧ D k u ≤ q₂ ∧ ∀ j < k, ¬ (i ≤ j ∧ D j u ≤ q₂)) ∧
    Next (fun w ↦ ¬ D k w ≤ q₃ ∧ d w ≤ q₁) u w

private theorem ar_move (h𝒱 : ArithClosed 𝒱) (hD : ∀ q : ℚ, Ar 𝒱 fun p : ℕ × Str ↦ D p.1 p.2 ≤ q)
    (hd : ∀ q : ℚ, Ar 𝒱 fun u ↦ d u ≤ q) (q₁ q₂ q₃ : ℚ) (i : ℕ) :
    Ar 𝒱 fun p : Str × Str ↦ Move D d q₁ q₂ q₃ i p.1 p.2 := by
  have h1 := hd q₁
  have h2 := hD q₂
  have h3 := hD q₃
  have h4 : Ar 𝒱 fun p : (Str × Str) × ℕ ↦ i ≤ p.2 ∧ D p.2 p.1.1 ≤ q₂ ∧
      ∀ j : ℕ, j < p.2 → ¬ (i ≤ j ∧ D j p.1.1 ≤ q₂) :=
    .and h𝒱 (by arith h𝒱) (.and h𝒱 (h2.comp h𝒱 (f := fun p : (Str × Str) × ℕ ↦ (p.2, p.1.1))
      (by arith h𝒱)) (.all h𝒱 (.imp h𝒱 (by arith h𝒱) (.not h𝒱 (.and h𝒱 (by arith h𝒱)
        (h2.comp h𝒱 (f := fun p : ((Str × Str) × ℕ) × ℕ ↦ (p.2, p.1.1.1)) (by arith h𝒱)))))))
  have h5 : Ar 𝒱 fun p : ℕ × Str ↦ ¬ D p.1 p.2 ≤ q₃ ∧ d p.2 ≤ q₁ :=
    .and h𝒱 (.not h𝒱 h3) (h1.comp h𝒱 .snd)
  refine .ex h𝒱 (.and h𝒱 h4 (.and h𝒱 (.and h𝒱 (by arith h𝒱) (.and h𝒱 (by arith h𝒱)
    (h5.comp h𝒱 (f := fun p : (Str × Str) × ℕ ↦ (p.2, p.1.2)) (by arith h𝒱))))
    (.all h𝒱 (.imp h𝒱 (by arith h𝒱) (.imp h𝒱 (by arith h𝒱) (.imp h𝒱
      (h5.comp h𝒱 (f := fun p : ((Str × Str) × ℕ) × Str ↦ (p.1.2, p.2)) (by arith h𝒱))
      (by arith h𝒱)))))))

/-- The strings reached from `u₀` in `n` steps. -/
private def level (R : Str → Str → Prop) (u₀ : Str) : ℕ → Set Str
  | 0 => {u₀}
  | n + 1 => {w | ∃ u ∈ level R u₀ n, R u w}

private theorem mem_level {R : Str → Str → Prop} {u₀ : Str} {n : ℕ} {w : Str} :
    w ∈ level R u₀ n ↔ ∃ L : List Str, L.length = n + 1 ∧ L[0]? = some u₀ ∧ L[n]? = some w ∧
      ∀ (j : ℕ) (u v : Str), L[j]? = some u → L[j + 1]? = some v → R u v := by
  induction n generalizing w with
  | zero =>
    constructor
    · rintro rfl
      exact ⟨[w], rfl, rfl, rfl, fun j u v _ h ↦ by simp at h⟩
    · rintro ⟨L, -, h1, h2, -⟩
      exact Option.some_injective _ (h2.symm.trans h1)
  | succ n ih =>
    constructor
    · rintro ⟨u, hu, h⟩
      obtain ⟨L, h1, h2, h3, h4⟩ := ih.mp hu
      refine ⟨L ++ [w], by simp [h1], ?_, ?_, fun j x y hx hy ↦ ?_⟩
      · rwa [List.getElem?_append_left (by omega)]
      · rw [List.getElem?_append_right (by omega)]
        simp [h1]
      · have hj : j + 1 < (L ++ [w]).length := (List.getElem?_eq_some_iff.mp hy).1
        rw [List.length_append, List.length_singleton, h1] at hj
        rw [List.getElem?_append_left (by omega)] at hx
        rcases Nat.lt_or_ge (j + 1) (n + 1) with hlt | hge
        · rw [List.getElem?_append_left (by omega)] at hy
          exact h4 j x y hx hy
        · obtain rfl : j = n := by omega
          rw [List.getElem?_append_right (by omega)] at hy
          simp only [h1, Nat.sub_self, List.getElem?_cons_zero, Option.some.injEq] at hy
          obtain rfl := Option.some_injective _ (h3.symm.trans hx)
          exact hy ▸ h
    · rintro ⟨L, h1, h2, h3, h4⟩
      have hn : n < L.length := by omega
      refine ⟨L[n], ih.mpr ⟨L.take (n + 1), by simp [h1], ?_, ?_, fun j x y hx hy ↦ ?_⟩,
        h4 n _ _ (List.getElem?_eq_getElem hn) h3⟩
      · rwa [List.getElem?_take_of_lt (by omega)]
      · rw [List.getElem?_take_of_lt (by omega)]
        exact List.getElem?_eq_getElem hn
      · have hj : j + 1 < (L.take (n + 1)).length := (List.getElem?_eq_some_iff.mp hy).1
        rw [List.length_take] at hj
        rw [List.getElem?_take_of_lt (by omega)] at hx hy
        exact h4 j x y hx hy

private theorem weight_level_le {R : Str → Str → Prop} {u₀ : Str} {ρ : ℝ≥0∞}
    (h : ∀ u, weight {w | R u w} ≤ ρ * 2⁻¹ ^ u.length) (n : ℕ) :
    weight (level R u₀ n) ≤ ρ ^ n * 2⁻¹ ^ u₀.length := by
  have key (A : Set Str) : weight {w | ∃ u ∈ A, R u w} ≤ ρ * weight A := by
    have h1 : {w | ∃ u ∈ A, R u w} ⊆ ⋃ u, {w | u ∈ A ∧ R u w} := fun w ⟨u, hu, hw⟩ ↦
      Set.mem_iUnion.mpr ⟨u, hu, hw⟩
    refine (weight_mono h1).trans ((weight_iUnion_le _).trans ?_)
    conv_rhs => rw [weight, ← ENNReal.tsum_mul_left]
    refine tsum_le_tsum fun u ↦ ?_
    by_cases hu : u ∈ A
    · simpa [hu] using h u
    · simp [hu, weight]
  induction n with
  | zero =>
    have : weight {u₀} = 2⁻¹ ^ u₀.length := by
      unfold weight
      rw [tsum_eq_single u₀ fun s hs ↦ by simp [hs]]
      simp
    simp [level, this]
  | succ n ih =>
    refine (key _).trans ?_
    rw [pow_succ', mul_assoc]
    gcongr

/-- A strategy which loses a constant factor in each step cannot follow a random point. -/
private theorem not_reach (h𝒱 : ArithClosed 𝒱) (ha : RandomOver 𝒱 a) {R : Str → Str → Prop}
    (hR : Ar 𝒱 fun p : Str × Str ↦ R p.1 p.2) {ρ : ℝ≥0∞} (hρ : ρ < 1)
    (hw : ∀ u, weight {w | R u w} ≤ ρ * 2⁻¹ ^ u.length) (u₀ : Str) {l₀ : ℕ}
    (hreach : ∀ n : ℕ, ∃ l ≥ l₀ + n, seg a l ∈ level R u₀ n) : False := by
  let E : Set Str := {w | ∃ n, w ∈ level R u₀ n}
  have hE : weight E ≠ ∞ := by
    have h1 : E ⊆ ⋃ n, level R u₀ n := fun w ⟨n, hn⟩ ↦ Set.mem_iUnion.mpr ⟨n, hn⟩
    refine ne_top_of_le_ne_top ?_ ((weight_mono h1).trans ((weight_iUnion_le _).trans
      (tsum_le_tsum fun n ↦ (weight_level_le hw n).trans
        (mul_le_of_le_one_right' (pow_le_one₀ (by simp) (by simp))))))
    rw [ENNReal.tsum_geometric]
    exact ENNReal.inv_ne_top.mpr (tsub_pos_of_lt hρ).ne'
  have hEa : Ar 𝒱 fun w ↦ w ∈ E := by
    refine Ar.of_iff (R := fun w : Str ↦ ∃ (n : ℕ) (L : List Str), L.length = n + 1 ∧
      L[0]? = some u₀ ∧ L[n]? = some w ∧
      ∀ (j : ℕ) (u v : Str), L[j]? = some u → L[j + 1]? = some v → R u v) ?_
      fun w ↦ exists_congr fun n ↦ mem_level.symm
    exact .ex h𝒱 (.ex h𝒱 (.and h𝒱 (by arith h𝒱) (.and h𝒱 (by arith h𝒱) (.and h𝒱 (by arith h𝒱)
      (.all h𝒱 (.all h𝒱 (.all h𝒱 (.imp h𝒱 (by arith h𝒱) (.imp h𝒱 (by arith h𝒱)
        (hR.comp h𝒱 (f := fun p : ((((Str × ℕ) × List Str) × ℕ) × Str) × Str ↦ (p.1.2, p.2))
          (by arith h𝒱)))))))))))
  obtain ⟨n, hn⟩ := ha E hEa hE
  obtain ⟨l, hl, h4⟩ := hreach n
  exact hn l (by omega) ⟨n, h4⟩

/-- **Limits of densities along a random point.** If the values of the limit are bounded away from
one along the point, then this holds for infinitely many members of the sequence. -/
theorem Below.of_tendsto (h𝒱 : ArithClosed 𝒱) (ha : RandomOver 𝒱 a) (hDd : ∀ k, IsDensity (D k))
    (hD : ∀ q : ℚ, Ar 𝒱 fun p : ℕ × Str ↦ D p.1 p.2 ≤ q) (hd : ∀ q : ℚ, Ar 𝒱 fun u ↦ d u ≤ q)
    (hlim : ∀ u, Filter.Tendsto (fun k ↦ D k u) .atTop (nhds (d u))) (h : Below d a) (i : ℕ) :
    ∃ k ≥ i, Below (D k) a := by
  classical
  by_contra! hno
  obtain ⟨c, hc, l₀, hl₀⟩ := h
  have hc0 : (0 : ℝ) ≤ c := by
    refine le_trans ?_ (hl₀ l₀ le_rfl)
    exact ge_of_tendsto' (hlim _) fun k ↦ (hDd k).nonneg _
  obtain ⟨q₁, h1, h1'⟩ := exists_rat_btwn hc
  obtain ⟨q₂, h2, h2'⟩ := exists_rat_btwn h1'
  obtain ⟨q₃, h3, h3'⟩ := exists_rat_btwn h2'
  have h20 : (0 : ℝ) < q₂ := hc0.trans_lt (h1.trans h2)
  have h30 : (0 : ℝ) < q₃ := h20.trans h3
  let R := Move D d q₁ q₂ q₃ i
  let ρ := ENNReal.ofReal (q₂ / q₃ : ℝ)
  have hρ : ρ < 1 := by
    rw [ENNReal.ofReal_lt_one]
    exact (div_lt_one h30).mpr h3
  have hw (u : Str) : weight {w | R u w} ≤ ρ * 2⁻¹ ^ u.length := by
    by_cases hk : ∃ k, i ≤ k ∧ D k u ≤ q₂
    · obtain ⟨h4, h5⟩ := Nat.find_spec hk
      have hsub : {w | R u w} ⊆
          {w | Next (fun w ↦ ¬ D (Nat.find hk) w ≤ q₃ ∧ d w ≤ q₁) u w} := by
        rintro w ⟨k, ⟨h6, h7, h8⟩, h9⟩
        have he : k = Nat.find hk :=
          le_antisymm (not_lt.mp fun hlt ↦ h8 _ hlt ⟨h4, h5⟩) (Nat.find_min' hk ⟨h6, h7⟩)
        exact he ▸ h9
      refine (weight_mono hsub).trans ((weight_antichain_le (hDd (Nat.find hk)) h30
        (antichain_next _ u) fun s hs ↦ ⟨hs.1.1, (not_le.mp hs.1.2.2.1).le⟩).trans ?_)
      exact mul_le_mul_left (ENNReal.ofReal_le_ofReal
        (div_le_div_of_nonneg_right h5 h30.le)) _
    · have : {w | R u w} = ∅ := Set.eq_empty_of_forall_notMem fun w ⟨k, ⟨h6, h7, _⟩, _⟩ ↦
        hk ⟨k, h6, h7⟩
      simp [this, weight]
  refine not_reach h𝒱 ha (R := R) (ar_move h𝒱 hD hd q₁ q₂ q₃ i) hρ hw (seg a l₀) (l₀ := l₀) ?_
  intro n
  show ∃ l ≥ l₀ + n, seg a l ∈ level R (seg a l₀) n
  induction n with
  | zero => exact ⟨l₀, le_rfl, rfl⟩
  | succ n ih =>
    obtain ⟨l, hl, hlm⟩ := ih
    have hk : ∃ k, i ≤ k ∧ D k (seg a l) ≤ q₂ := by
      have h4 : d (seg a l) < q₂ := (hl₀ l (by omega)).trans_lt (h1.trans h2)
      obtain ⟨k, h5, h6⟩ := (((hlim (seg a l)).eventually_lt_const h4).and
        (Filter.eventually_ge_atTop i)).exists
      exact ⟨k, h6, h5.le⟩
    have h4 := hno _ (Nat.find_spec hk).1
    have h5 : ∃ l' ≥ l + 1, ¬ D (Nat.find hk) (seg a l') ≤ q₃ := by
      by_contra! h6
      exact h4 ⟨q₃, h3', l + 1, h6⟩
    obtain ⟨l', h6, h7⟩ := h5
    obtain ⟨m, h8, h9⟩ := exists_next (G := fun w ↦ ¬ D (Nat.find hk) w ≤ q₃ ∧ d w ≤ q₁) h6
      ⟨h7, (hl₀ l' (by omega)).trans h1.le⟩
    exact ⟨m, by omega, _, hlm, _, ⟨(Nat.find_spec hk).1, (Nat.find_spec hk).2,
      fun j hj ↦ Nat.find_min hk hj⟩, h9⟩

/-- **Oscillation.** If a density is bounded away from one at arbitrarily long initial segments of a
random point, then it is so from some level on. -/
theorem Below.of_frequently (h𝒱 : ArithClosed 𝒱) (ha : RandomOver 𝒱 a) (hdd : IsDensity d)
    (hd : ∀ q : ℚ, Ar 𝒱 fun u ↦ d u ≤ q) {c : ℝ} (hc : c < 1)
    (h : ∀ i : ℕ, ∃ l ≥ i, d (seg a l) ≤ c) : Below d a := by
  by_contra hno
  have hc0 : 0 ≤ c := by
    obtain ⟨l, -, hl⟩ := h 0
    exact (hdd.nonneg _).trans hl
  obtain ⟨q₂, h2, h2'⟩ := exists_rat_btwn hc
  obtain ⟨q₃, h3, h3'⟩ := exists_rat_btwn h2'
  have h20 : (0 : ℝ) < q₂ := hc0.trans_lt h2
  have h30 : (0 : ℝ) < q₃ := h20.trans h3
  let R (u w : Str) : Prop := ∃ v, Next (fun w ↦ d w ≤ q₂) u v ∧ Next (fun w ↦ ¬ d w ≤ q₃) v w
  let ρ := ENNReal.ofReal (q₂ / q₃ : ℝ)
  have hρ : ρ < 1 := by
    rw [ENNReal.ofReal_lt_one]
    exact (div_lt_one h30).mpr h3
  have h1 (v : Str) (hv : d v ≤ q₂) : weight {w | Next (fun w ↦ ¬ d w ≤ q₃) v w} ≤
      ρ * 2⁻¹ ^ v.length := by
    refine (weight_antichain_le hdd h30 (antichain_next _ v) fun s hs ↦
      ⟨hs.1.1, (not_le.mp hs.1.2.2).le⟩).trans ?_
    exact mul_le_mul_left (ENNReal.ofReal_le_ofReal (div_le_div_of_nonneg_right hv h30.le)) _
  have hw (u : Str) : weight {w | R u w} ≤ ρ * 2⁻¹ ^ u.length := by
    let A : Set Str := {v | Next (fun w ↦ d w ≤ q₂) u v}
    have h4 : {w | R u w} ⊆ ⋃ v, {w | v ∈ A ∧ Next (fun w ↦ ¬ d w ≤ q₃) v w} :=
      fun w ⟨v, hv, hw⟩ ↦ Set.mem_iUnion.mpr ⟨v, hv, hw⟩
    have h5 : weight A ≤ 2⁻¹ ^ u.length := by
      have := weight_antichain_le (d := fun _ ↦ 1) (u := u) (q := 1) (T := A)
        ⟨by simp, by simp, by norm_num⟩ one_pos (antichain_next _ u) fun s hs ↦ ⟨hs.1.1, le_rfl⟩
      simpa using this
    refine (weight_mono h4).trans ((weight_iUnion_le _).trans (le_trans ?_
      (mul_le_mul_right h5 ρ)))
    rw [weight, ← ENNReal.tsum_mul_left]
    refine tsum_le_tsum fun v ↦ ?_
    by_cases hv : v ∈ A
    · simpa [hv] using h1 v hv.1.2.2
    · simp [hv, weight]
  refine not_reach h𝒱 ha (R := R) ?_ hρ hw (seg a 0) (l₀ := 0) fun n ↦ ?_
  · have h4 := hd q₂
    have h5 := hd q₃
    simp only [R, Next]
    arith h𝒱 [h4, h5]
  · induction n with
    | zero => exact ⟨0, le_rfl, rfl⟩
    | succ n ih =>
      obtain ⟨l, hl, hlm⟩ := ih
      obtain ⟨l', h4, h5⟩ := h (l + 1)
      obtain ⟨m, h6, h7⟩ := exists_next (a := a) (G := fun w ↦ d w ≤ q₂) h4 (h5.trans h2.le)
      have h8 : ∃ l' ≥ m + 1, ¬ d (seg a l') ≤ q₃ := by
        by_contra! h9
        exact hno ⟨q₃, h3', m + 1, h9⟩
      obtain ⟨l'', h9, h10⟩ := h8
      obtain ⟨m', h11, h12⟩ := exists_next (a := a) (G := fun w ↦ ¬ d w ≤ q₃) h9 h10
      exact ⟨m', by omega, _, hlm, _, h7, h12⟩

/-- **Pigeonhole.** If the complement of a set is covered by finitely many sets, then one of them
has positive density along the point. -/
theorem Below.exists_of_sum {ι : Type*} (h𝒱 : ArithClosed 𝒱) (ha : RandomOver 𝒱 a) (F : Finset ι)
    {E : ι → Str → ℝ} (hE : ∀ i ∈ F, IsDensity (E i))
    (hEA : ∀ i ∈ F, ∀ q : ℚ, Ar 𝒱 fun u ↦ E i u ≤ q)
    (hs : ∀ u, 1 - d u ≤ ∑ i ∈ F, (1 - E i u)) (h : Below d a) : ∃ i ∈ F, Below (E i) a := by
  classical
  by_contra! hno
  obtain ⟨c, hc, l₀, hl⟩ := h
  let e : ℝ := (1 - c) / (F.card + 1)
  have hF : (0 : ℝ) < F.card + 1 := by positivity
  have he : 0 < e := div_pos (by linarith) hF
  have h1 (i : ι) (hi : i ∈ F) : ∃ N, ∀ l ≥ N, 1 - E i (seg a l) ≤ e := by
    by_contra! h2
    refine hno i hi (.of_frequently h𝒱 ha (hE i hi) (hEA i hi) (c := 1 - e) (by linarith)
      fun N ↦ ?_)
    obtain ⟨l, h3, h4⟩ := h2 N
    exact ⟨l, h3, by linarith⟩
  choose! N hN using h1
  let l := max l₀ (F.sup N)
  have h2 := (hs (seg a l)).trans (Finset.sum_le_sum fun i hi ↦
    hN i hi l ((Finset.le_sup hi).trans (le_max_right _ _)))
  rw [Finset.sum_const, nsmul_eq_mul] at h2
  have h3 := hl l (le_max_left _ _)
  have h4 : e * (F.card + 1) = 1 - c := div_mul_cancel₀ _ hF.ne'
  linarith

/-! ### Small densities -/

/-- **Small densities along a random point.** If the measures given by the densities `D n` are at
most `2⁻ⁿ`, up to a constant, then their values along the point are at most `q` for almost all
`n`. -/
theorem eventually_small (h𝒱 : ArithClosed 𝒱) (ha : RandomOver 𝒱 a) (hDd : ∀ k, IsDensity (D k))
    (hD : ∀ q : ℚ, Ar 𝒱 fun p : ℕ × Str ↦ D p.1 p.2 ≤ q) {C : ℝ}
    (hC : ∀ n, D n [] ≤ C * 2⁻¹ ^ n) {q : ℚ} (hq : 0 < q) :
    ∃ N, ∀ n ≥ N, ∀ l, D n (seg a l) ≤ q := by
  classical
  have hq : (0 : ℝ) < q := by exact_mod_cast hq
  let F (n : ℕ) : Set Str := {w | ¬ D n w ≤ q ∧ ∀ v : Str, v <+: w → ¬ D n v ≤ q → v = w}
  have hF (n : ℕ) : weight (F n) ≤ ENNReal.ofReal (C / q) * 2⁻¹ ^ n := by
    have h1 := weight_antichain_le (u := []) (T := F n) (hDd n) hq
      (fun s hs t ht h ↦ ht.2 s h hs.1) fun s hs ↦ ⟨List.nil_prefix, (not_le.mp hs.1).le⟩
    have hp : (2⁻¹ : ℝ≥0∞) ^ n = ENNReal.ofReal (2⁻¹ ^ n) := by
      rw [ENNReal.ofReal_pow (by norm_num), ENNReal.ofReal_inv_of_pos (by norm_num)]
      simp
    refine h1.trans ?_
    have h0 : 0 ≤ C := by
      have := (hDd 0).nonneg [] |>.trans (hC 0)
      simpa using this
    rw [List.length_nil, pow_zero, mul_one, hp, ← ENNReal.ofReal_mul (div_nonneg h0 hq.le)]
    refine ENNReal.ofReal_le_ofReal ?_
    rw [div_mul_eq_mul_div]
    exact div_le_div_of_nonneg_right (hC n) hq.le
  let E : Set Str := {w | ∃ n, w ∈ F n}
  have hE : weight E ≠ ∞ := by
    have h1 : E ⊆ ⋃ n, F n := fun w ⟨n, hn⟩ ↦ Set.mem_iUnion.mpr ⟨n, hn⟩
    refine ne_top_of_le_ne_top ?_ ((weight_mono h1).trans ((weight_iUnion_le _).trans
      (tsum_le_tsum hF)))
    rw [ENNReal.tsum_mul_left, ENNReal.tsum_geometric, ENNReal.one_sub_inv_two, inv_inv]
    exact ENNReal.mul_ne_top ENNReal.ofReal_ne_top (by simp)
  have hEa : Ar 𝒱 fun w ↦ w ∈ E := by
    have h1 := hD q
    exact .ex h𝒱 (.and h𝒱 (.not h𝒱 (h1.comp h𝒱 (f := fun p : Str × ℕ ↦ (p.2, p.1))
      (by arith h𝒱))) (.all h𝒱 (.imp h𝒱 (by arith h𝒱) (.imp h𝒱 (.not h𝒱
        (h1.comp h𝒱 (f := fun p : (Str × ℕ) × Str ↦ (p.1.2, p.2)) (by arith h𝒱)))
        (by arith h𝒱)))))
  obtain ⟨L, hL⟩ := ha E hEa hE
  have htend : Filter.Tendsto (fun n : ℕ ↦ ENNReal.ofReal (C / q) * 2⁻¹ ^ n) .atTop (nhds 0) := by
    have := ENNReal.Tendsto.const_mul (a := ENNReal.ofReal (C / q))
      (ENNReal.tendsto_pow_atTop_nhds_zero_of_lt_one (r := 2⁻¹) (by simp))
      (.inr ENNReal.ofReal_ne_top)
    simpa using this
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp (htend.eventually_lt_const
    (show (0 : ℝ≥0∞) < 2⁻¹ ^ L from ENNReal.pow_pos (by simp) _))
  refine ⟨N, fun n hn l ↦ ?_⟩
  by_contra hl
  have hex : ∃ l, ¬ D n (seg a l) ≤ q := ⟨l, hl⟩
  have hm : seg a (Nat.find hex) ∈ F n := by
    refine ⟨Nat.find_spec hex, fun v hv h ↦ ?_⟩
    have he := eq_seg hv
    rw [he] at h ⊢
    rw [le_antisymm (by simpa using hv.length_le) (Nat.find_min' hex h)]
  have h1 := (le_weight hm).trans_lt ((hF n).trans_lt (hN n hn))
  rw [length_seg] at h1
  refine hL (Nat.find hex) (not_lt.mp fun hlt ↦ ?_) ⟨n, hm⟩
  exact h1.not_ge (pow_le_pow_of_le_one (by simp) (by simp) hlt.le)

/-- A density which is the sum of two densities, one of them bounded away from one along the point
and the other one small. -/
theorem Below.add {d₁ d₂ : Str → ℝ} {c : ℝ} {l₀ : ℕ} (h : ∀ l ≥ l₀, d₁ (seg a l) ≤ c)
    (hq : c + q < 1) (h₂ : ∀ l, d₂ (seg a l) ≤ q) (hs : ∀ u, d u ≤ d₁ u + d₂ u) : Below d a :=
  ⟨c + q, hq, l₀, fun l hl ↦ (hs _).trans (add_le_add (h l hl) (h₂ l))⟩

/-- If a density has the value one at an initial segment, then all later values are one. -/
theorem not_below (hd : IsDensity d) {l : ℕ} (h : 1 ≤ d (seg a l)) : ¬ Below d a := by
  rintro ⟨c, hc, l₀, hl⟩
  have key (n : ℕ) : 1 ≤ d (seg a (l + n)) := by
    induction n with
    | zero => exact h
    | succ n ih =>
      rw [← add_assoc, seg_succ]
      have h1 := hd.split (seg a (l + n))
      have h2 := hd.le_one (seg a (l + n) ++ [false])
      have h3 := hd.le_one (seg a (l + n) ++ [true])
      cases a (l + n) <;> linarith
  exact absurd ((key l₀).trans (hl _ (Nat.le_add_left _ _))) (not_le.mpr hc)

end TopologyByExample.Forcing.RandomKept
