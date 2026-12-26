/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.System
public import TopologyByExample.Forcing.TrivialMiller.Fubini
import TopologyByExample.Forcing.RandomGuess.RealChoice
import all TopologyByExample.Forcing.TrivialMiller.Fubini
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Combinatorics.Enumerative.DoubleCounting
import Mathlib.Data.Set.Finite.List

/-!
# Random points and names of narrow lists of strings

Let `𝒩` be a countable arithmetically closed family of sets of natural numbers, and let `y` be a
point of the Cantor space which avoids almost all lists of each sequence in `𝒩` whose `m`-th list
consists of strings of length `k m` and is narrow. Let narrow lists `C m x` be given for almost all
points `x` by a function in `𝒩`, and let `R i` be a sequence in `𝒩` of closed sets of positive
measure. The strings which belong to `C m x` for many points `x` of `R i` with `i ≤ m` form a narrow
list. So the part of `R i` which consists of the `x` such that `C m x` contains an initial segment
of `y` for some `m ≥ i` has a relative measure which converges to zero.

* `exists_error_lists`: this result.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.RandomPoint

open MeasureTheory PartitionTight Filter Encodable OneRandom RandomGuess TrivialMiller PointKept
open MeasuredQSet
open scoped ENNReal Topology

variable {𝒩 : Set (Set ℕ)} {ρ : ℕ → Set Str} {E : ℕ → ℕ → Set Str} {V : ℕ → ℕ → ℕ}
  {k : ℕ → ℕ} {e m n : ℕ} {y : ℕ → Bool}

/-- **Few strings are caught often.** -/
private theorem count_big_le {R : Set Str} (h0 : 0 < count (· ∈ R) n)
    (hV : ∀ l, IsTest k e m (V m l)) :
    count (Big R E V m n (k m)) (k m) ≤ 2 ^ (m / 2) * maxWidth e m := by
  classical
  let A := (List.finite_length_eq Bool (k m)).toFinset
  let B := (List.finite_length_eq Bool n).toFinset.filter (· ∈ R)
  have hB : count (· ∈ R) n = B.card := count_eq _ _
  have h1 := Finset.sum_card_bipartiteAbove_eq_sum_card_bipartiteBelow
    (s := B) (t := A) (r := HitS E V m n)
  have h2 (s : Str) : (A.bipartiteAbove (HitS E V m n) s).card ≤ maxWidth e m := by
    rcases Classical.em (∃ a, Val E V m n s a) with ⟨a, ha⟩ | hno
    · obtain ⟨l, h3, h4, h5, rfl⟩ := ha
      obtain ⟨t, ht, -, htl, htw⟩ := hV l
      refine le_trans (Finset.card_le_card (t := t.toFinset) fun z hz ↦ ?_)
        ((List.toFinset_card_le _).trans (le_maxWidth htw))
      obtain ⟨h6, a, ⟨l', h7, h8, h9, rfl⟩, s', hs', h10⟩ := Finset.mem_filter.mp hz
      obtain rfl : l' = l := by
        by_contra hne
        rcases Nat.lt_or_gt_of_ne hne with h | h
        exacts [h5 _ h h8, h9 _ h h4]
      obtain ⟨t', ht', hs'⟩ := hs'
      obtain rfl := encode_injective (ht'.trans ht.symm)
      have h11 : z.length = k m := by simpa [A] using h6
      rw [← h10.eq_of_length ((htl s' hs').trans h11.symm)]
      exact List.mem_toFinset.mpr hs'
    · rw [Finset.card_eq_zero.mpr]
      · exact Nat.zero_le _
      · exact Finset.filter_eq_empty_iff.mpr fun z _ ⟨a, ha, _⟩ ↦ hno ⟨a, ha⟩
  have h3 : (∑ z ∈ A, (B.bipartiteBelow (HitS E V m n) z).card) ≤ B.card * maxWidth e m := by
    rw [← h1, ← smul_eq_mul]
    exact Finset.sum_le_card_nsmul _ _ _ fun s _ ↦ h2 s
  have h4 (z : Str) : count (fun s ↦ s ∈ R ∧ HitS E V m n s z) n =
      (B.bipartiteBelow (HitS E V m n) z).card := by
    rw [count_eq, Finset.bipartiteBelow, Finset.filter_filter]
  have h5 : count (Big R E V m n (k m)) (k m) * B.card ≤
      2 ^ (m / 2) * ∑ z ∈ A, (B.bipartiteBelow (HitS E V m n) z).card := by
    rw [count_eq, ← smul_eq_mul, Finset.mul_sum]
    refine (Finset.card_nsmul_le_sum _ _ _ fun z hz ↦ ?_).trans
      (Finset.sum_le_sum_of_subset (Finset.filter_subset _ _))
    have h6 := (Finset.mem_filter.mp hz).2.2
    rw [h4, hB] at h6
    exact h6.le
  refine Nat.le_of_mul_le_mul_right (h5.trans ((Nat.mul_le_mul_left _ h3).trans_eq ?_)) (hB ▸ h0)
  ring

/-- Membership in the list of the strings which are caught often is arithmetical. -/
private theorem ar_often (h𝒩 : ArithClosed 𝒩) (hρA : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ ρ p.1)
    (hEA : Ar 𝒩 fun p : (ℕ × ℕ) × Str ↦ p.2 ∈ E p.1.1 p.1.2)
    (hVA : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ V p.1.1 p.1.2 = p.2)
    (hk : Ar 𝒩 fun p : ℕ × ℕ ↦ k p.1 = p.2) {n : ℕ × ℕ → ℕ}
    (hn : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ n p.1 = p.2) :
    Ar 𝒩 fun p : ℕ × Str ↦ ∃ i : ℕ, i ≤ p.1 ∧ Big (ρ i) E V p.1 (n (i, p.1)) (k p.1) p.2 := by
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
  obtain ⟨L, hL, hL'⟩ : ∃ N : ℕ × ℕ → Prop, Ar 𝒩 N ∧ ∀ q j, k q = j ↔ N (q, j) :=
    ⟨_, hk, fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒩 fun p : ℕ × Str ↦ ∃ i j c₁ c₂ : ℕ, i ≤ p.1 ∧ N ((i, p.1), j) ∧
      L (p.1, p.2.length) ∧ C' ((i, j), c₁) ∧ C ((i, p.1, j, p.2), c₂) ∧
        c₁ < 2 ^ (p.1 / 2) * c₂ := by
    arith h𝒩 [hN, hL, hC, hc, Primrec.nat_mul, primrec_two_pow, Primrec.nat_div]
  refine this.of_iff fun p ↦ exists_congr fun i ↦ ?_
  simp only [← hC', ← hc', ← hN', ← hL', Big]
  constructor
  · rintro ⟨_, _, _, h, rfl, h1, rfl, rfl, h2⟩
    exact ⟨h, h1.symm, h2⟩
  · exact fun ⟨h, h1, h2⟩ ↦ ⟨_, _, _, h, rfl, h1.symm, rfl, rfl, h2⟩

/-- The strings which are caught often belong to the lists of a narrow sequence. -/
private theorem exists_often (h𝒩 : ArithClosed 𝒩) (hρA : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ ρ p.1)
    (hEA : Ar 𝒩 fun p : (ℕ × ℕ) × Str ↦ p.2 ∈ E p.1.1 p.1.2)
    (hVA : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ V p.1.1 p.1.2 = p.2)
    (hk : Ar 𝒩 fun p : ℕ × ℕ ↦ k p.1 = p.2) {n : ℕ × ℕ → ℕ}
    (hn : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ n p.1 = p.2) (hV : ∀ m l, IsTest k e m (V m l))
    (h0 : ∀ i m, 0 < count (· ∈ ρ i) (n (i, m))) :
    ∃ (e' : ℕ) (a : ℕ → ℕ) (K : ℕ), (Ar 𝒩 fun p : ℕ × ℕ ↦ a p.1 = p.2) ∧
      (∀ m, IsTest k e' m (a m)) ∧ ∀ m ≥ K, ∀ i ≤ m, ∀ z,
        Big (ρ i) E V m (n (i, m)) (k m) z → z ∈ listSet (a m) := by
  classical
  obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ m z,
      (∃ i : ℕ, i ≤ m ∧ Big (ρ i) E V m (n (i, m)) (k m) z) ↔ Q (m, z) :=
    ⟨_, ar_often h𝒩 hρA hEA hVA hk hn, fun _ _ ↦ Iff.rfl⟩
  have h1 : Narrow fun m ↦ (m + 1) * (2 ^ (m / 2) * maxWidth e m) := by
    refine Narrow.mul ((narrow_two_pow 1).mono (.of_forall fun m ↦ ?_))
      (Narrow.mul ((narrow_two_pow 1).mono (.of_forall fun m ↦ ?_)) (narrow_maxWidth e))
    · rw [pow_one]
      exact (Nat.lt_succ_self (m + 1)).le.trans Nat.lt_two_pow_self.le
    · rw [pow_one]
      exact Nat.pow_le_pow_right two_pos (by omega)
  obtain ⟨e', he'⟩ := h1
  obtain ⟨K, hK⟩ := eventually_atTop.mp he'
  have h2 (m : ℕ) : ∃ t : List Str, t.Nodup ∧ (∀ z, z ∈ t ↔ Q (m, z)) ∧
      t.length ≤ (m + 1) * (2 ^ (m / 2) * maxWidth e m) := by
    let S : Finset Str := (Finset.range (m + 1)).biUnion fun i ↦
      (List.finite_length_eq Bool (k m)).toFinset.filter
        (Big (ρ i) E V m (n (i, m)) (k m))
    refine ⟨S.toList, S.nodup_toList, fun z ↦ ?_, ?_⟩
    · rw [← hQ']
      simp only [S, Finset.mem_toList, Finset.mem_biUnion, Finset.mem_range, Finset.mem_filter,
        Set.Finite.mem_toFinset, Set.mem_ofPred_eq, Nat.lt_succ_iff]
      exact exists_congr fun i ↦ and_congr_right fun _ ↦ ⟨fun h ↦ h.2, fun h ↦ ⟨h.1, h⟩⟩
    · rw [Finset.length_toList]
      refine (Finset.card_biUnion_le_card_mul _ _ (2 ^ (m / 2) * maxWidth e m) fun i _ ↦ ?_).trans
        (by rw [Finset.card_range])
      rw [← count_eq]
      exact count_big_le (h0 i m) (hV m)
  obtain ⟨a, ha, haR⟩ := exists_fun h𝒩 (α := ℕ) (β := List Str)
    (R := fun m t ↦ (m < K ∧ t.length = 0) ∨ (K ≤ m ∧
      (∀ i j : ℕ, i < j → j < t.length → t[i]? ≠ t[j]?) ∧
        ∀ z : Str, (z ∈ t → Q (m, z)) ∧ (Q (m, z) → z ∈ t))) (by
      have h3 : Primrec fun _ : ℕ × List Str ↦ K := .const _
      arith h𝒩 [hQ, h3]) fun m ↦ by
      rcases Nat.lt_or_ge m K with h | h
      · exact ⟨[], .inl ⟨h, rfl⟩⟩
      · obtain ⟨t, h3, h4, -⟩ := h2 m
        exact ⟨t, .inr ⟨h, List.nodup_iff_getElem?_ne_getElem?.mp h3, fun z ↦ iff_def.mp (h4 z)⟩⟩
  refine ⟨e', fun m ↦ encode (a m), K, ?_, fun m ↦ ?_, fun m hm i hi z hz ↦ ?_⟩
  · obtain ⟨P, hP, hP'⟩ : ∃ P : ℕ × List Str → Prop, Ar 𝒩 P ∧ ∀ m t, a m = t ↔ P (m, t) :=
      ⟨_, ha, fun _ _ ↦ Iff.rfl⟩
    have : Ar 𝒩 fun p : ℕ × ℕ ↦ ∃ t : List Str, P (p.1, t) ∧ encode t = p.2 := by
      arith h𝒩 [hP]
    refine this.of_iff fun p ↦ ⟨?_, fun h ↦ ⟨_, (hP' _ _).mp rfl, h⟩⟩
    rintro ⟨t, h1, h2⟩
    rw [← hP'] at h1
    dsimp only
    rw [h1, h2]
  · dsimp only
    rcases haR m with ⟨-, h⟩ | ⟨hm, h3, h4⟩
    · rw [List.length_eq_zero_iff.mp h]
      exact isTest_nil
    · have h3 := List.nodup_iff_getElem?_ne_getElem?.mpr h3
      obtain ⟨t, h5, h6, h7⟩ := h2 m
      refine ⟨a m, rfl, h3, fun z hz ↦ ?_, (hK m hm).le ?_⟩
      · obtain ⟨i, -, h⟩ := (hQ' m z).mpr ((h4 z).1 hz)
        exact h.1
      · rw [((List.perm_ext_iff_of_nodup h3 h5).mpr fun z ↦
          (iff_def.mpr (h4 z)).trans (h6 z).symm).length_eq]
        exact h7
  · rcases haR m with ⟨h, -⟩ | ⟨-, -, h4⟩
    · omega
    · exact ⟨a m, rfl, (h4 z).2 ((hQ' m z).mp ⟨i, hi, hz⟩)⟩

/-- **Fubini's theorem for a point which avoids narrow lists.** Let trees `E m l` and codes `V m l`
of narrow lists of strings of length `k m` be given in `𝒩`. For trees `ρ i` of positive measure
given in `𝒩`, the relative measure of the set of the branches of `ρ i` for which some list with
index `m ≥ i` contains an initial segment of `y` converges to zero. -/
theorem exists_error_lists (h𝒩 : ArithClosed 𝒩) (hρA : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ ρ p.1)
    (hEA : Ar 𝒩 fun p : (ℕ × ℕ) × Str ↦ p.2 ∈ E p.1.1 p.1.2)
    (hVA : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ V p.1.1 p.1.2 = p.2)
    (hk : Ar 𝒩 fun p : ℕ × ℕ ↦ k p.1 = p.2)
    (hV : ∀ m l, IsTest k e m (V m l)) (hρ : ∀ i, Closed (ρ i))
    (hρ0 : ∀ i, 0 < bits.real (body (ρ i))) (hE : ∀ m l, Closed (E m l))
    (hx : ∀ᵐ x ∂bits, ∀ m, ∃ l, x ∈ body (E m l))
    (hy : ∀ (e' : ℕ) (a : ℕ → ℕ), (Ar 𝒩 fun p : ℕ × ℕ ↦ a p.1 = p.2) →
      (∀ m, IsTest k e' m (a m)) → ∃ K, ∀ m ≥ K, ¬ Hits y (a m)) {ε : ℝ} (hε : 0 < ε) :
    ∃ K, ∀ i ≥ K, bits.real {x | x ∈ body (ρ i) ∧ ∃ m ≥ i, ∃ a, Right E V m x a ∧
      ∃ t : Str, t ∈ listSet a ∧ t = seg y t.length} ≤ ε * bits.real (body (ρ i)) := by
  have hx' (m) : ∀ᵐ x ∂bits, ∃ l, x ∈ body (E m l) := hx.mono fun x h ↦ h m
  obtain ⟨n, hn, hns⟩ := exists_fun h𝒩 (α := ℕ × ℕ) (β := ℕ)
    (R := fun p n ↦ Stable (ρ p.1) E V p.2 n) (ar_stable h𝒩 hρA hEA hVA)
    fun p ↦ exists_stable (hρ p.1) (hρ0 p.1) hE p.2 (hx' p.2)
  have hpos (i m : ℕ) : 0 < count (· ∈ ρ i) (n (i, m)) := by
    have h := (hρ0 i).trans_le (body_le (ρ i) (n (i, m)))
    by_contra! h0
    simp [Nat.le_zero.mp h0] at h
  obtain ⟨e', a, K₀, ha, haT, haB⟩ := exists_often h𝒩 hρA hEA hVA hk hn hV hpos
  obtain ⟨K, hK⟩ := hy e' a ha haT
  obtain ⟨K', hK'⟩ : ∃ K', ∀ i ≥ K', (16 : ℝ) * (3 / 4) ^ i ≤ ε := by
    have h := (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (3 / 4 : ℝ)) (by norm_num)
      (by norm_num)).const_mul 16
    rw [mul_zero] at h
    exact eventually_atTop.mp (h.eventually_le_const hε)
  refine ⟨max (max K₀ K) K', fun i hi ↦ ?_⟩
  have hβ := (hρ0 i).le
  let A (m : ℕ) : Set (ℕ → Bool) := {x | x ∈ body (ρ i) ∧ ∃ a, Right E V m x a ∧
    ∃ t : Str, t ∈ listSet a ∧ t = seg y t.length}
  have hA (j : ℕ) : bits.real (A (i + j)) ≤ 4 * (3 / 4) ^ (i + j) * bits.real (body (ρ i)) := by
    refine error_le (J := k (i + j)) (hρ i) hE (hx' _) (hns (i, i + j)) (fun l _ t ht ↦ ?_)
      fun h ↦ ?_
    · obtain ⟨T, hT, -, hl, -⟩ := hV (i + j) l
      obtain ⟨T', hT', ht⟩ := ht
      obtain rfl := encode_injective (hT'.trans hT.symm)
      exact (hl t ht).le
    · exact hK _ (by omega) ⟨_, haB _ (by omega) i (Nat.le_add_right _ _) _ h, by simp⟩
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

end TopologyByExample.Forcing.RandomPoint
