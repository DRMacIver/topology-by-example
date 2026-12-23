/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomKept.Density
import Mathlib.Algebra.BigOperators.Field

/-!
# Relative measures of clopen sets

A finite list `L` of binary strings gives a clopen subset of the Cantor space, which consists of all
points with an initial segment in `L`. We compute the relative measure of this set in the interval
given by a string `u` by counting the extensions of `u` of a sufficiently large length. The count is
primitive recursive. The relative measures form a density, and they are subadditive.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.RandomKept

open PartitionTight RandomGuess Encodable
open scoped ENNReal

/-- All strings of a given length. -/
def strs : ℕ → List Str
  | 0 => [[]]
  | n + 1 => (strs n).map (false :: ·) ++ (strs n).map (true :: ·)

/-- One if the string has an initial segment in the list, and zero otherwise. -/
def hit (L : List Str) (w : Str) : ℕ := if ∃ s ∈ L, s <+: w then 1 else 0

/-- The number of extensions of `u` by `n` terms which have an initial segment in the list. -/
def cnt (L : List Str) (u : Str) (n : ℕ) : ℕ := ((strs n).map fun w ↦ hit L (u ++ w)).sum

/-- A bound for the lengths of the strings in the list. -/
def size (L : List Str) : ℕ := (L.map List.length).sum

/-- The relative measure of the clopen set given by the list in the interval given by the
string. -/
def dens (L : List Str) (u : Str) : ℝ := cnt L u (size L) / 2 ^ size L

variable {L L₁ L₂ : List Str} {u s w : Str} {n : ℕ}

/-- The number of hit strings of length zero. -/
theorem cnt_zero : cnt L u 0 = hit L u := by simp [cnt, strs]

/-- The hit strings are divided by their first digit. -/
theorem cnt_succ : cnt L u (n + 1) = cnt L (u ++ [false]) n + cnt L (u ++ [true]) n := by
  simp [cnt, strs, Function.comp_def]

/-- Strings in the list are not longer than the bound. -/
theorem length_le_size (h : s ∈ L) : s.length ≤ size L :=
  List.single_le_sum (by simp) _ (List.mem_map_of_mem h)

/-- The indicator is at most one. -/
theorem hit_le_one : hit L u ≤ 1 := by unfold hit; split_ifs <;> simp

/-- Doubling. -/
theorem cnt_double : ∀ (n : ℕ) (u : Str), (∀ s ∈ L, s.length ≤ u.length + n) →
    cnt L u (n + 1) = 2 * cnt L u n := by
  intro n
  induction n with
  | zero =>
    intro u hu
    have key (b : Bool) : hit L (u ++ [b]) = hit L u := by
      unfold hit
      congr 1
      refine propext (exists_congr fun s ↦ and_congr_right fun hs ↦
        ⟨fun h ↦ ?_, fun h ↦ h.trans (List.prefix_append _ _)⟩)
      exact List.prefix_of_prefix_length_le h (List.prefix_append _ _) (hu s hs)
    rw [cnt_succ, cnt_zero, cnt_zero, cnt_zero, key, key]
    omega
  | succ n ih =>
    intro u hu
    rw [cnt_succ, ih _ fun s hs ↦ by have := hu s hs; simp; omega,
      ih _ fun s hs ↦ by have := hu s hs; simp; omega, cnt_succ (n := n)]
    omega

/-- The relative measure can be computed at each sufficiently large length. -/
theorem dens_eq (hn : size L ≤ n) : dens L u = cnt L u n / 2 ^ n := by
  induction n, hn using Nat.le_induction with
  | base => rfl
  | succ n hn ih =>
    rw [ih, cnt_double _ _ fun s hs ↦ (length_le_size hs).trans (hn.trans (Nat.le_add_left _ _)),
      pow_succ]
    push_cast
    field_simp

/-- There are at most `2 ^ n` hit strings of length `n`. -/
theorem cnt_le : ∀ (n : ℕ) (u : Str), cnt L u n ≤ 2 ^ n := by
  intro n
  induction n with
  | zero => exact fun u ↦ cnt_zero.trans_le hit_le_one
  | succ n ih =>
    intro u
    rw [cnt_succ, pow_succ]
    have := ih (u ++ [false])
    have := ih (u ++ [true])
    omega

/-- Longer strings are hit as well. -/
theorem hit_mono (h : s <+: w) : hit L s ≤ hit L w := by
  unfold hit
  split_ifs with h1 h2
  · rfl
  · obtain ⟨t, ht, hts⟩ := h1
    exact (h2 ⟨t, ht, hts.trans h⟩).elim
  · exact Nat.zero_le _
  · rfl

/-- The relative measures form a density. -/
theorem isDensity_dens (L : List Str) : IsDensity (dens L) := by
  refine ⟨fun u ↦ by unfold dens; positivity, fun u ↦ ?_, fun u ↦ ?_⟩
  · rw [dens, div_le_one (by positivity)]
    exact_mod_cast cnt_le _ u
  · rw [dens_eq (u := u) (Nat.le_succ (size L)), cnt_succ, pow_succ]
    unfold dens
    push_cast
    field_simp

/-- Subadditivity. -/
theorem dens_le_add (h : ∀ s ∈ L, s ∈ L₁ ∨ s ∈ L₂) (u : Str) :
    dens L u ≤ dens L₁ u + dens L₂ u := by
  have key : ∀ (n : ℕ) (u : Str), cnt L u n ≤ cnt L₁ u n + cnt L₂ u n := by
    intro n
    induction n with
    | zero =>
      intro u
      simp only [cnt_zero, hit]
      by_cases h1 : ∃ s ∈ L, s <+: u
      · obtain ⟨s, hs, hsu⟩ := h1
        rcases h s hs with h4 | h4
        · have h5 : ∃ s ∈ L₁, s <+: u := ⟨s, h4, hsu⟩
          simp only [h5, ite_true]
          split_ifs <;> omega
        · have h5 : ∃ s ∈ L₂, s <+: u := ⟨s, h4, hsu⟩
          simp only [h5, ite_true]
          split_ifs <;> omega
      · simp only [h1, ite_false]
        omega
    | succ n ih =>
      intro u
      simp only [cnt_succ]
      have := ih (u ++ [false])
      have := ih (u ++ [true])
      omega
  let n := max (size L) (max (size L₁) (size L₂))
  rw [dens_eq (n := n) (by omega), dens_eq (n := n) (by omega), dens_eq (n := n) (by omega),
    ← add_div]
  exact div_le_div_of_nonneg_right (by exact_mod_cast key n u) (by positivity)

/-- The density of the empty list is zero. -/
theorem dens_nil (u : Str) : dens [] u = 0 := by
  simp [dens, cnt, size, strs, hit]

/-- Monotonicity. -/
theorem dens_mono (h : ∀ s ∈ L, s ∈ L₁) (u : Str) : dens L u ≤ dens L₁ u := by
  simpa [dens_nil] using dens_le_add (L₂ := []) (fun s hs ↦ .inl (h s hs)) u

/-- The set has full measure in an interval which it contains. -/
theorem dens_eq_one (hs : s ∈ L) (hu : s <+: u) : dens L u = 1 := by
  have key : ∀ (n : ℕ) (u : Str), s <+: u → cnt L u n = 2 ^ n := by
    intro n
    induction n with
    | zero => exact fun u hu ↦ by rw [cnt_zero, hit, ite_eq_left ⟨s, hs, hu⟩, pow_zero]
    | succ n ih =>
      intro u hu
      rw [cnt_succ, ih _ (hu.trans (List.prefix_append _ _)),
        ih _ (hu.trans (List.prefix_append _ _)), pow_succ]
      omega
  rw [dens, key _ u hu]
  push_cast
  exact div_self (by positivity)

private theorem dens_eq_zero (h1 : ¬ s <+: u) (h2 : ¬ u <+: s) : dens [s] u = 0 := by
  have key : ∀ (n : ℕ) (u : Str), ¬ s <+: u → ¬ u <+: s → cnt [s] u n = 0 := by
    intro n
    induction n with
    | zero =>
      intro u h1 _
      rw [cnt_zero, hit, ite_eq_right]
      simpa using h1
    | succ n ih =>
      intro u h1 h2
      have h3 (b : Bool) : cnt [s] (u ++ [b]) n = 0 := by
        refine ih _ (fun h ↦ ?_) fun h ↦ h2 ((List.prefix_append _ _).trans h)
        rcases List.prefix_or_prefix_of_prefix h (List.prefix_append u [b]) with h4 | h4
        · exact h1 h4
        · exact h2 h4
      rw [cnt_succ, h3, h3]
  rw [dens, key _ u h1 h2]
  simp

/-- The measure of an interval. -/
theorem dens_singleton (s : Str) : dens [s] [] = 2⁻¹ ^ s.length := by
  have key : ∀ (t u : Str), dens [u ++ t] u = 2⁻¹ ^ t.length := by
    intro t
    induction t with
    | nil => exact fun u ↦ by simpa using dens_eq_one (L := [u]) (by simp) List.prefix_rfl
    | cons b t ih =>
      intro u
      have h1 := (isDensity_dens [u ++ b :: t]).split u
      have h2 : dens [u ++ b :: t] (u ++ [b]) = 2⁻¹ ^ t.length := by
        simpa using ih (u ++ [b])
      have h3 : dens [u ++ b :: t] (u ++ [!b]) = 0 := by
        refine dens_eq_zero ?_ ?_
        · rw [List.prefix_append_right_inj]
          cases b <;> simp
        · rw [List.prefix_append_right_inj]
          cases b <;> simp
      rw [List.length_cons, pow_succ]
      cases b
      · rw [Bool.not_false] at h3
        linarith
      · rw [Bool.not_true] at h3
        linarith
  simpa using key s []

/-- The measure is at most the weight. -/
theorem dens_le_weight {T : Set Str} {e : ℝ} (he : 0 ≤ e) (hT : weight T ≤ ENNReal.ofReal e)
    (h : ∀ s ∈ L, s ∈ T) : dens L [] ≤ e := by
  classical
  have h1 : ∀ L : List Str, dens L [] ≤ (L.map fun s ↦ (2⁻¹ : ℝ) ^ s.length).sum := by
    intro L
    induction L with
    | nil => simp [dens_nil]
    | cons s L ih =>
      rw [List.map_cons, List.sum_cons, ← dens_singleton]
      refine (dens_le_add (L₁ := [s]) (L₂ := L) (fun t ht ↦ ?_) _).trans (by gcongr)
      simpa using ht
  refine (dens_mono (L₁ := L.dedup) (fun s hs ↦ List.mem_dedup.mpr hs) _).trans ((h1 _).trans ?_)
  have h2 : (L.dedup.map fun s ↦ (2⁻¹ : ℝ) ^ s.length).sum = ∑ s ∈ L.toFinset, 2⁻¹ ^ s.length := by
    rw [← List.sum_toFinset _ L.nodup_dedup, List.toFinset_dedup]
  rw [h2]
  refine (ENNReal.ofReal_le_ofReal_iff he).mp (le_trans ?_ hT)
  rw [ENNReal.ofReal_sum_of_nonneg fun _ _ ↦ by positivity]
  refine le_trans (Finset.sum_le_sum fun s hs ↦ ?_) (sum_le_tsum L.toFinset)
  rw [Set.indicator_of_mem (h s (List.mem_toFinset.mp hs)), ENNReal.ofReal_pow (by norm_num),
    ENNReal.ofReal_inv_of_pos (by norm_num)]
  simp

/-- Comparison of relative measures in the interval of `u`. -/
theorem dens_le_of_hit (h : ∀ w, u <+: w → (∃ s ∈ L, s <+: w) → ∃ s ∈ L₁, s <+: w) :
    dens L u ≤ dens L₁ u := by
  rw [dens_eq (Nat.le_add_right (size L) (size L₁)), dens_eq (Nat.le_add_left (size L₁) (size L))]
  refine div_le_div_of_nonneg_right (Nat.cast_le.mpr (List.sum_le_sum fun w _ ↦ ?_)) (by positivity)
  unfold hit
  split_ifs with h1 h2
  · rfl
  · exact (h2 (h _ (List.prefix_append _ _) h1)).elim
  · exact Nat.zero_le _
  · rfl

/-- The complement of an intersection is covered by the complements. -/
theorem one_sub_dens_le {ι : Type*} (F : Finset ι) {K : ι → List Str} {N : ℕ}
    (h : ∀ w : Str, w.length = N → (∀ i ∈ F, ∃ s ∈ K i, s <+: w) → ∃ s ∈ L, s <+: w)
    (hu : u.length ≤ N) (hK : ∀ i ∈ F, size (K i) ≤ N - u.length) (hL : size L ≤ N - u.length) :
    1 - dens L u ≤ ∑ i ∈ F, (1 - dens (K i) u) := by
  classical
  have key : ∀ (n : ℕ) (u : Str), u.length + n = N →
      2 ^ n + ∑ i ∈ F, cnt (K i) u n ≤ cnt L u n + F.card * 2 ^ n := by
    intro n
    induction n with
    | zero =>
      intro u hn
      simp only [cnt_zero, pow_zero, mul_one]
      by_cases h1 : ∀ i ∈ F, ∃ s ∈ K i, s <+: u
      · have h2 : hit L u = 1 := by
          rw [hit, ite_eq_left (h u (by simpa using hn) h1)]
        have h3 : ∑ i ∈ F, hit (K i) u ≤ ∑ i ∈ F, 1 := Finset.sum_le_sum fun i _ ↦ hit_le_one
        simp only [Finset.sum_const, smul_eq_mul, mul_one] at h3
        omega
      · push Not at h1
        obtain ⟨i, hi, h1⟩ := h1
        have h2 : hit (K i) u = 0 := by
          rw [hit, ite_eq_right]
          rintro ⟨s, hs, hsu⟩
          exact h1 s hs hsu
        have h3 : ∑ i ∈ F, hit (K i) u < ∑ i ∈ F, 1 :=
          Finset.sum_lt_sum (fun i _ ↦ hit_le_one) ⟨i, hi, by omega⟩
        simp only [Finset.sum_const, smul_eq_mul, mul_one] at h3
        omega
    | succ n ih =>
      intro u hn
      have h1 := ih (u ++ [false]) (by simp; omega)
      have h2 := ih (u ++ [true]) (by simp; omega)
      simp only [cnt_succ, Finset.sum_add_distrib, pow_succ]
      have h3 : F.card * (2 ^ n * 2) = F.card * 2 ^ n + F.card * 2 ^ n := by ring
      omega
  obtain ⟨n, hn⟩ := Nat.exists_eq_add_of_le hu
  have hn' : N - u.length = n := by omega
  rw [hn'] at hL
  have h1 := key n u hn.symm
  have h2 : (0 : ℝ) < 2 ^ n := by positivity
  have h3 : ∑ i ∈ F, (1 - dens (K i) u) = ∑ i ∈ F, (1 - cnt (K i) u n / 2 ^ n : ℝ) :=
    Finset.sum_congr rfl fun i hi ↦ by rw [dens_eq (hn' ▸ hK i hi)]
  rw [h3, dens_eq hL, Finset.sum_sub_distrib, ← Finset.sum_div, Finset.sum_const, nsmul_eq_mul,
    mul_one]
  have h4 : (2 ^ n + ∑ i ∈ F, (cnt (K i) u n : ℝ)) ≤ cnt L u n + F.card * 2 ^ n := by
    exact_mod_cast h1
  have h5 := div_le_div_of_nonneg_right h4 h2.le
  rw [add_div, add_div, div_self h2.ne', mul_div_cancel_right₀ _ h2.ne'] at h5
  linarith

/-! ### Computability -/

/-- The list of strings of a length is primitive recursive. -/
theorem primrec_strs : Primrec strs := by
  refine (Primrec.nat_rec₁ [[]] (f := fun _ l ↦ l.map (false :: ·) ++ l.map (true :: ·))
    ?_).of_eq fun n ↦ ?_
  · exact Primrec.list_append.comp
      (Primrec.list_map .snd (Primrec.list_cons.comp (.const _) .snd))
      (Primrec.list_map .snd (Primrec.list_cons.comp (.const _) .snd))
  · induction n with
    | zero => rfl
    | succ n ih => simp only [strs, ← ih]

/-- The indicator is primitive recursive. -/
theorem primrec_hit : Primrec₂ hit := by
  have h1 : PrimrecRel fun (s w : Str) ↦ s <+: w :=
    (Primrec.eq.comp .fst (Primrec.list_take.comp (Primrec.list_length.comp .fst) .snd)).of_eq
      fun _ ↦ List.prefix_iff_eq_take.symm
  exact Primrec.ite h1.exists_mem_list (.const 1) (.const 0)

/-- The number of hit strings is primitive recursive. -/
theorem primrec_cnt : Primrec fun p : (List Str × Str) × ℕ ↦ cnt p.1.1 p.1.2 p.2 :=
  Primrec.list_sum (Primrec.list_map (primrec_strs.comp .snd)
    (primrec_hit.comp (Primrec.fst.comp (Primrec.fst.comp .fst))
      (Primrec.list_append.comp (Primrec.snd.comp (Primrec.fst.comp .fst)) .snd)))

/-- The size of a list is primitive recursive. -/
theorem primrec_size : Primrec size :=
  Primrec.list_sum (Primrec.list_map .id (Primrec.list_length.comp .snd))

/-- Comparison of relative measures with dyadic rationals is primitive recursive. -/
theorem primrecPred_le_dens : PrimrecPred fun p : (List Str × Str) × ℕ × ℕ ↦
    (p.2.1 : ℝ) / 2 ^ p.2.2 ≤ dens p.1.1 p.1.2 := by
  have hs : Primrec fun p : (List Str × Str) × ℕ × ℕ ↦ size p.1.1 :=
    primrec_size.comp (Primrec.fst.comp .fst)
  refine PrimrecPred.of_eq (p := fun p : (List Str × Str) × ℕ × ℕ ↦
    p.2.1 * 2 ^ size p.1.1 ≤ cnt p.1.1 p.1.2 (size p.1.1) * 2 ^ p.2.2) ?_ fun p ↦ ?_
  · exact Primrec.nat_le.comp
      (Primrec.nat_mul.comp (Primrec.fst.comp .snd) (primrec_two_pow.comp hs))
      (Primrec.nat_mul.comp (primrec_cnt.comp (Primrec.pair .fst hs))
        (primrec_two_pow.comp (Primrec.snd.comp .snd)))
  · rw [dens, div_le_div_iff₀ (by positivity) (by positivity)]
    exact_mod_cast Iff.rfl

/-- Comparison with dyadic rationals from above is primitive recursive. -/
theorem primrecPred_dens_le : PrimrecPred fun p : (List Str × Str) × ℕ × ℕ ↦
    dens p.1.1 p.1.2 ≤ (p.2.1 : ℝ) / 2 ^ p.2.2 := by
  have hs : Primrec fun p : (List Str × Str) × ℕ × ℕ ↦ size p.1.1 :=
    primrec_size.comp (Primrec.fst.comp .fst)
  refine PrimrecPred.of_eq (p := fun p : (List Str × Str) × ℕ × ℕ ↦
    cnt p.1.1 p.1.2 (size p.1.1) * 2 ^ p.2.2 ≤ p.2.1 * 2 ^ size p.1.1) ?_ fun p ↦ ?_
  · exact Primrec.nat_le.comp
      (Primrec.nat_mul.comp (primrec_cnt.comp (Primrec.pair .fst hs))
        (primrec_two_pow.comp (Primrec.snd.comp .snd)))
      (Primrec.nat_mul.comp (Primrec.fst.comp .snd) (primrec_two_pow.comp hs))
  · rw [dens, div_le_div_iff₀ (by positivity) (by positivity)]
    exact_mod_cast Iff.rfl

end TopologyByExample.Forcing.RandomKept
