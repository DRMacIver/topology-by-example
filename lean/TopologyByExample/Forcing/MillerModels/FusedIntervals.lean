/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.SeqPlan
public import TopologyByExample.Forcing.RandomGuess.RealChoice
import TopologyByExample.Forcing.Arithmetic.Choice

/-!
# Fusions whose levels lie in alternate intervals

Suppose that a state of a fusion has a level, and that the levels of the next states can be chosen
arbitrarily large. For each function `φ` there is a partition of the natural numbers into intervals
such that for each of the two classes of alternate intervals there is a fusion whose levels lie in
the intervals of this class. If `m` lies in an interval of the other class, then on each branch the
last state `n` whose level is at most `m` satisfies `φ n ≤ m`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.RandomGuess

open PartitionTight CreatureQSet Encodable
open scoped ENNReal

/-! ### Iteration of an arithmetical function -/

/-- The iterates of an arithmetical function are arithmetical. -/
theorem ar_iterate {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {g : ℕ → ℕ}
    (hg : Ar 𝒩 fun p : ℕ × ℕ ↦ g p.1 = p.2) (a : ℕ) :
    Ar 𝒩 fun p : ℕ × ℕ ↦ g^[p.1] a = p.2 := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒩 Q ∧ ∀ i j, g i = j ↔ Q (i, j) :=
    ⟨_, hg, fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒩 fun p : ℕ × ℕ ↦ ∃ L : List ℕ, L[0]? = some a ∧ L[p.1]? = some p.2 ∧
      ∀ m : ℕ, m < p.1 → ∃ i j : ℕ, L[m]? = some i ∧ L[m + 1]? = some j ∧ Q (i, j) := by
    arith h𝒩 [hQ]
  refine this.of_iff fun ⟨k, n⟩ ↦ ?_
  simp only [← h]
  constructor
  · rintro ⟨L, h0, hk, hL⟩
    have key : ∀ m ≤ k, L[m]? = some (g^[m] a) := by
      intro m hm
      induction m with
      | zero => exact h0
      | succ m ih =>
        obtain ⟨i, j, h1, h2, h3⟩ := hL m (by omega)
        rw [ih (by omega)] at h1
        rw [h2, ← h3, ← Option.some.inj h1, Function.iterate_succ_apply']
    exact Option.some.inj ((key k le_rfl).symm.trans hk)
  · rintro rfl
    have key (m : ℕ) (hm : m < k + 1) :
        ((List.range (k + 1)).map fun i ↦ g^[i] a)[m]? = some (g^[m] a) := by
      rw [List.getElem?_map, List.getElem?_range hm]; rfl
    exact ⟨_, key 0 (by omega), key k (by omega), fun m hm ↦ ⟨_, _, key m (by omega),
      key (m + 1) (by omega), (Function.iterate_succ_apply' ..).symm⟩⟩

variable {𝒱 𝒲 : Set (Set ℕ)} {nd : ℕ → Seq} {cn : ℕ → Set Seq} {O St : ℕ → ℕ → Prop} {S : Set Str}
  {z z' : ℕ → ℕ → Bool} {f e e' : ℕ → Prop} {lev φ : ℕ → ℕ}

/-- A function which bounds the levels and the values of `φ` for some plan for each of the first
states. -/
private theorem exists_bound (h𝒲 : ArithClosed 𝒲) (hn : Ar 𝒲 fun p : ℕ × Seq ↦ nd p.1 = p.2)
    (hO : Ar 𝒲 fun p : ℕ × ℕ ↦ O p.1 p.2) (hSt : Ar 𝒲 fun p : ℕ × ℕ ↦ St p.1 p.2)
    (hl : Ar 𝒲 fun p : ℕ × ℕ ↦ lev p.1 = p.2) (hφ : Ar 𝒲 fun p : ℕ × ℕ ↦ φ p.1 = p.2)
    (hS : Ar 𝒲 fun s ↦ s ∈ S) (hz : Ar 𝒲 fun p : ℕ × ℕ ↦ z p.1 p.2 = true) (hf : Ar 𝒲 f)
    (hz' : Ar 𝒲 fun p : ℕ × ℕ ↦ z' p.1 p.2 = true) (he : Ar 𝒲 e)
    (hex : ∀ k n, O k n → ∀ q, ∃ B, Plans nd O St S z f z' e k n B ∧
      ∃ l ≥ q, ∀ v j, (v, j) ∈ B.2 → lev j = l) :
    ∃ g : ℕ → ℕ, (Ar 𝒲 fun p : ℕ × ℕ ↦ g p.1 = p.2) ∧ ∀ q, q < g q ∧ ∀ k n : ℕ, k ≤ q → n ≤ q →
      O k n → ∃ B : Plan, Plans nd O St S z f z' e k n B ∧ ∃ l : ℕ, q ≤ l ∧ l < g q ∧
        ∀ (v : Str) (j : ℕ), (v, j) ∈ B.2 → lev j = l ∧ φ j ≤ g q := by
  classical
  have hPlA := ar_plans h𝒲 hn hO hSt hS hz hf hz' he
  let T (k n q r : ℕ) : Prop := ∃ B : Plan, Plans nd O St S z f z' e k n B ∧ ∃ l : ℕ, q ≤ l ∧
    l < r ∧ ∀ (v : Str) (j : ℕ), (v, j) ∈ B.2 → lev j = l ∧ φ j ≤ r
  have hTm {k n q r r' : ℕ} (hr : r ≤ r') : T k n q r → T k n q r' := by
    rintro ⟨B, h1, l, h2, h3, h4⟩
    exact ⟨B, h1, l, h2, h3.trans_le hr, fun v j hv ↦ ⟨(h4 v j hv).1, (h4 v j hv).2.trans hr⟩⟩
  have hTe {k n : ℕ} (hn : O k n) (q : ℕ) : ∃ r, T k n q r := by
    obtain ⟨B, h1, l, h2, h3⟩ := hex k n hn q
    obtain ⟨r, hr⟩ : ∃ r, ∀ p ∈ B.2, φ p.2 ≤ r := by
      refine ⟨(B.2.map fun p ↦ φ p.2).sum, fun p hp ↦ ?_⟩
      exact List.le_sum_of_mem (List.mem_map_of_mem (f := fun p : Str × ℕ ↦ φ p.2) hp)
    exact ⟨l + 1 + r, B, h1, l, h2, by omega, fun v j hv ↦ ⟨h3 v j hv,
      (hr _ hv).trans (by omega)⟩⟩
  have hTf (q : ℕ) : ∃ r, ∀ p ∈ (Finset.range (q + 1) ×ˢ Finset.range (q + 1)), O p.1 p.2 →
      T p.1 p.2 q r := by
    have key (p : ℕ × ℕ) : ∃ r, O p.1 p.2 → T p.1 p.2 q r := by
      by_cases hp : O p.1 p.2
      · exact (hTe hp q).imp fun _ h _ ↦ h
      · exact ⟨0, fun h ↦ (hp h).elim⟩
    choose r hr using key
    exact ⟨_, fun p hp h ↦ hTm (Finset.le_sup (f := r) hp) (hr p h)⟩
  obtain ⟨C, hC, hCp⟩ : ∃ C : (ℕ × ℕ) × Plan → Prop, Ar 𝒲 C ∧ ∀ k n B,
    Plans nd O St S z f z' e k n B ↔ C ((k, n), B) := ⟨_, hPlA, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨φ', hφ', hφe⟩ : ∃ C : ℕ × ℕ → Prop, Ar 𝒲 C ∧ ∀ i j, φ i = j ↔ C (i, j) :=
    ⟨_, hφ, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨L, hL, hLe⟩ : ∃ C : ℕ × ℕ → Prop, Ar 𝒲 C ∧ ∀ i j, lev i = j ↔ C (i, j) :=
    ⟨_, hl, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨O', hO', hOe⟩ : ∃ C : ℕ × ℕ → Prop, Ar 𝒲 C ∧ ∀ i j, O i j ↔ C (i, j) :=
    ⟨_, hO, fun _ _ ↦ Iff.rfl⟩
  refine exists_fun h𝒲 (R := fun q r : ℕ ↦ q < r ∧ ∀ k n : ℕ, k ≤ q → n ≤ q → O k n →
    T k n q r) ?_ fun q ↦ ?_
  · have : Ar 𝒲 fun p : ℕ × ℕ ↦ p.1 < p.2 ∧ ∀ k n : ℕ, k ≤ p.1 → n ≤ p.1 →
        O' (k, n) → ∃ B : Plan, C ((k, n), B) ∧ ∃ l : ℕ, p.1 ≤ l ∧ l < p.2 ∧
          ∀ (v : Str) (j : ℕ), (v, j) ∈ B.2 → L (j, l) ∧ ∃ i : ℕ, φ' (j, i) ∧ i ≤ p.2 := by
      arith h𝒲 [hO', hC, hφ', hL]
    refine this.of_iff fun p ↦ ?_
    simp only [← hOe, ← hCp, ← hφe, ← hLe, exists_eq_left']
    rfl
  · obtain ⟨r, hr⟩ := hTf q
    refine ⟨max r (q + 1), by omega, fun k n hk hn h1 ↦ hTm (le_max_left ..) (hr (k, n) ?_ h1)⟩
    simp only [Finset.mem_product, Finset.mem_range]
    omega

/-- **Fusions with levels in alternate intervals.** -/
theorem exists_fused_intervals (h𝒲 : ArithClosed 𝒲) (hn : Ar 𝒲 fun p : ℕ × Seq ↦ nd p.1 = p.2)
    (hO : Ar 𝒲 fun p : ℕ × ℕ ↦ O p.1 p.2) (hSt : Ar 𝒲 fun p : ℕ × ℕ ↦ St p.1 p.2)
    (hl : Ar 𝒲 fun p : ℕ × ℕ ↦ lev p.1 = p.2) (hφ : Ar 𝒲 fun p : ℕ × ℕ ↦ φ p.1 = p.2)
    (hS : Ar 𝒲 fun s ↦ s ∈ S) (hz : Ar 𝒲 fun p : ℕ × ℕ ↦ z p.1 p.2 = true) (hf : Ar 𝒲 f)
    (hz' : Ar 𝒲 fun p : ℕ × ℕ ↦ z' p.1 p.2 = true) (he : Ar 𝒲 e)
    (hc : ∀ {k i}, O k i → ∀ s v, s ++ [v] ∈ cn i → s ∈ cn i ∧ v.length = len s.length)
    (hnc : ∀ {k i}, O k i → nd i ∈ cn i) (hle : ∀ {i j}, St i j → cn j ⊆ cn i)
    (hex : ∀ k n, O k n → ∀ q, ∃ B, Plans nd O St S z f z' e k n B ∧
      ∃ l ≥ q, ∀ v j, (v, j) ∈ B.2 → lev j = l) {o : ℕ} (ho : O 0 o) :
    ∃ d : ℕ → ℕ, (Ar 𝒲 fun p : ℕ × ℕ ↦ d p.1 = p.2) ∧ StrictMono d ∧ ∀ ε < 2,
      ∃ q : Set Seq, Ar 𝒲 (fun t ↦ t ∈ q) ∧ q ⊆ cn o ∧
      (∀ m j, d j ≤ m → m < d (j + 1) → j % 2 ≠ ε → ∃ n₀, ∀ t ∈ q, n₀ ≤ t.length →
        ∃ k n n', O k n ∧ O (k + 1) n' ∧ nd n' <+: t ∧ St n n' ∧ m < lev n' ∧ φ n ≤ m ∧
          ∀ s ∈ q, nd n' <+: s → s ∈ cn n') ∧
      ∀ {ι : Type*} (x : ι → ℕ → Bool) (Y : Set ι), Small 𝒱 S →
        (∀ k n, O k n → ∀ j < k, e' j → ∃ m, cn n ⊆ avoid (cn n) (z' j) m) →
        (∀ l, Passes (x l) S ∨ (∃ j, f j ∧ z j = x l) ∨
          ∃ j, z' j = x l ∧ (l ∈ Y → e j) ∧ (l ∉ Y → e' j)) → IsCond 𝒱 x Y q := by
  obtain ⟨g, hg, hgT⟩ := exists_bound h𝒲 hn hO hSt hl hφ hS hz hf hz' he hex
  let d (j : ℕ) : ℕ := g^[j] (φ o + lev o)
  have hdA : Ar 𝒲 fun p : ℕ × ℕ ↦ d p.1 = p.2 := ar_iterate h𝒲 hg _
  have hds (j : ℕ) : d (j + 1) = g (d j) := Function.iterate_succ_apply' g j _
  have hdm : StrictMono d := strictMono_nat_of_lt_succ fun j ↦ hds j ▸ (hgT _).1
  have hd0 : d 0 = φ o + lev o := rfl
  clear_value d
  refine ⟨d, hdA, hdm, fun ε hε ↦ ?_⟩
  let Pr (n j : ℕ) : Prop := St n j ∧ lev n < lev j ∧ ∃ J : ℕ, J % 2 = ε ∧ d J ≤ lev j ∧
    φ j ≤ d (J + 1)
  have hPrA : Ar 𝒲 fun p : ℕ × ℕ ↦ Pr p.1 p.2 := by
    obtain ⟨St', hSt', hSe⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒲 Q ∧ ∀ i s, St i s ↔ Q (i, s) :=
      ⟨_, hSt, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨d', hd', hde⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒲 Q ∧ ∀ i s, d i = s ↔ Q (i, s) :=
      ⟨_, hdA, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨φ', hφ', hφe⟩ : ∃ C : ℕ × ℕ → Prop, Ar 𝒲 C ∧ ∀ i j, φ i = j ↔ C (i, j) :=
      ⟨_, hφ, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨L, hL, hLe⟩ : ∃ C : ℕ × ℕ → Prop, Ar 𝒲 C ∧ ∀ i j, lev i = j ↔ C (i, j) :=
      ⟨_, hl, fun _ _ ↦ Iff.rfl⟩
    have hmod : Primrec fun j : ℕ ↦ j % 2 := Primrec.nat_mod.comp .id (.const 2)
    have : Ar 𝒲 fun p : ℕ × ℕ ↦ St' p ∧ (∃ i : ℕ, L (p.1, i) ∧ ∃ i' : ℕ, L (p.2, i') ∧ i < i') ∧
        ∃ J : ℕ, J % 2 = ε ∧ (∃ i : ℕ, d' (J, i) ∧ ∃ i' : ℕ, L (p.2, i') ∧ i ≤ i') ∧
        ∃ i : ℕ, φ' (p.2, i) ∧ ∃ i' : ℕ, d' (J + 1, i') ∧ i ≤ i' := by
      arith h𝒲 [hSt', hd', hφ', hmod, hL]
    refine this.of_iff fun p ↦ ?_
    simp only [← hSe, ← hde, ← hφe, ← hLe, exists_eq_left']
    rfl
  obtain ⟨q, R, hq, hR, hqc⟩ := exists_fused (𝒱 := 𝒱) (nd := nd) (cn := cn) (V := O) (Pr := Pr)
    (e' := e') h𝒲 hn hO hPrA hS hz hf hz' he hc hnc (fun hij ↦ hle hij.1) (fun k n hkn ↦ by
      obtain ⟨J, hJ, hJk, hJn, hJl⟩ : ∃ J, J % 2 = ε ∧ k ≤ J ∧ n ≤ J ∧ lev n < J :=
        ⟨2 * (k + n + lev n + 1) + ε, by omega, by omega, by omega, by omega⟩
      have hdJ := hdm.le_apply (x := J)
      obtain ⟨B, h1, l, h2, h3, h4⟩ := (hgT (d J)).2 k n (hJk.trans hdJ) (hJn.trans hdJ) hkn
      rw [← hds] at h3 h4
      refine ⟨B, h1.above, fun v j hv ↦ ?_, h1.two, h1.func, h1.term, h1.miss, h1.keep⟩
      obtain ⟨h5, h6, h7⟩ := h1.next v j hv
      obtain ⟨h8, h9⟩ := h4 v j hv
      exact ⟨h5, h6, h7, by omega, J, hJ, h8 ▸ h2, h9⟩) ho
  refine ⟨q, hq, hR.below, fun m j hj hj' hjε ↦ ?_, hqc⟩
  have hlev {k n : ℕ} (hk : R k n) : k ≤ lev n := by
    induction k generalizing n with
    | zero => exact Nat.zero_le _
    | succ k ih =>
      obtain ⟨i, hi, -, h1⟩ := hR.parent hk
      have := ih hi
      have := h1.2.1
      omega
  have hφm {k n : ℕ} (hk : R k n) (hnm : lev n ≤ m) : φ n ≤ m := by
    rcases k with _ | k
    · have h1 := hdm.monotone (Nat.zero_le j)
      rw [(hR.root n).mp hk]
      omega
    · obtain ⟨i, -, -, -, -, J, hJ, h1, h2⟩ := hR.parent hk
      have h3 : J < j + 1 := hdm.lt_iff_lt.mp (by omega)
      have h4 : J ≠ j := fun h ↦ hjε (h ▸ hJ)
      have h5 := hdm.monotone (show J + 1 ≤ j by omega)
      omega
  have key : ∀ k n, R k n → m < lev n → ∃ k' i n', R k' i ∧ R (k' + 1) n' ∧ nd n' <+: nd n ∧
      Pr i n' ∧ lev i ≤ m ∧ m < lev n' := by
    intro k
    induction k with
    | zero =>
      intro n hk hnm
      have h1 := hdm.monotone (Nat.zero_le j)
      rw [(hR.root n).mp hk] at hnm
      omega
    | succ k ih =>
      intro n hk hnm
      obtain ⟨i, hi, h1, h2⟩ := hR.parent hk
      rcases Nat.lt_or_ge m (lev i) with h3 | h3
      · obtain ⟨k', i', n', h4, h5, h6, h7⟩ := ih i hi h3
        exact ⟨k', i', n', h4, h5, h6.trans h1, h7⟩
      · exact ⟨k, i, n, hi, hk, List.prefix_rfl, h2, h3, hnm⟩
  obtain ⟨n₀, hn₀⟩ := hR.exists_at (m + 1)
  refine ⟨n₀, fun t ht hl ↦ ?_⟩
  obtain ⟨n, hn, hnt⟩ := hn₀ t ht hl
  obtain ⟨k, i, n', h1, h2, h3, h4, h5, h6⟩ := key _ n hn (hlev hn)
  exact ⟨k, i, n', hR.valid h1, hR.valid h2, h3.trans hnt, h4.1, h6, hφm h1 h5,
    fun s hs h7 ↦ hR.mem_cn h2 hs h7⟩

end TopologyByExample.Forcing.RandomGuess
