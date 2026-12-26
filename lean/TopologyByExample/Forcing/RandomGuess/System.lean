/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Closure
public import TopologyByExample.Forcing.RandomGuess.Basic
public import TopologyByExample.Forcing.RandomGuess.Stage
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.Internal.Naturals

/-!
# The system of tests given by a point and a set of strings

Let `y` be a point of the Cantor space and `S` a set of strings. The tests which should be avoided
are finite lists of strings, small according to their weight, and bad if they contain an initial
segment of `y`. The tests which should be caught are relations between strings in the ground model.
Such a relation assigns a set of strings to each point, and the test is caught if the set assigned
to `y` is contained in `S`.

A countable elementary submodel is good for this system if `y` passes all sets of finite weight in
the submodel, and if `S` contains infinitely many terms of each sequence of small sets given by a
sequence of relations in the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable
open scoped ENNReal

variable {V : Set ZFSet.{u}} [TransitiveModel V] {y : ℕ → Bool} {S : Set Str} {d : ZFSet.{u}}

/-- Different sets of natural numbers give different sets. -/
theorem natSet_injective : Function.Injective natSet.{u} := fun S T h ↦ Set.ext fun n ↦ by
  rw [← zfNat_mem_natSet.{u} (S := S), h, zfNat_mem_natSet]

/-- Pairs in a set of pairs given by a relation. -/
theorem pair_mem_pairSep {P : ZFSet.{u} → ZFSet.{u} → Prop} {a b A B : ZFSet.{u}} :
    ZFSet.pair a b ∈ ZFSet.pairSep P A B ↔ a ∈ A ∧ b ∈ B ∧ P a b := by
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨_, h₁, _, h₂, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h₁, h₂, h⟩
  · exact fun ⟨h₁, h₂, h⟩ ↦ ⟨_, h₁, _, h₂, rfl, h⟩

/-- The members of the list with a given code. -/
def listSet (a : ℕ) : Set Str := {s | ∃ l : List Str, encode l = a ∧ s ∈ l}

/-- The system of tests given by the point `y` and the set `S` of strings. The set `d` consists of
the countable ordinals in the submodels under consideration. -/
def tests (V : Set ZFSet.{u}) [TransitiveModel V] (y : ℕ → Bool) (S : Set Str) (d : ZFSet.{u}) :
    TestSystem.{u} where
  A := natSet {a | ∃ l : List Str, encode l = a}
  W := ZFSet.pairSep (fun n a ↦ ∃ (m b : ℕ), n = zfNat m ∧ a = zfNat b ∧
    (∃ l : List Str, encode l = b) ∧ weight (listSet b) ≤ 2⁻¹ ^ m) ZFSet.omega ZFSet.omega
  bad := natSet {a | ∃ s ∈ listSet a, s = seg y s.length}
  B := powersetIn V ZFSet.omega
  U := ZFSet.pairSep (fun n t ↦ ∃ (m : ℕ) (T : Set ℕ), n = zfNat m ∧ t = natSet T ∧
    ∀ c, weight (valueAt T c) ≤ 2⁻¹ ^ m) ZFSet.omega (powersetIn V ZFSet.omega)
  hit := ZFSet.sep (fun t ↦ ∃ T : Set ℕ, t = natSet T ∧ value T y ⊆ S) (powersetIn V ZFSet.omega)
  X := aleph1In V
  K := d

/-- Lists which are small of order `m`. -/
theorem mem_testsW {m a : ℕ} : ZFSet.pair (zfNat m) (zfNat a) ∈ (tests V y S d).W ↔
    (∃ l : List Str, encode l = a) ∧ weight (listSet a) ≤ 2⁻¹ ^ m := by
  refine pair_mem_pairSep.trans ⟨?_, fun h ↦ ⟨zfNat_mem_omega _, zfNat_mem_omega _, m, a, rfl, rfl,
    h⟩⟩
  rintro ⟨-, -, m', b, hm, ha, h⟩
  rwa [zfNat_injective hm, zfNat_injective ha]

/-- Bad lists. -/
theorem mem_testsBad {a : ℕ} : zfNat a ∈ (tests V y S d).bad ↔
    ∃ s ∈ listSet a, s = seg y s.length := zfNat_mem_natSet

private theorem natSet_mem_powersetIn {T : Set ℕ} :
    natSet.{u} T ∈ powersetIn V ZFSet.omega ↔ T ∈ reals V :=
  (mem_powersetIn omega_mem).trans (and_iff_left (natSet_subset T))

/-- Relations which are small of order `m`. -/
theorem mem_testsU {m : ℕ} {T : Set ℕ} : ZFSet.pair (zfNat m) (natSet T) ∈ (tests V y S d).U ↔
    T ∈ reals V ∧ ∀ c, weight (valueAt T c) ≤ 2⁻¹ ^ m := by
  refine pair_mem_pairSep.trans ⟨?_, fun h ↦ ⟨zfNat_mem_omega _, natSet_mem_powersetIn.mpr h.1, m,
    T, rfl, rfl, h.2⟩⟩
  rintro ⟨-, hT, m', T', hm, ht, h⟩
  rw [zfNat_injective hm, natSet_injective ht]
  exact ⟨natSet_mem_powersetIn.mp (ht ▸ hT), h⟩

/-- Relations which are caught. -/
theorem mem_testsHit {T : Set ℕ} : natSet T ∈ (tests V y S d).hit ↔
    T ∈ reals V ∧ value T y ⊆ S := by
  rw [tests, ZFSet.mem_sep, natSet_mem_powersetIn]
  refine and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨T, rfl, h⟩⟩
  rintro ⟨T', ht, h⟩
  rwa [natSet_injective ht]

/-! ### The system belongs to the model -/

/-- Membership in the list with a given code is arithmetical. -/
theorem uar_listSet : UAr V fun _ _ (p : ℕ × Str) ↦ p.2 ∈ listSet p.1 := by
  simp only [listSet, Set.mem_ofPred_eq]
  uarith

/-- The parameters of the system belong to the model. -/
theorem isIn_tests (hy : {i | y i = true} ∈ reals V) (hS : Ar (reals V) fun s ↦ s ∈ S)
    (hd : d ∈ V) : (tests V y S d).IsIn V := by
  have hω := omega_mem (M := V)
  have hP := powersetIn_mem hω
  have hA := arithClosed_reals (V := V)
  have hreal {T : Set ℕ} (h : Ar (reals V) fun n ↦ n ∈ T) : natSet.{u} T ∈ V := by
    unfold Ar at h
    have : T ∈ reals V := by simpa using h
    exact this
  have h0 : ∅ ∈ reals V := by
    have h : Ar (reals V) fun n : ℕ ↦ n ∈ (∅ : Set ℕ) := by
      have : Ar (reals V) fun n : ℕ ↦ n < 0 := by arith hA
      exact this.of_iff fun n ↦ by simp
    exact hreal h
  have hl : Ar (reals V) fun p : ℕ × Str ↦ p.2 ∈ listSet p.1 := uar_listSet.ar h0 h0
  refine ⟨hreal (by simp only [Set.mem_ofPred_eq]; arith hA), ?_, hreal ?_, hP, ?_, ?_,
    aleph1In_mem, hd⟩
  · obtain ⟨P, hP, h⟩ : ∃ P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 V P ∧ _ :=
      (uar_le (V := V) (F := fun _ _ (a : ℕ) ↦ listSet a) uar_listSet)
    obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
    have hz : natSet.{u} ∅ ∈ V := h0
    have hA' : natSet.{u} {a | ∃ l : List Str, encode l = a} ∈ V :=
      hreal (by simp only [Set.mem_ofPred_eq]; arith hA)
    have h1 := pairSep_mem (P := fun m a ↦ a ∈ natSet {a | ∃ l : List Str, encode l = a} ∧
      ∃ q ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair a m) q ∈ φ ∧ P (natSet ∅) (natSet ∅) q)
      (by zfdef [hP]) hω hω
    refine Eq.mp (congrArg (· ∈ V) ?_) h1
    ext z
    rw [ZFSet.mem_pairSep, tests, ZFSet.mem_pairSep]
    refine exists_congr fun n ↦ and_congr_right fun hn ↦ exists_congr fun a ↦
      and_congr_right fun ha ↦ and_congr_right fun _ ↦ ?_
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
    have key : (∃ q ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair (zfNat a) (zfNat n)) q ∈ φ ∧
        P (natSet ∅) (natSet ∅) q) ↔ weight (listSet a) ≤ 2⁻¹ ^ n := by
      simp only [exists_mem_omega, hp, exists_eq_left, h _ _ h0 h0, ← le_iff]
      constructor
      · rintro ⟨p, hp, hle⟩
        obtain rfl : p = (a, n) := by simpa [decode_prod_val, eq_comm] using hp
        exact hle
      · exact fun h ↦ ⟨(a, n), by simp, h⟩
    rw [key, zfNat_mem_natSet]
    constructor
    · exact fun h ↦ ⟨n, a, rfl, rfl, h⟩
    · rintro ⟨n', a', hn, ha, h⟩
      rwa [zfNat_injective hn, zfNat_injective ha]
  · have hy' := ar_mem hy
    have : Ar (reals V) fun a : ℕ ↦ ∃ s : Str, (∃ l : List Str, encode l = a ∧ s ∈ l) ∧
        ∀ i : ℕ, i < s.length → (s[i]? = some true → i ∈ {i | y i = true}) ∧
          (i ∈ {i | y i = true} → s[i]? = some true) := by arith hA [hy']
    refine this.of_iff fun a ↦ exists_congr fun s ↦ and_congr Iff.rfl ?_
    have h := pre_iff (Y := {i | y i = true}) (c := s)
    rw [pt_ones] at h
    rw [← h]
    exact forall₂_congr fun i _ ↦ iff_def.symm
  · have hv : UAr V fun G _ (p : Str × Str) ↦ p.2 ∈ valueAt G p.1 := by
      simp only [valueAt, Set.mem_ofPred_eq]
      uarith
    have hv' : UAr V fun G _ (m : ℕ) ↦ ∀ c : Str, Le (valueAt G c) m := by
      obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → Str × ℕ → Prop, UAr V Q ∧
        ∀ G U c n, Le (valueAt G c) n ↔ Q G U (c, n) :=
          ⟨_, uar_le (F := fun G _ (c : Str) ↦ valueAt G c) hv, fun _ _ _ _ ↦ Iff.rfl⟩
      refine UAr.of_iff (R := fun G U (m : ℕ) ↦ ∀ c : Str, Q G U (c, m)) ?_
        fun G U m ↦ forall_congr' fun c ↦ (h G U c m).symm
      uarith [hQ]
    obtain ⟨P, hPd, h⟩ : ∃ P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 V P ∧ _ := hv'
    have hz : natSet.{u} ∅ ∈ V := h0
    have h1 := pairSep_mem (P := fun m t ↦ P t (natSet ∅) m) (by zfdef [hPd]) hω hP
    refine Eq.mp (congrArg (· ∈ V) ?_) h1
    ext z
    rw [ZFSet.mem_pairSep, tests, ZFSet.mem_pairSep]
    refine exists_congr fun n ↦ and_congr_right fun hn ↦ exists_congr fun t ↦
      and_congr_right fun ht ↦ and_congr_right fun _ ↦ ?_
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨T, rfl⟩ := exists_natSet ((mem_powersetIn hω).mp ht).2
    rw [h _ _ (natSet_mem_powersetIn.mp ht) h0]
    simp only [← le_iff]
    constructor
    · rintro ⟨m, hm, hle⟩
      obtain rfl : n = m := by simpa using hm
      exact ⟨_, T, rfl, rfl, hle⟩
    · rintro ⟨n', T', hn, hT, h⟩
      obtain rfl := zfNat_injective hn
      obtain rfl := natSet_injective hT
      exact ⟨n, by simp, h⟩
  · have hS' := image_mem hS
    have hJ : {n : ℕ | (n.unpair.1 = 0 ∧ y n.unpair.2 = true) ∨ (n.unpair.1 = 1 ∧
        n.unpair.2 ∈ {n | ∃ s : Str, encode s = n ∧ s ∈ S})} ∈ reals V := by
      have h1 := ar_mem hy
      have h2 := ar_mem hS'
      have : Ar (reals V) fun n : ℕ ↦ (n.unpair.1 = 0 ∧ n.unpair.2 ∈ {i | y i = true}) ∨
        (n.unpair.1 = 1 ∧ n.unpair.2 ∈ {n | ∃ s : Str, encode s = n ∧ s ∈ S}) := by
          arith hA [h1, h2, Primrec.unpair]
      unfold Ar at this
      simpa using this
    generalize hJe : {n : ℕ | (n.unpair.1 = 0 ∧ y n.unpair.2 = true) ∨ (n.unpair.1 = 1 ∧
        n.unpair.2 ∈ {n | ∃ s : Str, encode s = n ∧ s ∈ S})} = J at hJ
    have h0' : pt (row J 0) = y := by
      rw [← hJe]
      exact Eq.trans (by simp [row]) (pt_ones y)
    have h1' (s : Str) : encode s ∈ row J 1 ↔ s ∈ S := by
      rw [← hJe]
      simp [row]
    have hR : UAr V fun G U (_ : ℕ) ↦ value G (pt (row U 0)) ⊆ {s | encode s ∈ row U 1} := by
      have hpre : UAr V fun _ U (c : Str) ↦ Pre (row U 0) c := by
        simp only [Pre, row, Set.mem_ofPred_eq]
        uarith [Primrec₂.natPair]
      obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → Str → Prop, UAr V Q ∧
        ∀ G U s, Pre (row U 0) s ↔ Q G U s := ⟨_, hpre, fun _ _ _ ↦ Iff.rfl⟩
      refine UAr.of_iff (R := fun G U (_ : ℕ) ↦ ∀ s : Str, (∃ c : Str, Q G U c ∧
        encode (c, s) ∈ G) → Nat.pair 1 (encode s) ∈ U) ?_ fun G U _ ↦ by
          simp only [← h, ← mem_value]
          rfl
      uarith [hQ, Primrec₂.natPair]
    obtain ⟨P, hPd, h⟩ := UAr.definable hR
    have hJV : natSet.{u} J ∈ V := hJ
    have h1 := sep_mem_of_definable (P := fun t ↦ P t (natSet J)) (by zfdef [hPd]) hP
    refine Eq.mp (congrArg (· ∈ V) ?_) h1
    ext t
    rw [ZFSet.mem_sep, tests, ZFSet.mem_sep]
    refine and_congr_right fun ht ↦ ?_
    obtain ⟨T, rfl⟩ := exists_natSet ((mem_powersetIn hω).mp ht).2
    rw [h _ _ (natSet_mem_powersetIn.mp ht) hJ, h0']
    have hSe : {s : Str | encode s ∈ row J 1} = S := Set.ext h1'
    rw [hSe]
    constructor
    · exact fun h ↦ ⟨T, rfl, h⟩
    · rintro ⟨T', hT, h⟩
      rwa [natSet_injective hT]

end TopologyByExample.Forcing.RandomGuess
