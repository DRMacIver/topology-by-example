/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.Narrow
public import TopologyByExample.Forcing.RandomGuess.System
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import Mathlib.Data.List.Permutation
import Mathlib.Data.Set.Finite.List

/-!
# Narrow slaloms which avoid a point

Let `l` be a sequence of natural numbers and `x` a point of the Cantor space. A narrow slalom
assigns to each `m` a set of strings of length `l m` whose size is bounded by a narrow width with a
fixed exponent. We define a system of tests, with one rate for each exponent, such that a submodel
is good if `x` avoids each narrow slalom in the submodel at almost all places.

A test is a finite list of different strings, given by its code. There are no tests to be caught.

We prove three properties of the rates: at each place there are only finitely many tests of a given
rate, a union of few tests of one rate is contained in a test of a second rate, and there are no
sequences of tests to be caught.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointKept

open TransitiveModel PartitionForcing PartitionTight CreatureQSet Encodable
open RandomGuess MeasuredQSet Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {l : ℕ → ℕ} {x : ℕ → Bool} {e m a : ℕ}

/-- The code `a` belongs to a list of different strings of length `l m`, whose number is narrow at
`m` with the exponent `e`. -/
def IsTest (l : ℕ → ℕ) (e m a : ℕ) : Prop :=
  ∃ t : List Str, encode t = a ∧ t.Nodup ∧ (∀ s ∈ t, s.length = l m) ∧ NarrowAt e m t.length

/-- The codes of the lists which contain an initial segment of the point. -/
def Hits (x : ℕ → Bool) (a : ℕ) : Prop := ∃ s ∈ listSet a, s = seg x s.length

/-- The system of tests given by the point `x`: the tests which should be avoided are finite lists
of strings, which are bad if they contain an initial segment of `x`. There are no other tests. -/
def pointSystem (x : ℕ → Bool) : TestSystem.{u} where
  A := natSet {a | ∃ t : List Str, encode t = a}
  W := ∅
  bad := natSet {a | Hits x a}
  B := ∅
  U := ∅
  hit := ∅
  X := ∅
  K := ∅

/-- The rate with the exponent `e`: the pairs of a place `m` and a list of different strings of
length `l m` whose number is narrow. -/
def rate (l : ℕ → ℕ) (e : ℕ) : ZFSet.{u} :=
  ZFSet.pairSep (fun m a ↦ ∃ i j : ℕ, m = zfNat i ∧ a = zfNat j ∧ IsTest l e i j)
    ZFSet.omega ZFSet.omega

/-- The rates with all exponents. -/
def rates (l : ℕ → ℕ) : ZFSet.{u} :=
  ZFSet.sep (fun ρ ↦ ∃ e : ℕ, ρ = rate l e) (ZFSet.powerset (ZFSet.prod ZFSet.omega ZFSet.omega))

/-- The pairs of tests of which the first one is contained in the second one. -/
def inclusions : ZFSet.{u} :=
  ZFSet.pairSep (fun a b ↦ ∃ i j : ℕ, a = zfNat i ∧ b = zfNat j ∧ listSet i ⊆ listSet j)
    (natSet {a | ∃ t : List Str, encode t = a}) (natSet {a | ∃ t : List Str, encode t = a})

/-- The members of a rate. -/
theorem mem_rate : ZFSet.pair (zfNat.{u} m) (zfNat a) ∈ rate l e ↔ IsTest l e m a := by
  refine pair_mem_pairSep.trans ⟨?_, fun h ↦ ⟨zfNat_mem_omega _, zfNat_mem_omega _, m, a, rfl, rfl,
    h⟩⟩
  rintro ⟨-, -, i, j, hi, hj, h⟩
  rwa [zfNat_injective hi, zfNat_injective hj]

/-- All members of a rate are pairs of natural numbers. -/
theorem exists_of_mem_rate {z : ZFSet.{u}} (h : z ∈ rate l e) :
    ∃ m a : ℕ, z = ZFSet.pair (zfNat m) (zfNat a) ∧ IsTest l e m a := by
  obtain ⟨_, -, _, -, rfl, i, j, rfl, rfl, h'⟩ := ZFSet.mem_pairSep.mp h
  exact ⟨i, j, rfl, h'⟩

/-- The set of rates. -/
theorem mem_rates {ρ : ZFSet.{u}} : ρ ∈ rates l ↔ ∃ e : ℕ, ρ = rate l e := by
  refine ZFSet.mem_sep.trans (and_iff_right_of_imp ?_)
  rintro ⟨e, rfl⟩
  exact ZFSet.mem_powerset.mpr fun z hz ↦ by
    obtain ⟨m, a, rfl, -⟩ := exists_of_mem_rate hz
    exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩

/-- Bad tests. -/
theorem mem_bad : zfNat.{u} a ∈ (pointSystem.{u} x).bad ↔ Hits x a := zfNat_mem_natSet

/-- A list of strings of length `l m` is bad if it contains the initial segment of length `l m`. -/
theorem hits_iff {t : List Str} (h : ∀ s ∈ t, s.length = l m) :
    Hits x (encode t) ↔ seg x (l m) ∈ t := by
  constructor
  · rintro ⟨s, ⟨t', ht, hs⟩, he⟩
    obtain rfl := encode_injective ht
    rwa [← h s hs, ← he]
  · exact fun hs ↦ ⟨_, ⟨t, rfl, hs⟩, by simp⟩

/-- There are no sequences of tests which should be caught. -/
theorem not_single {t : ZFSet.{u}} : ¬ (pointSystem.{u} x).Single t := fun h ↦
  ZFSet.notMem_empty _ (apply_mem_codomain h.func (zfNat_mem_omega 0))

/-- A submodel is good if it avoids the bad tests. -/
theorem goodR_iff {R N : ZFSet.{u}} : GoodR (pointSystem.{u} x) R N ↔
    ∀ ρ ∈ R, ∀ g ∈ N, ZFSet.IsFunc natPairs (pointSystem.{u} x).A g →
      (∀ i m : ℕ, ZFSet.pair (zfNat m) (apply g (ZFSet.pair (zfNat i) (zfNat m))) ∈ ρ) →
        ∃ k : ℕ, ∀ i ≥ k, (pointSystem.{u} x).Free g i i :=
  ⟨fun h ↦ h.avoid, fun h ↦ ⟨h, fun _ _ h ↦ (not_single h).elim,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩

/-! ### The rates -/

/-- The empty list is a test of each rate. -/
theorem isTest_nil : IsTest l e m (encode ([] : List Str)) :=
  ⟨[], rfl, List.nodup_nil, by simp, 0, by simp, by simp⟩

/-- **There are only finitely many tests of a given rate at a place.** -/
theorem finite_isTest : {a | IsTest l e m a}.Finite := by
  have h1 : {s : Str | s.length = l m}.Finite := List.finite_length_eq _ _
  refine Set.Finite.subset (Set.Finite.image encode (List.finite_toSet
    (h1.toFinset.toList.sublists.flatMap List.permutations))) ?_
  rintro _ ⟨t, rfl, hn, hl, -⟩
  refine ⟨t, List.mem_flatMap.mpr ?_, rfl⟩
  have hs : t ⊆ h1.toFinset.toList := fun s hs ↦ by simpa using hl s hs
  obtain ⟨t', hp, hs⟩ := (List.subperm_of_subset hn hs)
  exact ⟨t', List.mem_sublists.mpr hs, List.mem_permutations.2 hp.symm⟩

/-- A larger exponent allows more tests. -/
theorem IsTest.mono {e' : ℕ} (h : IsTest l e m a) (he : e ≤ e') : IsTest l e' m a := by
  obtain ⟨t, h1, h2, h3, h4⟩ := h
  exact ⟨t, h1, h2, h3, h4.mono he⟩

/-- The largest width which is narrow at `m` with the exponent `e`. -/
def maxWidth (e m : ℕ) : ℕ := 2 ^ Nat.findGreatest (fun L ↦ L ^ (e + 1) ≤ Num.k m ^ e) (Num.k m)

/-- The largest width is an upper bound. -/
theorem le_maxWidth {w : ℕ} (h : NarrowAt e m w) : w ≤ maxWidth e m := by
  obtain ⟨L, h1, h2⟩ := h
  refine h1.trans (Nat.pow_le_pow_right two_pos (Nat.le_findGreatest ?_ h2))
  by_contra hc
  have h3 : Num.k m ^ (e + 1) < L ^ (e + 1) := Nat.pow_lt_pow_left (not_le.mp hc) (by omega)
  have h4 : Num.k m ^ e ≤ Num.k m ^ (e + 1) := Nat.pow_le_pow_right (Num.k_pos m) (Nat.le_succ e)
  omega

/-- The largest widths are narrow. -/
theorem narrow_maxWidth (e : ℕ) : Narrow (maxWidth e) := by
  refine ⟨e, .of_forall fun m ↦ ⟨_, le_rfl, ?_⟩⟩
  exact Nat.findGreatest_spec (P := fun L ↦ L ^ (e + 1) ≤ Num.k m ^ e) (Nat.zero_le _) (by simp)

/-- A narrow width with an exponent allows all smaller widths. -/
theorem _root_.TopologyByExample.Forcing.MeasuredQSet.NarrowAt.le {w w' : ℕ}
    (h : NarrowAt e m w) (hw : w' ≤ w) : NarrowAt e m w' := by
  obtain ⟨L, h1, h2⟩ := h
  exact ⟨L, hw.trans h1, h2⟩

/-- **A union of few tests.** For almost all places `m`, a narrow number of tests of rate `e`
are contained in one test of the rate `e'`. -/
theorem exists_union (l : ℕ → ℕ) (e : ℕ) {d : ℕ → ℕ} (hd : Narrow d) :
    ∃ e', ∀ᶠ m in atTop, ∀ F : Finset ℕ,
    F.card ≤ d m → (∀ a ∈ F, IsTest l e m a) →
      ∃ b, IsTest l e' m b ∧ ∀ a ∈ F, listSet a ⊆ listSet b := by
  classical
  obtain ⟨e', he'⟩ := hd.mul (narrow_maxWidth e)
  refine ⟨e', he'.mono fun m hm F hF hT ↦ ?_⟩
  choose! t ht hn hl hw using hT
  let S : Finset Str := F.biUnion fun a ↦ (t a).toFinset
  have hS : S.card ≤ d m * maxWidth e m := by
    refine (Finset.card_biUnion_le_card_mul _ _ (maxWidth e m) fun a ha ↦ ?_).trans
      (Nat.mul_le_mul_right _ hF)
    exact (List.toFinset_card_le _).trans (le_maxWidth (hw a ha))
  refine ⟨encode S.toList, ⟨S.toList, rfl, S.nodup_toList, fun s hs ↦ ?_,
    (S.length_toList).symm ▸ hm.le hS⟩, fun a ha s hs ↦ ⟨S.toList, rfl, ?_⟩⟩
  · obtain ⟨a, ha, hs⟩ := Finset.mem_biUnion.mp (Finset.mem_toList.mp hs)
    exact hl a ha s (List.mem_toFinset.mp hs)
  · obtain ⟨t', he, hs⟩ := hs
    obtain rfl := encode_injective (he.trans (ht a ha).symm)
    exact Finset.mem_toList.mpr (Finset.mem_biUnion.mpr ⟨a, ha, List.mem_toFinset.mpr hs⟩)

/-- Larger sets of strings are more often bad. -/
theorem Hits.mono {b : ℕ} (h : Hits x a) (hb : listSet a ⊆ listSet b) : Hits x b :=
  h.imp fun _ h ↦ ⟨hb h.1, h.2⟩

/-- Inclusions between tests. -/
theorem mem_inclusions {b : ℕ} : ZFSet.pair (zfNat.{u} a) (zfNat b) ∈ inclusions ↔
    (∃ t : List Str, encode t = a) ∧ (∃ t : List Str, encode t = b) ∧ listSet a ⊆ listSet b := by
  refine pair_mem_pairSep.trans ?_
  rw [zfNat_mem_natSet, zfNat_mem_natSet]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨a, b, rfl, rfl, h⟩⟩
  rintro ⟨i, j, hi, hj, h⟩
  rwa [zfNat_injective hi, zfNat_injective hj]

/-- **A test which is contained in a test which is not bad is not bad.** -/
theorem notMem_bad_of_inclusion {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ inclusions)
    (hb : b ∉ (pointSystem.{u} x).bad) : a ∉ (pointSystem.{u} x).bad := by
  obtain ⟨-, -, i, j, rfl, rfl, hs⟩ := pair_mem_pairSep.mp h
  exact fun ha ↦ hb (mem_bad.mpr ((mem_bad.mp ha).mono hs))

/-- **There are only finitely many tests of a given rate at a place.** -/
theorem finite_rate {ρ : ZFSet.{u}} (hρ : ρ ∈ rates l) (m : ℕ) :
    {a | ZFSet.pair (zfNat m) a ∈ ρ}.Finite := by
  obtain ⟨e, rfl⟩ := mem_rates.mp hρ
  refine Set.Finite.subset (Set.Finite.image zfNat (finite_isTest (l := l) (e := e) (m := m)))
    fun a ha ↦ ?_
  obtain ⟨i, j, h, ht⟩ := exists_of_mem_rate ha
  obtain ⟨hi, rfl⟩ := ZFSet.pair_inj.mp h
  exact ⟨j, zfNat_injective hi ▸ ht, rfl⟩

/-- **Few tests of one rate are contained in one test of another rate**, at almost all places. -/
theorem merge_rate_of_narrow {d : ℕ → ℕ} (hd : Narrow d) {ρ : ZFSet.{u}} (hρ : ρ ∈ rates l) :
    ∃ ρ' ∈ rates.{u} l,
    (∀ m : ℕ, ∃ b ∈ (pointSystem.{u} x).A, ZFSet.pair (zfNat m) b ∈ ρ') ∧
    ∃ k : ℕ, ∀ m ≥ k, ∀ s : Set ZFSet.{u},
      (∀ a ∈ s, a ∈ (pointSystem.{u} x).A ∧ ZFSet.pair (zfNat m) a ∈ ρ) →
      s.encard ≤ d m → ∃ b ∈ (pointSystem.{u} x).A,
        ZFSet.pair (zfNat m) b ∈ ρ' ∧ ∀ a ∈ s, ZFSet.pair a b ∈ inclusions := by
  classical
  obtain ⟨e, rfl⟩ := mem_rates.mp hρ
  obtain ⟨e', he'⟩ := exists_union l e hd
  obtain ⟨k, hk⟩ := eventually_atTop.mp he'
  refine ⟨_, mem_rates.mpr ⟨e', rfl⟩, fun m ↦ ⟨_, zfNat_mem_natSet.mpr ⟨[], rfl⟩,
    mem_rate.mpr isTest_nil⟩, k, fun m hm s hs hc ↦ ?_⟩
  have hf : {a : ℕ | zfNat a ∈ s}.Finite := (finite_isTest (l := l) (e := e) (m := m)).subset
    fun a ha ↦ mem_rate.mp (hs _ ha).2
  have hle : {a : ℕ | zfNat a ∈ s}.encard ≤ d m :=
    (Set.encard_le_encard_of_injOn (f := zfNat) (fun _ h ↦ h)
      (zfNat_injective.injOn)).trans hc
  obtain ⟨b, hb, h⟩ := hk m hm hf.toFinset (by
    rw [hf.encard_eq_coe_toFinset_card] at hle
    exact_mod_cast hle) fun a ha ↦ mem_rate.mp (hs _ (hf.mem_toFinset.mp ha)).2
  obtain ⟨t, ht, -⟩ := id hb
  refine ⟨zfNat b, zfNat_mem_natSet.mpr ⟨t, ht⟩, mem_rate.mpr hb, fun a ha ↦ ?_⟩
  obtain ⟨a, haA, rfl⟩ := (ZFSet.mem_sep.mp (show a ∈ natSet _ from (hs a ha).1)).2
  exact mem_inclusions.mpr ⟨haA, ⟨t, ht⟩, h a (hf.mem_toFinset.mpr ha)⟩

/-- In particular we can merge a square array of tests for the Laver property. -/
theorem merge_rate {ρ : ZFSet.{u}} (hρ : ρ ∈ rates l) : ∃ ρ' ∈ rates.{u} l,
    (∀ m : ℕ, ∃ b ∈ (pointSystem.{u} x).A, ZFSet.pair (zfNat m) b ∈ ρ') ∧
    ∃ k : ℕ, ∀ m ≥ k, ∀ s : Set ZFSet.{u},
      (∀ a ∈ s, a ∈ (pointSystem.{u} x).A ∧ ZFSet.pair (zfNat m) a ∈ ρ) →
      s.encard ≤ ((m + 1) ^ 2 : ℕ) → ∃ b ∈ (pointSystem.{u} x).A,
        ZFSet.pair (zfNat m) b ∈ ρ' ∧ ∀ a ∈ s, ZFSet.pair a b ∈ inclusions :=
  merge_rate_of_narrow ((narrow_two_pow 2).mono (.of_forall fun m ↦
    (Nat.pow_le_pow_left (by omega) 2).trans Nat.lt_two_pow_self.le)) hρ

/-! ### The system belongs to the model -/

/-- The property of being a test is arithmetical. -/
theorem ar_isTest (hl : Ar (reals V) fun p : ℕ × ℕ ↦ l p.1 = p.2) :
    Ar (reals V) fun p : ℕ × ℕ × ℕ ↦ IsTest l p.1 p.2.1 p.2.2 := by
  have hA := arithClosed_reals (V := V)
  have hpow : Primrec₂ fun a b : ℕ ↦ a ^ b := Primrec₂.unpaired'.mp Nat.Primrec.pow
  have hk : Primrec Num.k := Num.primrec_k'
  obtain ⟨F, hF, hFl⟩ : ∃ F : ℕ × ℕ → Prop, Ar (reals V) F ∧ ∀ m v, l m = v ↔ F (m, v) :=
    ⟨_, hl, fun _ _ ↦ Iff.rfl⟩
  have h1 : Ar (reals V) fun p : ℕ × ℕ × ℕ ↦ ∃ t : List Str, encode t = p.2.2 ∧
      (∀ i j : ℕ, i < j → j < t.length → t[i]? ≠ t[j]?) ∧
      (∀ s : Str, s ∈ t → F (p.2.1, s.length)) ∧
      ∃ L : ℕ, t.length ≤ 2 ^ L ∧ L ^ (p.1 + 1) ≤ Num.k p.2.1 ^ p.1 := by
    arith hA [hF, hpow, hk]
  refine h1.of_iff fun p ↦ exists_congr fun t ↦ and_congr_right fun _ ↦ and_congr ?_
    (and_congr (forall₂_congr fun _ _ ↦ (hFl _ _).symm.trans eq_comm) Iff.rfl)
  exact List.nodup_iff_getElem?_ne_getElem?.symm

omit [TransitiveModel V] in
/-- A set of natural numbers which is arithmetical in the model belongs to the model. -/
theorem natSet_mem {S : Set ℕ} (h : Ar (reals V) fun n : ℕ ↦ n ∈ S) : natSet.{u} S ∈ V := by
  unfold Ar at h
  have : S ∈ reals V := by simpa using h
  exact this

/-- The inclusions between tests form a set in the model. -/
theorem inclusions_mem : inclusions.{u} ∈ V := by
  have hA := arithClosed_reals (V := V)
  have hω := omega_mem (M := V)
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  have hG : natSet.{u} {q | ∀ s : Str, (∃ t : List Str, encode t = q.unpair.1 ∧ s ∈ t) →
      ∃ t : List Str, encode t = q.unpair.2 ∧ s ∈ t} ∈ V :=
    natSet_mem (by simp only [Set.mem_ofPred_eq]; arith hA [Primrec.unpair])
  generalize hGe : {q : ℕ | ∀ s : Str, (∃ t : List Str, encode t = q.unpair.1 ∧ s ∈ t) →
      ∃ t : List Str, encode t = q.unpair.2 ∧ s ∈ t} = G at hG
  have hGm (a b : ℕ) : Nat.pair a b ∈ G ↔ listSet a ⊆ listSet b := by
    simp [← hGe, listSet, Set.subset_def]
  have hT : natSet.{u} {a | ∃ t : List Str, encode t = a} ∈ V :=
    natSet_mem (by simp only [Set.mem_ofPred_eq]; arith hA)
  have h1 := pairSep_mem (P := fun a b ↦ ∃ q ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair a b) q ∈ φ ∧ q ∈ natSet G) (by zfdef) hT hT
  refine Eq.mp (congrArg (· ∈ V) ?_) h1
  ext z
  rw [ZFSet.mem_pairSep, inclusions, ZFSet.mem_pairSep]
  refine exists_congr fun a ↦ and_congr_right fun ha ↦ exists_congr fun b ↦
    and_congr_right fun hb ↦ and_congr_right fun _ ↦ ?_
  obtain ⟨-, a, -, rfl⟩ := ZFSet.mem_sep.mp ha
  obtain ⟨-, b, -, rfl⟩ := ZFSet.mem_sep.mp hb
  constructor
  · rintro ⟨q, hq, h1, h2⟩
    obtain ⟨q, rfl⟩ := mem_omega_iff.mp hq
    rw [hp] at h1
    exact ⟨a, b, rfl, rfl, (hGm a b).mp (h1 ▸ zfNat_mem_natSet.mp h2)⟩
  · rintro ⟨i, j, hi, hj, h⟩
    obtain rfl := zfNat_injective hi
    obtain rfl := zfNat_injective hj
    exact ⟨_, zfNat_mem_omega _, (hp _ _ _).mpr rfl, zfNat_mem_natSet.mpr ((hGm _ _).mpr h)⟩

/-- The rates belong to the model. -/
theorem rates_mem (hl : Ar (reals V) fun p : ℕ × ℕ ↦ l p.1 = p.2) : rates.{u} l ∈ V := by
  have hA := arithClosed_reals (V := V)
  have hω := omega_mem (M := V)
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  have hG : natSet.{u} {q | IsTest l q.unpair.1 q.unpair.2.unpair.1 q.unpair.2.unpair.2} ∈ V :=
    natSet_mem ((ar_isTest hl).comp hA (f := fun q : ℕ ↦
      (q.unpair.1, q.unpair.2.unpair.1, q.unpair.2.unpair.2)) (by arith hA [Primrec.unpair]))
  generalize hGe : {q : ℕ | IsTest l q.unpair.1 q.unpair.2.unpair.1 q.unpair.2.unpair.2} = G at hG
  have hGm (e m a : ℕ) : Nat.pair e (Nat.pair m a) ∈ G ↔ IsTest l e m a := by simp [← hGe]
  have h1 := sep_mem_of_definable (P := fun ρ ↦ ∃ e ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
    ∀ a ∈ ZFSet.omega.{u}, (ZFSet.pair m a ∈ ρ ↔ ∃ q ∈ ZFSet.omega.{u}, ∃ r ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair m a) q ∈ φ ∧ ZFSet.pair (ZFSet.pair e q) r ∈ φ ∧ r ∈ natSet G))
    (by zfdef) (powersetIn_mem (prod_mem hω hω))
  refine Eq.mp (congrArg (· ∈ V) ?_) h1
  ext ρ
  rw [ZFSet.mem_sep, mem_powersetIn (prod_mem hω hω), mem_rates]
  have key (e m a : ℕ) : (∃ q ∈ ZFSet.omega.{u}, ∃ r ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair (zfNat m) (zfNat a)) q ∈ φ ∧
      ZFSet.pair (ZFSet.pair (zfNat e) q) r ∈ φ ∧ r ∈ natSet G) ↔ IsTest l e m a := by
    rw [← hGm]
    constructor
    · rintro ⟨q, hq, r, hr, h1, h2, h3⟩
      obtain ⟨q, rfl⟩ := mem_omega_iff.mp hq
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp hr
      rw [hp] at h1
      subst h1
      rw [hp] at h2
      exact h2 ▸ zfNat_mem_natSet.mp h3
    · exact fun h ↦ ⟨_, zfNat_mem_omega _, _, zfNat_mem_omega _, (hp _ _ _).mpr rfl,
        (hp _ _ _).mpr rfl, zfNat_mem_natSet.mpr h⟩
  constructor
  · rintro ⟨⟨-, hρ⟩, e, he, h⟩
    obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
    refine ⟨e, ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩⟩
    · obtain ⟨m, hm, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hρ hz)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
      exact mem_rate.mpr ((key e m a).mp ((h _ hm _ ha).mp hz))
    · obtain ⟨m, a, rfl, ht⟩ := exists_of_mem_rate hz
      exact (h _ (zfNat_mem_omega _) _ (zfNat_mem_omega _)).mpr ((key e m a).mpr ht)
  · rintro ⟨e, rfl⟩
    have hz {z : ZFSet.{u}} (hz : z ∈ rate l e) : z ∈ ZFSet.prod ZFSet.omega ZFSet.omega := by
      obtain ⟨m, a, rfl, -⟩ := exists_of_mem_rate hz
      exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩
    refine ⟨⟨?_, fun _ ↦ hz⟩, zfNat e, zfNat_mem_omega e, fun m hm a ha ↦ ?_⟩
    · have heV : zfNat.{u} e ∈ V := trans hω (zfNat_mem_omega e)
      have h2 := sep_mem_of_definable (P := fun z ↦ ∃ m ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u},
        z = ZFSet.pair m a ∧ ∃ q ∈ ZFSet.omega.{u}, ∃ r ∈ ZFSet.omega.{u},
          ZFSet.pair (ZFSet.pair m a) q ∈ φ ∧ ZFSet.pair (ZFSet.pair (zfNat e) q) r ∈ φ ∧
            r ∈ natSet G) (by zfdef) (prod_mem hω hω)
      refine Eq.mp (congrArg (· ∈ V) ?_) h2
      ext z
      rw [ZFSet.mem_sep]
      constructor
      · rintro ⟨-, m, hm, a, ha, rfl, h⟩
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
        exact mem_rate.mpr ((key e m a).mp h)
      · intro h
        refine ⟨hz h, ?_⟩
        obtain ⟨m, a, rfl, ht⟩ := exists_of_mem_rate h
        exact ⟨_, zfNat_mem_omega m, _, zfNat_mem_omega a, rfl, (key e m a).mpr ht⟩
    · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
      exact mem_rate.trans (key e m a).symm

/-- The parameters of the system belong to the model. -/
theorem isIn_pointSystem (hx : {i | x i = true} ∈ reals V) : (pointSystem.{u} x).IsIn V := by
  have hA := arithClosed_reals (V := V)
  have h0 := empty_mem V
  refine ⟨natSet_mem (by simp only [Set.mem_ofPred_eq]; arith hA), h0, natSet_mem ?_, h0, h0, h0,
    h0, h0⟩
  have hx' := ar_mem hx
  have : Ar (reals V) fun a : ℕ ↦ ∃ s : Str, (∃ t : List Str, encode t = a ∧ s ∈ t) ∧
      ∀ i : ℕ, i < s.length → (s[i]? = some true → i ∈ {i | x i = true}) ∧
        (i ∈ {i | x i = true} → s[i]? = some true) := by arith hA [hx']
  refine this.of_iff fun a ↦ exists_congr fun s ↦ and_congr Iff.rfl ?_
  have h := pre_iff (Y := {i | x i = true}) (c := s)
  rw [pt_ones] at h
  rw [← h]
  exact forall₂_congr fun i _ ↦ iff_def.symm

end TopologyByExample.Forcing.PointKept
