/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Points
public import TopologyByExample.Forcing.TrivialMiller.Counting
import TopologyByExample.Forcing.RandomGuess.RealChoice
import TopologyByExample.Forcing.RandomGuess.Weight
import TopologyByExample.Forcing.OneRandom.Lists
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Combinatorics.Enumerative.DoubleCounting
import Mathlib.Data.Set.Finite.List

/-!
# Random points and names of light clopen sets

Let `𝒩` be a countable arithmetically closed family of sets of natural numbers, and let `y` be a
point of the Cantor space which is random over `𝒩`. Let clopen sets `C m x` of measure at most
`2⁻ᵐ` be given for almost all points `x` by a function in `𝒩`, and let `R i` be a sequence in `𝒩`
of closed sets of positive measure. By Fubini's theorem the part of `R i` which consists of the `x`
such that `y ∈ C m x` for some `m ≥ i` has a relative measure which converges to zero.

* `exists_error`: this result.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.TrivialMiller

open MeasureTheory PartitionTight Filter Encodable OneRandom RandomGuess
open scoped ENNReal Topology

variable {𝒩 : Set (Set ℕ)} {ρ : ℕ → Set Str} {E : ℕ → ℕ → Set Str} {V : ℕ → ℕ → ℕ}
  {m n J : ℕ} {x y : ℕ → Bool}

/-! ### Powers -/

private theorem pow_half_le (m : ℕ) : (2⁻¹ : ℝ) ^ (m / 2) ≤ 4 / 3 * (3 / 4) ^ m := by
  obtain ⟨k, rfl | rfl⟩ := Nat.even_or_odd' m
  · rw [Nat.mul_div_cancel_left _ two_pos, pow_mul]
    have : (2⁻¹ : ℝ) ^ k ≤ ((3 / 4) ^ 2) ^ k := pow_le_pow_left₀ (by norm_num) (by norm_num) k
    have h0 : (0 : ℝ) ≤ ((3 / 4) ^ 2) ^ k := by positivity
    linarith
  · rw [show (2 * k + 1) / 2 = k by omega, pow_succ, pow_mul]
    have : (2⁻¹ : ℝ) ^ k ≤ ((3 / 4) ^ 2) ^ k := pow_le_pow_left₀ (by norm_num) (by norm_num) k
    linarith

private theorem summable_bound :
    Summable fun m : ℕ ↦ ((m : ℝ) + 1) * (4 / 3 * (3 / 4) ^ m) := by
  have h1 := summable_pow_mul_geometric_of_norm_lt_one 1 (r := (3 / 4 : ℝ)) (by norm_num)
  have h2 := summable_geometric_of_lt_one (r := (3 / 4 : ℝ)) (by norm_num) (by norm_num)
  refine ((h1.add h2).mul_left (4 / 3)).congr fun m ↦ ?_
  ring

/-! ### Light sets of strings -/

/-- The approximation at `s` has a member which is an initial segment of `z`. -/
private def HitS (E : ℕ → ℕ → Set Str) (V : ℕ → ℕ → ℕ) (m n : ℕ) (s z : Str) : Prop :=
  ∃ a : ℕ, Val E V m n s a ∧ ∃ t : Str, t ∈ listSet a ∧ t <+: z

/-- The strings of length `J` which are caught by the approximation at many nodes of the tree. -/
private def Big (R : Set Str) (E : ℕ → ℕ → Set Str) (V : ℕ → ℕ → ℕ) (m n J : ℕ) (z : Str) : Prop :=
  z.length = J ∧ count (· ∈ R) n < 2 ^ (m / 2) * count (fun s ↦ s ∈ R ∧ HitS E V m n s z) n

/-- The number of strings of a given length with an initial segment in a light set. -/
private theorem count_extend_le {T : Set Str} (hT : weight T ≤ 2⁻¹ ^ m) :
    (count (fun z ↦ ∃ t : Str, t ∈ T ∧ t <+: z) J : ℝ) ≤ 2 ^ J * 2⁻¹ ^ m := by
  have h1 := bits_count (fun z ↦ ∃ t : Str, t ∈ T ∧ t <+: z) J
  have h2 : bits {x | ∃ t : Str, t ∈ T ∧ t <+: seg x J} ≤ weight T := by
    calc bits {x | ∃ t : Str, t ∈ T ∧ t <+: seg x J}
        ≤ bits (⋃ t : Str, {x | t ∈ T ∧ x ∈ cyl t}) := by
          refine measure_mono fun x ⟨t, ht, h⟩ ↦ Set.mem_iUnion.mpr ⟨t, ht, ?_⟩
          rw [mem_cyl]
          exact (eq_seg h).symm
      _ ≤ ∑' t : Str, bits {x | t ∈ T ∧ x ∈ cyl t} := measure_iUnion_le _
      _ ≤ weight T := by
          refine tsum_le_tsum fun t ↦ ?_
          by_cases ht : t ∈ T
          · simp only [ht, true_and, Set.indicator_of_mem]
            refine le_of_eq ?_
            rw [Set.ofPred_mem_eq, ← ofReal_measureReal, bits_cyl, ENNReal.ofReal_pow (by norm_num),
              ENNReal.ofReal_inv_of_pos two_pos, ENNReal.ofReal_ofNat]
          · simp [ht]
  have h3 : bits.real {x | ∃ t : Str, t ∈ T ∧ t <+: seg x J} ≤ 2⁻¹ ^ m := by
    refine ENNReal.toReal_le_of_le_ofReal (by positivity) ((h2.trans hT).trans_eq ?_)
    rw [ENNReal.ofReal_pow (by norm_num), ENNReal.ofReal_inv_of_pos two_pos, ENNReal.ofReal_ofNat]
  rw [h1, div_le_iff₀ (by positivity)] at h3
  linarith

/-- **Few strings are caught often.** -/
private theorem count_big_le {R : Set Str} (h0 : 0 < count (· ∈ R) n)
    (hV : ∀ l, weight (listSet (V m l)) ≤ 2⁻¹ ^ m) :
    (count (Big R E V m n J) J : ℝ) ≤ 2 ^ J * 2⁻¹ ^ (m - m / 2) := by
  classical
  let A := (List.finite_length_eq Bool J).toFinset
  let B := (List.finite_length_eq Bool n).toFinset.filter (· ∈ R)
  have hB : count (· ∈ R) n = B.card := count_eq _ _
  have h1 := Finset.sum_card_bipartiteAbove_eq_sum_card_bipartiteBelow
    (s := B) (t := A) (r := HitS E V m n)
  have h2 (s : Str) : ((A.bipartiteAbove (HitS E V m n) s).card : ℝ) ≤ 2 ^ J * 2⁻¹ ^ m := by
    rcases Classical.em (∃ a, Val E V m n s a) with ⟨a, ha⟩ | hno
    · obtain ⟨l, h3, h4, h5, rfl⟩ := ha
      refine le_trans ?_ (count_extend_le (J := J) (hV l))
      rw [count_eq]
      refine Nat.cast_le.mpr (Finset.card_le_card fun z hz ↦ ?_)
      obtain ⟨h6, a, ⟨l', h7, h8, h9, rfl⟩, h10⟩ := Finset.mem_filter.mp hz
      obtain rfl : l' = l := by
        by_contra hne
        rcases Nat.lt_or_gt_of_ne hne with h | h
        exacts [h5 _ h h8, h9 _ h h4]
      exact Finset.mem_filter.mpr ⟨h6, h10⟩
    · rw [Finset.card_eq_zero.mpr]
      · simp only [Nat.cast_zero]
        positivity
      · exact Finset.filter_eq_empty_iff.mpr fun z _ ⟨a, ha, _⟩ ↦ hno ⟨a, ha⟩
  have h3 : (∑ z ∈ A, ((B.bipartiteBelow (HitS E V m n) z).card : ℝ)) ≤
      B.card * (2 ^ J * 2⁻¹ ^ m) := by
    have : (∑ z ∈ A, ((B.bipartiteBelow (HitS E V m n) z).card : ℝ)) =
        ∑ s ∈ B, ((A.bipartiteAbove (HitS E V m n) s).card : ℝ) := by exact_mod_cast h1.symm
    rw [this, ← nsmul_eq_mul]
    exact Finset.sum_le_card_nsmul _ _ _ fun s _ ↦ h2 s
  have h4 (z : Str) : count (fun s ↦ s ∈ R ∧ HitS E V m n s z) n =
      (B.bipartiteBelow (HitS E V m n) z).card := by
    rw [count_eq, Finset.bipartiteBelow, Finset.filter_filter]
  have h5 : (B.card : ℝ) * count (Big R E V m n J) J ≤
      2 ^ (m / 2) * ∑ z ∈ A, ((B.bipartiteBelow (HitS E V m n) z).card : ℝ) := by
    rw [count_eq, mul_comm, ← nsmul_eq_mul, Finset.mul_sum]
    refine (Finset.card_nsmul_le_sum _ _ _ fun z hz ↦ ?_).trans
      (Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _) fun _ _ _ ↦ by positivity)
    have h6 := (Finset.mem_filter.mp hz).2.2
    rw [h4, hB] at h6
    exact_mod_cast h6.le
  have hB0 : (0 : ℝ) < B.card := by exact_mod_cast hB ▸ h0
  have h6 : (B.card : ℝ) * count (Big R E V m n J) J ≤
      B.card * (2 ^ J * 2⁻¹ ^ (m - m / 2)) := by
    refine (h5.trans (mul_le_mul_of_nonneg_left h3 (by positivity))).trans_eq ?_
    have : (2⁻¹ : ℝ) ^ m = 2⁻¹ ^ (m / 2) * 2⁻¹ ^ (m - m / 2) := by
      rw [← pow_add]
      congr 1
      omega
    rw [this]
    have h7 : (2 : ℝ) ^ (m / 2) * 2⁻¹ ^ (m / 2) = 1 := by rw [← mul_pow]; norm_num
    linear_combination (B.card * 2 ^ J * 2⁻¹ ^ (m - m / 2) : ℝ) * h7
  exact le_of_mul_le_mul_left h6 hB0

private theorem weight_level (D : Str → Prop) (hD : ∀ z, D z → z.length = J) :
    weight {z | D z} ≤ ENNReal.ofReal (count D J / 2 ^ J) := by
  classical
  let A := (List.finite_length_eq Bool J).toFinset.filter D
  have hA (z : Str) : z ∈ A ↔ D z := by
    simp only [A, Finset.mem_filter, Set.Finite.mem_toFinset, Set.mem_ofPred_eq]
    exact ⟨fun h ↦ h.2, fun h ↦ ⟨hD z h, h⟩⟩
  rw [weight, tsum_eq_sum (s := A) fun z hz ↦ Set.indicator_of_notMem (fun h ↦ hz ((hA z).mpr h)) _,
    Finset.sum_congr rfl fun z hz ↦ (Set.indicator_of_mem (s := {z | D z}) ((hA z).mp hz) _).trans
      (by rw [hD z ((hA z).mp hz)]), Finset.sum_const, count_eq, div_eq_mul_inv,
    ENNReal.ofReal_mul (by positivity), ENNReal.ofReal_natCast, nsmul_eq_mul, ← inv_pow,
    ENNReal.ofReal_pow (by norm_num), ENNReal.ofReal_inv_of_pos two_pos, ENNReal.ofReal_ofNat]

/-- All light sets of strings together have finite weight. -/
private theorem weight_all {n J : ℕ → ℕ → ℕ} (h0 : ∀ i m, 0 < count (· ∈ ρ i) (n i m))
    (hV : ∀ m l, weight (listSet (V m l)) ≤ 2⁻¹ ^ m) :
    weight {z | ∃ i m : ℕ, i ≤ m ∧ Big (ρ i) E V m (n i m) (J i m) z} ≠ ∞ := by
  have h1 (i m) : weight {z | Big (ρ i) E V m (n i m) (J i m) z} ≤
      ENNReal.ofReal (4 / 3 * (3 / 4) ^ m) := by
    refine (weight_level _ fun z hz ↦ hz.1).trans (ENNReal.ofReal_le_ofReal ?_)
    rw [div_le_iff₀ (by positivity), mul_comm]
    refine (count_big_le (h0 i m) (hV m)).trans (mul_le_mul_of_nonneg_left ?_ (by positivity))
    exact (pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)).trans (pow_half_le m)
  have h2 : weight {z | ∃ i m : ℕ, i ≤ m ∧ Big (ρ i) E V m (n i m) (J i m) z} ≤
      ∑' m : ℕ, ENNReal.ofReal (((m : ℝ) + 1) * (4 / 3 * (3 / 4) ^ m)) := by
    calc _ ≤ weight (⋃ m : ℕ, ⋃ i : Fin (m + 1), {z | Big (ρ i) E V m (n i m) (J i m) z}) := by
          refine weight_mono fun z ⟨i, m, h, hz⟩ ↦ Set.mem_iUnion.mpr ⟨m, Set.mem_iUnion.mpr
            ⟨⟨i, Nat.lt_succ_of_le h⟩, hz⟩⟩
      _ ≤ ∑' m : ℕ, weight (⋃ i : Fin (m + 1), {z | Big (ρ i) E V m (n i m) (J i m) z}) :=
          weight_iUnion_le _
      _ ≤ _ := by
          refine tsum_le_tsum fun m ↦ (weight_iUnion_le _).trans ?_
          rw [tsum_fintype]
          refine (Finset.sum_le_card_nsmul Finset.univ _ _
            fun (i : Fin (m + 1)) _ ↦ h1 i m).trans_eq ?_
          rw [Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, ← Nat.cast_succ,
            ENNReal.ofReal_mul (p := ((m.succ : ℕ) : ℝ)) (by positivity), ENNReal.ofReal_natCast]
  exact ne_top_of_le_ne_top summable_bound.tsum_ofReal_ne_top h2

/-! ### The choices are arithmetical -/

section Arith

variable (h𝒩 : ArithClosed 𝒩) (hρA : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ ρ p.1)
  (hEA : Ar 𝒩 fun p : (ℕ × ℕ) × Str ↦ p.2 ∈ E p.1.1 p.1.2)
  (hVA : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ V p.1.1 p.1.2 = p.2)

include h𝒩 hEA hVA in
private theorem ar_val : Ar 𝒩 fun p : ℕ × ℕ × Str × ℕ ↦ Val E V p.1 p.2.1 p.2.2.1 p.2.2.2 := by
  obtain ⟨P, hP, hP'⟩ : ∃ P : (ℕ × ℕ) × Str → Prop, Ar 𝒩 P ∧ ∀ m l s, s ∈ E m l ↔ P ((m, l), s) :=
    ⟨_, hEA, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : (ℕ × ℕ) × ℕ → Prop, Ar 𝒩 Q ∧ ∀ m l a, V m l = a ↔ Q ((m, l), a) :=
    ⟨_, hVA, fun _ _ _ ↦ Iff.rfl⟩
  simp only [Val, hP', hQ']
  arith h𝒩 [hP, hQ]

include h𝒩 hρA hEA hVA in
private theorem ar_stable :
    Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ Stable (ρ p.1.1) E V p.1.2 p.2 := by
  obtain ⟨P, hP, hP'⟩ : ∃ P : ℕ × ℕ × Str × ℕ → Prop, Ar 𝒩 P ∧
    ∀ m n s a, Val E V m n s a ↔ P (m, n, s, a) := ⟨_, ar_val h𝒩 hEA hVA, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ i s, s ∈ ρ i ↔ Q (i, s) :=
    ⟨_, hρA, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨C, hC, hC'⟩ : ∃ C : (ℕ × ℕ × ℕ × ℕ) × ℕ → Prop, Ar 𝒩 C ∧ ∀ i m n n' c,
      count (fun s ↦ s ∈ ρ i ∧ Dis E V m n n' s) n' = c ↔ C ((i, m, n, n'), c) := by
    refine ⟨_, ar_count h𝒩 (α := ℕ × ℕ × ℕ × ℕ) (D := fun q s ↦ s ∈ ρ q.1 ∧
      Dis E V q.2.1 q.2.2.1 q.2.2.2 s) ?_ (L := fun q ↦ q.2.2.2) (by
        exact Primrec.snd.comp (Primrec.snd.comp Primrec.snd)), fun _ _ _ _ _ ↦ Iff.rfl⟩
    simp only [Dis, hP', hQ', iff_def]
    arith h𝒩 [hP, hQ]
  obtain ⟨C', hc, hc'⟩ : ∃ C : (ℕ × ℕ) × ℕ → Prop, Ar 𝒩 C ∧ ∀ i n c,
      count (· ∈ ρ i) n = c ↔ C ((i, n), c) := by
    refine ⟨_, ar_count h𝒩 (α := ℕ × ℕ) (D := fun q s ↦ s ∈ ρ q.1) ?_ (L := fun q ↦ q.2)
      Primrec.snd, fun _ _ _ ↦ Iff.rfl⟩
    simp only [hQ']
    arith h𝒩 [hQ]
  have : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ ∀ n' : ℕ, p.2 ≤ n' → ∃ c₁ c₂ c₃ : ℕ,
      C ((p.1.1, p.1.2, p.2, n'), c₁) ∧ C' ((p.1.1, n'), c₂) ∧ C' ((p.1.1, p.2), c₃) ∧
        2 ^ p.1.2 * c₁ ≤ c₂ ∧ c₃ * 2 ^ n' ≤ 2 * 2 ^ p.2 * c₂ := by
    arith h𝒩 [hC, hc, Primrec.nat_mul, primrec_two_pow]
  refine this.of_iff fun p ↦ forall₂_congr fun n' _ ↦ ?_
  simp only [← hC', ← hc']
  constructor
  · rintro ⟨_, _, _, rfl, rfl, rfl, h⟩
    exact h
  · exact fun h ↦ ⟨_, _, _, rfl, rfl, rfl, h⟩

include h𝒩 hρA hEA hVA in
private theorem ar_big {n J : ℕ × ℕ → ℕ} (hn : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ n p.1 = p.2)
    (hJ : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ J p.1 = p.2) :
    Ar 𝒩 fun z : Str ↦ z ∈ {z | ∃ i m : ℕ, i ≤ m ∧ Big (ρ i) E V m (n (i, m)) (J (i, m)) z} := by
  obtain ⟨P, hP, hP'⟩ : ∃ P : ℕ × ℕ × Str × ℕ → Prop, Ar 𝒩 P ∧
    ∀ m n s a, Val E V m n s a ↔ P (m, n, s, a) := ⟨_, ar_val h𝒩 hEA hVA, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ i s, s ∈ ρ i ↔ Q (i, s) :=
    ⟨_, hρA, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨C, hC, hC'⟩ : ∃ C : (ℕ × ℕ × ℕ × Str) × ℕ → Prop, Ar 𝒩 C ∧ ∀ i m n z c,
      count (fun s ↦ s ∈ ρ i ∧ HitS E V m n s z) n = c ↔ C ((i, m, n, z), c) := by
    refine ⟨_, ar_count h𝒩 (α := ℕ × ℕ × ℕ × Str) (D := fun q s ↦ s ∈ ρ q.1 ∧
      HitS E V q.2.1 q.2.2.1 s q.2.2.2) ?_ (L := fun q ↦ q.2.2.1) (by
        exact Primrec.fst.comp (Primrec.snd.comp Primrec.snd)), fun _ _ _ _ _ ↦ Iff.rfl⟩
    simp only [HitS, hP', hQ', listSet, Set.mem_ofPred_eq]
    arith h𝒩 [hP, hQ]
  obtain ⟨C', hc, hc'⟩ : ∃ C : (ℕ × ℕ) × ℕ → Prop, Ar 𝒩 C ∧ ∀ i n c,
      count (· ∈ ρ i) n = c ↔ C ((i, n), c) := by
    refine ⟨_, ar_count h𝒩 (α := ℕ × ℕ) (D := fun q s ↦ s ∈ ρ q.1) ?_ (L := fun q ↦ q.2)
      Primrec.snd, fun _ _ _ ↦ Iff.rfl⟩
    simp only [hQ']
    arith h𝒩 [hQ]
  obtain ⟨N, hN, hN'⟩ : ∃ N : (ℕ × ℕ) × ℕ → Prop, Ar 𝒩 N ∧ ∀ q k, n q = k ↔ N (q, k) :=
    ⟨_, hn, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨L, hL, hL'⟩ : ∃ N : (ℕ × ℕ) × ℕ → Prop, Ar 𝒩 N ∧ ∀ q k, J q = k ↔ N (q, k) :=
    ⟨_, hJ, fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒩 fun z : Str ↦ ∃ i m k c₁ c₂ : ℕ, i ≤ m ∧ N ((i, m), k) ∧ L ((i, m), z.length) ∧
      C' ((i, k), c₁) ∧ C ((i, m, k, z), c₂) ∧ c₁ < 2 ^ (m / 2) * c₂ := by
    arith h𝒩 [hN, hL, hC, hc, Primrec.nat_mul, primrec_two_pow, Primrec.nat_div]
  refine this.of_iff fun z ↦ exists₂_congr fun i m ↦ ?_
  simp only [← hC', ← hc', ← hN', ← hL', Big]
  constructor
  · rintro ⟨_, _, _, h, rfl, h1, rfl, rfl, h2⟩
    exact ⟨h, h1.symm, h2⟩
  · exact fun ⟨h, h1, h2⟩ ↦ ⟨_, _, _, h, rfl, h1.symm, rfl, rfl, h2⟩

include h𝒩 hVA in
private theorem ar_long {n : ℕ × ℕ → ℕ} (hn : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ n p.1 = p.2) :
    Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ p.1.1 ≤ p.2 ∧ ∀ l < n p.1, ∀ t : Str, t ∈ listSet (V p.1.2 l) →
      t.length ≤ p.2 := by
  obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : (ℕ × ℕ) × ℕ → Prop, Ar 𝒩 Q ∧ ∀ m l a, V m l = a ↔ Q ((m, l), a) :=
    ⟨_, hVA, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨N, hN, hN'⟩ : ∃ N : (ℕ × ℕ) × ℕ → Prop, Ar 𝒩 N ∧ ∀ q k, n q = k ↔ N (q, k) :=
    ⟨_, hn, fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ p.1.1 ≤ p.2 ∧ ∀ (l k : ℕ), N (p.1, k) → l < k →
      ∀ (a : ℕ) (t : Str), Q ((p.1.2, l), a) → (∃ L : List Str, encode L = a ∧ t ∈ L) →
        t.length ≤ p.2 := by
    arith h𝒩 [hN, hQ]
  refine this.of_iff fun p ↦ and_congr_right fun _ ↦ forall_congr' fun l ↦ ?_
  simp only [← hN', ← hQ', listSet, Set.mem_ofPred_eq]
  constructor
  · exact fun h hl t ht ↦ h _ rfl hl _ t rfl ht
  · rintro h _ rfl hl _ t rfl ht
    exact h hl t ht

end Arith

/-! ### The theorem -/

/-- The error at a single place. -/
private theorem error_le {R : Set Str} (hR : Closed R) (hE : ∀ m l, Closed (E m l))
    (hx : ∀ᵐ x ∂bits, ∃ l, x ∈ body (E m l)) (hs : Stable R E V m n)
    (hJ : ∀ l < n, ∀ t : Str, t ∈ listSet (V m l) → t.length ≤ J)
    (hy : ¬ Big R E V m n J (seg y J)) :
    bits.real {x | x ∈ body R ∧ ∃ a, Right E V m x a ∧ ∃ t : Str, t ∈ listSet a ∧
      t = seg y t.length} ≤ 4 * (3 / 4) ^ m * bits.real (body R) := by
  have hβ : 0 ≤ bits.real (body R) := measureReal_nonneg
  have h1 : bits.real {x | seg x n ∈ R ∧ HitS E V m n (seg x n) (seg y J)} ≤
      2 * 2⁻¹ ^ (m / 2) * bits.real (body R) := by
    have h2 : (count (· ∈ R) n : ℝ) / 2 ^ n ≤ 2 * bits.real (body R) := by
      refine ge_of_tendsto ((tendsto_count hR).const_mul 2) ?_
      filter_upwards [eventually_ge_atTop n] with n' hn
      rw [mul_div_assoc', div_le_div_iff₀ (by positivity) (by positivity)]
      have := (hs n' hn).2
      have : (count (· ∈ R) n : ℝ) * 2 ^ n' ≤ 2 * 2 ^ n * count (· ∈ R) n' := by exact_mod_cast this
      linarith
    have h3 : (2 : ℝ) ^ (m / 2) * count (fun s ↦ s ∈ R ∧ HitS E V m n s (seg y J)) n ≤
        count (· ∈ R) n := by
      have := not_lt.mp fun h ↦ hy ⟨by simp, h⟩
      exact_mod_cast this
    rw [bits_count fun s ↦ s ∈ R ∧ HitS E V m n s (seg y J)]
    calc (count (fun s ↦ s ∈ R ∧ HitS E V m n s (seg y J)) n : ℝ) / 2 ^ n
        ≤ (2⁻¹ ^ (m / 2) * count (· ∈ R) n) / 2 ^ n := by
          refine div_le_div_of_nonneg_right ?_ (by positivity)
          rw [inv_pow, inv_mul_eq_div, le_div_iff₀ (by positivity)]
          linarith
      _ = 2⁻¹ ^ (m / 2) * (count (· ∈ R) n / 2 ^ n) := by ring
      _ ≤ 2⁻¹ ^ (m / 2) * (2 * bits.real (body R)) :=
          mul_le_mul_of_nonneg_left h2 (by positivity)
      _ = _ := by ring
  have h2 := hs.error hR hE hx
  let A : Set (ℕ → Bool) := {x | x ∈ body R ∧ ∃ a, ¬ (Val E V m n (seg x n) a ↔ Right E V m x a)}
  let B : Set (ℕ → Bool) := {x | seg x n ∈ R ∧ HitS E V m n (seg x n) (seg y J)}
  have hsub : {x | x ∈ body R ∧ ∃ a, Right E V m x a ∧ ∃ t : Str, t ∈ listSet a ∧
      t = seg y t.length} ⊆ A ∪ B := by
    rintro x ⟨hxR, a, ha, t, ht, hty⟩
    by_cases h : Val E V m n (seg x n) a
    · refine .inr ⟨hxR n, a, h, t, ht, ?_⟩
      obtain ⟨l, hl, -, -, rfl⟩ := h
      rw [hty]
      exact seg_prefix y (hJ l hl t ht)
    · exact .inl ⟨hxR, a, fun h' ↦ h (h'.mpr ha)⟩
  refine (measureReal_mono hsub).trans ((measureReal_union_le _ _).trans
    ((add_le_add h2 h1).trans ?_))
  rw [← add_mul]
  refine mul_le_mul_of_nonneg_right ?_ hβ
  have h3 := pow_half_le m
  have h4 : (2⁻¹ : ℝ) ^ m ≤ (3 / 4) ^ m := pow_le_pow_left₀ (by norm_num) (by norm_num) m
  have h5 : (0 : ℝ) ≤ (3 / 4) ^ m := by positivity
  linarith

/-- **Fubini's theorem for a random point.** Let `y` be random over the family `𝒩`, and let trees
`E m l` and codes `V m l` of light sets of strings be given in `𝒩`. For trees `ρ i` of positive
measure given in `𝒩`, the relative measure of the set of the branches of `ρ i` for which some set
with index `m ≥ i` contains an initial segment of `y` converges to zero. -/
theorem exists_error (h𝒩 : ArithClosed 𝒩) (hρA : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ ρ p.1)
    (hEA : Ar 𝒩 fun p : (ℕ × ℕ) × Str ↦ p.2 ∈ E p.1.1 p.1.2)
    (hVA : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ V p.1.1 p.1.2 = p.2)
    (hV : ∀ m l, weight (listSet (V m l)) ≤ 2⁻¹ ^ m) (hρ : ∀ i, Closed (ρ i))
    (hρ0 : ∀ i, 0 < bits.real (body (ρ i))) (hE : ∀ m l, Closed (E m l))
    (hx : ∀ᵐ x ∂bits, ∀ m, ∃ l, x ∈ body (E m l))
    (hy : ∀ T : Set Str, (Ar 𝒩 fun s ↦ s ∈ T) → weight T ≠ ∞ → Passes y T)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ K, ∀ i ≥ K, bits.real {x | x ∈ body (ρ i) ∧ ∃ m ≥ i, ∃ a, Right E V m x a ∧
      ∃ t : Str, t ∈ listSet a ∧ t = seg y t.length} ≤ ε * bits.real (body (ρ i)) := by
  classical
  have hx' (m) : ∀ᵐ x ∂bits, ∃ l, x ∈ body (E m l) := hx.mono fun x h ↦ h m
  obtain ⟨n, hn, hns⟩ := exists_fun h𝒩 (α := ℕ × ℕ) (β := ℕ)
    (R := fun p n ↦ Stable (ρ p.1) E V p.2 n) (ar_stable h𝒩 hρA hEA hVA)
    fun p ↦ exists_stable (hρ p.1) (hρ0 p.1) hE p.2 (hx' p.2)
  obtain ⟨J, hJ, hJs⟩ := exists_fun h𝒩 (α := ℕ × ℕ) (β := ℕ)
    (R := fun p J ↦ p.1 ≤ J ∧ ∀ l < n p, ∀ t : Str, t ∈ listSet (V p.2 l) → t.length ≤ J)
    (ar_long h𝒩 hVA hn) fun p ↦ by
      have h1 (l : ℕ) : ∃ B, ∀ t : Str, t ∈ listSet (V p.2 l) → t.length ≤ B := by
        by_cases h : ∃ L : List Str, encode L = V p.2 l
        · obtain ⟨L, hL⟩ := h
          refine ⟨(L.map List.length).sum, fun t ⟨L', hL', ht⟩ ↦ ?_⟩
          obtain rfl := encode_injective (hL'.trans hL.symm)
          exact List.le_sum_of_mem (List.mem_map_of_mem ht)
        · exact ⟨0, fun t ⟨L, hL, _⟩ ↦ (h ⟨L, hL⟩).elim⟩
      choose B hB using h1
      refine ⟨p.1 + (Finset.range (n p)).sup B, by omega, fun l hl t ht ↦ (hB l t ht).trans ?_⟩
      have := Finset.le_sup (f := B) (Finset.mem_range.mpr hl)
      omega
  have hpos (i m : ℕ) : 0 < count (· ∈ ρ i) (n (i, m)) := by
    have h := (hρ0 i).trans_le (body_le (ρ i) (n (i, m)))
    by_contra! h0
    simp [Nat.le_zero.mp h0] at h
  obtain ⟨K, hK⟩ := hy _ (ar_big h𝒩 hρA hEA hVA hn hJ)
    (weight_all (n := fun i m ↦ n (i, m)) (J := fun i m ↦ J (i, m)) hpos hV)
  have hsum : Summable fun j : ℕ ↦ (4 : ℝ) * (3 / 4) ^ j :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left 4
  obtain ⟨K', hK'⟩ : ∃ K', ∀ i ≥ K', (16 : ℝ) * (3 / 4) ^ i ≤ ε := by
    have h := (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (3 / 4 : ℝ)) (by norm_num)
      (by norm_num)).const_mul 16
    rw [mul_zero] at h
    exact eventually_atTop.mp (h.eventually_le_const hε)
  refine ⟨max K K', fun i hi ↦ ?_⟩
  have hβ := (hρ0 i).le
  let A (m : ℕ) : Set (ℕ → Bool) := {x | x ∈ body (ρ i) ∧ ∃ a, Right E V m x a ∧
    ∃ t : Str, t ∈ listSet a ∧ t = seg y t.length}
  have hA (j : ℕ) : bits.real (A (i + j)) ≤ 4 * (3 / 4) ^ (i + j) * bits.real (body (ρ i)) := by
    refine error_le (hρ i) hE (hx' _) (hns (i, i + j)) (hJs (i, i + j)).2 fun h ↦ ?_
    exact hK _ (((le_max_left _ _).trans hi).trans (hJs (i, i + j)).1)
      ⟨i, i + j, Nat.le_add_right _ _, h⟩
  have h1 : HasSum (fun j : ℕ ↦ 4 * (3 / 4) ^ (i + j) * bits.real (body (ρ i)))
      (16 * (3 / 4) ^ i * bits.real (body (ρ i))) := by
    have := (hasSum_geometric_of_lt_one (r := (3 / 4 : ℝ)) (by norm_num) (by norm_num)).mul_left
      (4 * (3 / 4) ^ i * bits.real (body (ρ i)))
    convert this using 1
    · ext j
      rw [pow_add]
      ring
    · norm_num
      ring
  refine le_trans ?_ (mul_le_mul_of_nonneg_right (hK' i ((le_max_right _ _).trans hi)) hβ)
  refine ENNReal.toReal_le_of_le_ofReal (by positivity) ?_
  calc bits _ ≤ bits (⋃ j, A (i + j)) := by
        refine measure_mono fun x ⟨hxR, m, hm, h⟩ ↦ Set.mem_iUnion.mpr ⟨m - i, ?_⟩
        rw [Nat.add_sub_cancel' hm]
        exact ⟨hxR, h⟩
    _ ≤ ∑' j, bits (A (i + j)) := measure_iUnion_le _
    _ ≤ ∑' j, ENNReal.ofReal (4 * (3 / 4) ^ (i + j) * bits.real (body (ρ i))) :=
        tsum_le_tsum fun j ↦ by
          rw [← ofReal_measureReal (μ := bits) (s := A (i + j))]
          exact ENNReal.ofReal_le_ofReal (hA j)
    _ = _ := by
        rw [← ENNReal.ofReal_tsum_of_nonneg (fun j ↦ by positivity) h1.summable, h1.tsum_eq]

end TopologyByExample.Forcing.TrivialMiller
