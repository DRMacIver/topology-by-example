/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.SetsOfNumbers
public import TopologyByExample.Forcing.MeasuredModel.Transfer
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.TestSystems.Merge

/-!
# Tests of strings of arbitrary lengths

We describe the tests for a point `x` and a sequence `l` of lengths by a system in which only the
set of bad tests depends on `x` and `l`. A test is a pair of a number `m` and a finite list of
strings of any lengths, and it is bad if the list contains the initial segment of `x` of length
`l m`. The tests can be merged, and there are translations between this system and the system with
strings of the length `l m` only.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel PPointLimit PartitionForcing PartitionTight CreatureQSet RandomGuess PointKept
open MeasuredQSet Encodable Filter

/-- The code of a test at the place `m` whose number of strings is narrow with the exponent `e`. -/
@[expose] def IsCoded (e m a : ℕ) : Prop :=
  ∃ t : List Str, encode (m, t) = a ∧ NarrowAt e m t.length

/-- The test `a` contains the initial segment of `x`. -/
@[expose] def HitsAt (l : ℕ → ℕ) (x : ℕ → Bool) (a : ℕ) : Prop :=
  ∃ q : ℕ × List Str, encode q = a ∧ seg x (l q.1) ∈ q.2

/-- The system of tests for `x` and `l` in which only the set of bad tests depends on them. -/
@[expose] def codedSystem (l : ℕ → ℕ) (x : ℕ → Bool) : TestSystem.{u} where
  A := natSet {a | ∃ q : ℕ × List Str, encode q = a}
  W := ∅
  bad := natSet {a | HitsAt l x a}
  B := ∅
  U := ∅
  hit := ∅
  X := ∅
  K := ∅

/-- The rates, one for each exponent. -/
@[expose] def codedRates : ZFSet.{u} := family IsCoded

/-- The inclusions between tests at the same place. -/
@[expose] def codedInclusions : ZFSet.{u} := pairs fun a b ↦ ∃ (m : ℕ) (t t' : List Str),
  encode (m, t) = a ∧ encode (m, t') = b ∧ t ⊆ t'

/-- The indices of the tests which are merged: the test at the place `m` bounds the tests in the
rows `i ≤ m` at the place `m`. -/
@[expose] def codedIndices : ZFSet.{u} := ZFSet.sep (fun z ↦ ∃ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega,
    (i ∈ m ∨ i = m) ∧ z = ZFSet.pair m (ZFSet.pair i m)) (ZFSet.prod ZFSet.omega natPairs)

variable {l : ℕ → ℕ} {x : ℕ → Bool} {e m a b : ℕ} {V : Set ZFSet.{u}} [TransitiveModel V]

/-! ### The parameters belong to every model -/

private theorem ar_isCoded : Ar (reals V) fun p : ℕ × ℕ × ℕ ↦ IsCoded p.1 p.2.1 p.2.2 := by
  have hA := arithClosed_reals (V := V)
  have hpow : Primrec₂ fun a b : ℕ ↦ a ^ b := Primrec₂.unpaired'.mp Nat.Primrec.pow
  have hk : Primrec Num.k := Num.primrec_k'
  have : Ar (reals V) fun p : ℕ × ℕ × ℕ ↦ ∃ t : List Str, encode (p.2.1, t) = p.2.2 ∧
      ∃ L : ℕ, t.length ≤ 2 ^ L ∧ L ^ (p.1 + 1) ≤ Num.k p.2.1 ^ p.1 := by arith hA [hpow, hk]
  exact this

/-- The set of tests belongs to every model. -/
theorem codedTests_mem : (codedSystem.{u} l x).A ∈ V := by
  have hA := arithClosed_reals (V := V)
  exact natSet_mem (by simp only [Set.mem_ofPred_eq]; arith hA)

/-- The set of rates belongs to every model. -/
theorem codedRates_mem : codedRates.{u} ∈ V := family_mem ar_isCoded

/-- The set of inclusions belongs to every model. -/
theorem codedInclusions_mem : codedInclusions.{u} ∈ V := by
  have hA := arithClosed_reals (V := V)
  exact pairs_mem (by arith hA)

/-- The set of indices belongs to every model. -/
theorem codedIndices_mem : codedIndices.{u} ∈ V := by
  have hω := omega_mem (M := V)
  exact sep_mem_of_definable (by zfdef) (prod_mem hω (prod_mem hω hω))

omit [TransitiveModel V] in
/-- Members of the set of indices. -/
theorem mem_codedIndices {i n : ℕ} :
    ZFSet.pair (zfNat m) (ZFSet.pair (zfNat i) (zfNat n)) ∈ codedIndices.{u} ↔ n = m ∧ i ≤ m := by
  constructor
  · intro h
    obtain ⟨-, m', hm, i', hi, h1, h2⟩ := ZFSet.mem_sep.mp h
    obtain ⟨m', rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi
    simp only [ZFSet.pair_inj, zfNat_injective.eq_iff] at h2
    rw [zfNat_mem_iff, zfNat_injective.eq_iff] at h1
    omega
  · rintro ⟨rfl, h⟩
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩⟩, _, zfNat_mem_omega _, _, zfNat_mem_omega i, ?_, rfl⟩
    rw [zfNat_mem_iff, zfNat_injective.eq_iff]
    omega

/-- The system is plain. -/
theorem plain_codedSystem : Plain (codedSystem.{u} l x) := ⟨rfl, rfl⟩

/-- The system for strings of fixed lengths is plain. -/
theorem plain_pointSystem : Plain (pointSystem.{u} x) := ⟨rfl, rfl⟩

/-- The system belongs to a model which contains the point and the lengths. -/
theorem isIn_codedSystem (hl : Ar (reals V) fun p : ℕ × ℕ ↦ l p.1 = p.2)
    (hx : {i | x i = true} ∈ reals V) : (codedSystem.{u} l x).IsIn V := by
  have hA := arithClosed_reals (V := V)
  have h0 := empty_mem V
  refine ⟨codedTests_mem, h0, natSet_mem ?_, h0, h0, h0, h0, h0⟩
  have hx' := ar_mem hx
  obtain ⟨F, hF, hFl⟩ : ∃ F : ℕ × ℕ → Prop, Ar (reals V) F ∧ ∀ m v, l m = v ↔ F (m, v) :=
    ⟨_, hl, fun _ _ ↦ Iff.rfl⟩
  have : Ar (reals V) fun a : ℕ ↦ ∃ (m : ℕ) (t : List Str), encode (m, t) = a ∧ ∃ s : Str,
      s ∈ t ∧ F (m, s.length) ∧
      ∀ i : ℕ, i < s.length → (s[i]? = some true → i ∈ {i | x i = true}) ∧
        (i ∈ {i | x i = true} → s[i]? = some true) := by arith hA [hx', hF]
  refine this.of_iff fun a ↦ ?_
  have key (s : Str) : (∀ i : ℕ, i < s.length → (s[i]? = some true → i ∈ {i | x i = true}) ∧
      (i ∈ {i | x i = true} → s[i]? = some true)) ↔ s = seg x s.length := by
    have h := pre_iff (Y := {i | x i = true}) (c := s)
    rw [pt_ones] at h
    refine Iff.trans ?_ h
    exact forall₂_congr fun i _ ↦ iff_def.symm
  simp only [key, ← hFl]
  constructor
  · rintro ⟨m, t, h1, s, hs, h2, h3⟩
    exact ⟨(m, t), h1, by rw [h2, ← h3]; exact hs⟩
  · rintro ⟨⟨m, t⟩, h1, hs⟩
    exact ⟨m, t, h1, _, hs, by simp, by simp⟩

/-! ### Merging -/

omit [TransitiveModel V] in
/-- Bad tests. -/
theorem mem_bad_coded : zfNat.{u} a ∈ (codedSystem.{u} l x).bad ↔ HitsAt l x a := zfNat_mem_natSet

/-- **Larger tests are more often bad.** -/
theorem HitsAt.mono {t t' : List Str} (h : HitsAt l x (encode (m, t))) (ht : t ⊆ t') :
    HitsAt l x (encode (m, t')) := by
  obtain ⟨q, hq, h⟩ := h
  obtain rfl := encode_injective hq
  exact ⟨_, rfl, ht h⟩

/-- The empty test has every rate. -/
theorem exists_coded_test {ρ : ZFSet.{u}} (hρ : ρ ∈ codedRates) (m : ℕ) :
    ∃ b ∈ (codedSystem.{u} l x).A, ZFSet.pair (zfNat m) b ∈ ρ := by
  obtain ⟨e, rfl⟩ := mem_family.mp hρ
  exact ⟨zfNat (encode (m, ([] : List Str))), zfNat_mem_natSet.mpr ⟨_, rfl⟩,
    pair_mem.mpr ⟨[], rfl, 0, by simp, by simp⟩⟩

/-- **Merging.** The first `m + 1` tests of one rate at the place `m` are contained in one test of
another rate, for almost all `m`. -/
theorem coded_merge {ρ : ZFSet.{u}} (hρ : ρ ∈ codedRates) : ∃ ρ' ∈ codedRates.{u}, ∃ k : ℕ,
    ∀ m ≥ k, ∀ g : ℕ → ZFSet.{u}, (∀ i ≤ m, ZFSet.pair (zfNat m) (g i) ∈ ρ) →
      ∃ b ∈ (codedSystem.{u} l x).A, ZFSet.pair (zfNat m) b ∈ ρ' ∧
        ∀ i ≤ m, ZFSet.pair (g i) b ∈ codedInclusions := by
  classical
  obtain ⟨e, rfl⟩ := mem_family.mp hρ
  have h1 : Narrow fun m ↦ (m + 1) * maxWidth e m := by
    refine Narrow.mul ((narrow_two_pow 1).mono (.of_forall fun m ↦ ?_)) (narrow_maxWidth e)
    rw [pow_one]
    exact (Nat.lt_succ_self (m + 1)).le.trans Nat.lt_two_pow_self.le
  obtain ⟨e', he'⟩ := h1
  obtain ⟨k, hk⟩ := eventually_atTop.mp he'
  refine ⟨_, mem_family.mpr ⟨e', rfl⟩, k, fun m hm g hg ↦ ?_⟩
  have hg' (i : ℕ) : ∃ t : List Str, i ≤ m → g i = zfNat (encode (m, t)) ∧
      NarrowAt e m t.length := by
    by_cases hi : i ≤ m
    · obtain ⟨m', a, h2, t, rfl, ht⟩ := mem_pairs.mp (hg i hi)
      obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h2
      obtain rfl := zfNat_injective h2
      exact ⟨t, fun _ ↦ ⟨h3, ht⟩⟩
    · exact ⟨[], fun h ↦ (hi h).elim⟩
  choose t ht using hg'
  let S : Finset Str := (Finset.range (m + 1)).biUnion fun i ↦ (t i).toFinset
  have hS : S.card ≤ (m + 1) * maxWidth e m := by
    refine (Finset.card_biUnion_le_card_mul _ _ (maxWidth e m) fun i hi ↦ ?_).trans
      (by rw [Finset.card_range])
    exact (List.toFinset_card_le _).trans
      (le_maxWidth (ht i (Nat.lt_succ_iff.mp (Finset.mem_range.mp hi))).2)
  refine ⟨zfNat (encode (m, S.toList)), zfNat_mem_natSet.mpr ⟨_, rfl⟩,
    pair_mem.mpr ⟨_, rfl, (hk m hm).le ((Finset.length_toList _).trans_le hS)⟩, fun i hi ↦ ?_⟩
  rw [(ht i hi).1]
  exact pair_mem.mpr ⟨m, t i, _, rfl, rfl, fun s hs ↦ Finset.mem_toList.mpr
    (Finset.mem_biUnion.mpr ⟨i, Finset.mem_range.mpr (by omega), List.mem_toFinset.mpr hs⟩)⟩

/-- **Narrow lists can be merged.** -/
theorem mergesR_pointSystem {l : ℕ → ℕ} {x : ℕ → Bool} :
    Relative.MergesR (pointSystem.{u} x) (rates l) inclusions codedIndices where
  finite m := ⟨m + 1, fun i n h ↦ by have := mem_codedIndices.mp h; omega⟩
  cover j := ⟨j, fun n hn i hi ↦ ⟨n, hn, mem_codedIndices.mpr ⟨rfl, hi⟩⟩⟩
  merge ρ hρ := by
    obtain ⟨ρ', hρ', h, k, hk⟩ := merge_rate (x := x) hρ
    refine ⟨ρ', hρ', k, fun m _ ↦ h m, fun m hm g hg ↦ ?_⟩
    obtain ⟨b, hb, h1, h2⟩ := hk m hm ((fun i ↦ g i m) '' Finset.range (m + 1)) (by
      rintro _ ⟨i, hi, rfl⟩
      exact hg i m (mem_codedIndices.mpr ⟨rfl, Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)⟩)) (by
      refine (Set.encard_image_le _ _).trans ?_
      rw [Set.encard_coe_eq_coe_finsetCard, Finset.card_range]
      exact_mod_cast Nat.le_self_pow two_ne_zero _)
    refine ⟨b, hb, h1, fun i n h ↦ ?_⟩
    obtain ⟨rfl, hi⟩ := mem_codedIndices.mp h
    exact h2 _ ⟨i, Finset.mem_coe.mpr (Finset.mem_range.mpr (by omega)), rfl⟩

/-- **Merging for the iteration.** -/
theorem mergesR_coded :
    Relative.MergesR (codedSystem.{u} l x) codedRates codedInclusions codedIndices where
  finite m := ⟨m + 1, fun i n h ↦ by have := mem_codedIndices.mp h; omega⟩
  cover j := ⟨j, fun n hn i hi ↦ ⟨n, hn, mem_codedIndices.mpr ⟨rfl, hi⟩⟩⟩
  merge ρ hρ := by
    obtain ⟨ρ', hρ', k, hk⟩ := coded_merge (l := l) (x := x) hρ
    refine ⟨ρ', hρ', k, fun m _ ↦ exists_coded_test hρ' m, fun m hm g hg ↦ ?_⟩
    obtain ⟨b, hb, h1, h2⟩ := hk m hm (fun i ↦ g i m) fun i hi ↦
      (hg i m (mem_codedIndices.mpr ⟨rfl, hi⟩)).2
    refine ⟨b, hb, h1, fun i n h ↦ ?_⟩
    obtain ⟨rfl, hi⟩ := mem_codedIndices.mp h
    exact h2 i hi

/-! ### Translations -/

/-- The list `b` consists of the strings of length `l m` in the test `a`. -/
def Sel (l : ℕ → ℕ) (m a b : ℕ) : Prop :=
  ∃ t' : List Str, encode t' = b ∧ t'.Nodup ∧ ∀ s : Str, s ∈ t' ↔
    s.length = l m ∧ ∃ (m' : ℕ) (t : List Str), encode (m', t) = a ∧ s ∈ t

private theorem pair_nat {m m' : ℕ} {a a' : ZFSet.{u}}
    (h : ZFSet.pair (zfNat m) a = ZFSet.pair (zfNat m') a') : m = m' ∧ a = a' :=
  (ZFSet.pair_inj.mp h).imp_left fun h ↦ zfNat_injective h

private theorem triple_nat {m m' : ℕ} {a a' b b' : ZFSet.{u}}
    (h : ZFSet.pair (ZFSet.pair (zfNat m) a) b = ZFSet.pair (ZFSet.pair (zfNat m') a') b') :
    m = m' ∧ a = a' ∧ b = b' :=
  have ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
  ⟨(pair_nat h1).1, (pair_nat h1).2, h2⟩

private theorem exists_test {T : Set ℕ} {a : ZFSet.{u}} (h : a ∈ natSet T) :
    ∃ n ∈ T, a = zfNat n := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ h)
  exact ⟨n, zfNat_mem_natSet.mp h, rfl⟩

private theorem exists_sel (q : ℕ × List Str) : ∃ b, Sel l m (encode q) b := by
  classical
  refine ⟨_, (q.2.filter fun s ↦ s.length = l m).dedup, rfl, List.nodup_dedup _, fun s ↦ ?_⟩
  simp only [List.mem_dedup, List.mem_filter, decide_eq_true_eq]
  constructor
  · exact fun h ↦ ⟨h.2, q.1, q.2, rfl, h.1⟩
  · rintro ⟨h1, m', t, h2, h3⟩
    obtain rfl := encode_injective h2
    exact ⟨h3, h1⟩

/-- The translation which selects the strings of the correct length. -/
@[expose] def selection (l : ℕ → ℕ) : ZFSet.{u} := triples fun m a b ↦
  Sel l m a b ∧ ∀ c < b, ¬ Sel l m a c

/-- The translation which adds the place. -/
@[expose] def placement : ZFSet.{u} := triples fun m a b ↦
  ∃ t : List Str, encode t = a ∧ encode (m, t) = b

/-- The first translation is arithmetical in the lengths. -/
theorem ar_selection {𝒩 : Set (Set ℕ)} (hA : ArithClosed 𝒩)
    (hl : Ar 𝒩 fun p : ℕ × ℕ ↦ l p.1 = p.2) : Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦
      Sel l p.1 p.2.1 p.2.2 ∧ ∀ c < p.2.2, ¬ Sel l p.1 p.2.1 c := by
  obtain ⟨F, hF, hFl⟩ : ∃ F : ℕ × ℕ → Prop, Ar 𝒩 F ∧ ∀ m v, l m = v ↔ F (m, v) :=
    ⟨_, hl, fun _ _ ↦ Iff.rfl⟩
  have h1 : Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ Sel l p.1 p.2.1 p.2.2 := by
    have : Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ ∃ t' : List Str, encode t' = p.2.2 ∧
        (∀ i j : ℕ, i < j → j < t'.length → t'[i]? ≠ t'[j]?) ∧
        ∀ s : Str, (s ∈ t' → F (p.1, s.length) ∧ ∃ (m' : ℕ) (t : List Str),
            encode (m', t) = p.2.1 ∧ s ∈ t) ∧
          ((F (p.1, s.length) ∧ ∃ (m' : ℕ) (t : List Str), encode (m', t) = p.2.1 ∧ s ∈ t) →
            s ∈ t') := by arith hA [hF]
    refine this.of_iff fun p ↦ exists_congr fun t' ↦ and_congr_right fun _ ↦ and_congr
      List.nodup_iff_getElem?_ne_getElem?.symm (forall_congr' fun s ↦ ?_)
    rw [← hFl, ← iff_def, eq_comm (a := l p.1)]
  obtain ⟨S, hS, hSl⟩ : ∃ S : ℕ × ℕ × ℕ → Prop, Ar 𝒩 S ∧
      ∀ m a b, Sel l m a b ↔ S (m, a, b) := ⟨_, h1, fun _ _ _ ↦ Iff.rfl⟩
  simp only [hSl]
  arith hA [hS]

/-- The second translation is arithmetical. -/
theorem ar_placement {𝒩 : Set (Set ℕ)} (hA : ArithClosed 𝒩) : Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦
    ∃ t : List Str, encode t = p.2.1 ∧ encode (p.1, t) = p.2.2 := by arith hA

/-- The selection translates into the system with fixed lengths. -/
theorem translates_selection : Translates (codedSystem.{u} l x) codedRates (pointSystem x)
    (rates l) (selection l) where
  total m a ha := by
    classical
    obtain ⟨_, ⟨q, rfl⟩, rfl⟩ := exists_test ha
    have h := exists_sel (l := l) (m := m) q
    obtain ⟨t, ht, -⟩ := id (Nat.find_spec h)
    exact ⟨zfNat (Nat.find h), zfNat_mem_natSet.mpr ⟨t, ht⟩, triple_mem.mpr ⟨Nat.find_spec h,
      fun c hc ↦ Nat.find_min h hc⟩⟩
  unique {x b c} hb hc := by
    obtain ⟨m, a, b, h1, h5, h6⟩ := mem_triples.mp hb
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨m', a', c, h3, h7, h8⟩ := mem_triples.mp hc
    obtain ⟨rfl, h2, rfl⟩ := triple_nat h3
    obtain rfl := zfNat_injective h2
    exact congrArg zfNat (le_antisymm (not_lt.mp fun h ↦ h6 _ h h7) (not_lt.mp fun h ↦ h8 _ h h5))
  rate ρ hρ := by
    classical
    obtain ⟨e, rfl⟩ := mem_family.mp hρ
    refine ⟨_, mem_rates.mpr ⟨e, rfl⟩, fun m a b ha hb ↦ ?_⟩
    obtain ⟨m', a, h1, t, rfl, ht⟩ := mem_pairs.mp ha
    obtain ⟨rfl, rfl⟩ := pair_nat h1
    obtain ⟨m', a', b, h3, ⟨t', rfl, hn, hs⟩, -⟩ := mem_triples.mp hb
    obtain ⟨rfl, h4, rfl⟩ := triple_nat h3
    obtain rfl := zfNat_injective h4
    refine mem_rate.mpr ⟨t', rfl, hn, fun s h ↦ ((hs s).mp h).1, ht.le ?_⟩
    rw [← List.toFinset_card_of_nodup hn]
    refine (Finset.card_le_card fun s h ↦ ?_).trans (List.toFinset_card_le t)
    obtain ⟨-, m', t'', h1, h2⟩ := (hs s).mp (List.mem_toFinset.mp h)
    obtain ⟨-, rfl⟩ := Prod.mk.inj (encode_injective h1)
    exact List.mem_toFinset.mpr h2
  bad ρ hρ m a b ha hb := by
    obtain ⟨e, rfl⟩ := mem_family.mp hρ
    obtain ⟨m', a, h1, t, rfl, -⟩ := mem_pairs.mp ha
    obtain ⟨rfl, rfl⟩ := pair_nat h1
    obtain ⟨m', a', b, h3, ⟨t', rfl, hn, hs⟩, -⟩ := mem_triples.mp hb
    obtain ⟨rfl, h4, rfl⟩ := triple_nat h3
    obtain rfl := zfNat_injective h4
    rw [mem_bad_coded, PointKept.mem_bad, hits_iff fun s h ↦ ((hs s).mp h).1, hs]
    constructor
    · rintro ⟨q, hq, h⟩
      obtain rfl := encode_injective hq
      exact ⟨by simp, _, _, rfl, h⟩
    · rintro ⟨-, m', t'', h1, h2⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj (encode_injective h1)
      exact ⟨_, rfl, h2⟩

/-- The placement translates from the system with fixed lengths. -/
theorem translates_placement : Translates (pointSystem.{u} x) (rates l) (codedSystem l x)
    codedRates placement where
  total m a ha := by
    obtain ⟨_, ⟨t, rfl⟩, rfl⟩ := exists_test ha
    exact ⟨_, zfNat_mem_natSet.mpr ⟨(m, t), rfl⟩, triple_mem.mpr ⟨t, rfl, rfl⟩⟩
  unique {x b c} hb hc := by
    obtain ⟨m, a, b, h1, t, rfl, rfl⟩ := mem_triples.mp hb
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨m', a', c, h3, t', rfl, rfl⟩ := mem_triples.mp hc
    obtain ⟨rfl, h2, rfl⟩ := triple_nat h3
    obtain rfl := encode_injective (zfNat_injective h2)
    rfl
  rate ρ hρ := by
    obtain ⟨e, rfl⟩ := mem_rates.mp hρ
    refine ⟨_, mem_family.mpr ⟨e, rfl⟩, fun m a b ha hb ↦ ?_⟩
    obtain ⟨m', a', b, h1, t, rfl, rfl⟩ := mem_triples.mp hb
    obtain ⟨rfl, rfl, rfl⟩ := triple_nat h1
    obtain ⟨t', h3, -, -, h2⟩ := mem_rate.mp ha
    obtain rfl := encode_injective h3
    exact pair_mem.mpr ⟨t', rfl, h2⟩
  bad ρ hρ m a b ha hb := by
    obtain ⟨e, rfl⟩ := mem_rates.mp hρ
    obtain ⟨m', a', b, h1, t, rfl, rfl⟩ := mem_triples.mp hb
    obtain ⟨rfl, rfl, rfl⟩ := triple_nat h1
    obtain ⟨t', h3, -, hl, -⟩ := mem_rate.mp ha
    obtain rfl := encode_injective h3
    rw [mem_bad_coded, PointKept.mem_bad, hits_iff hl]
    exact ⟨fun h ↦ ⟨_, rfl, h⟩, fun ⟨q, hq, h⟩ ↦ by obtain rfl := encode_injective hq; exact h⟩

end TopologyByExample.Forcing.MeasuredModel
