/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Ground.Borel
public import TopologyByExample.Wip.EightModels.Trees.TestClass
public import TopologyByExample.Forcing.RandomGuess.Recursion
public import TopologyByExample.Forcing.PartitionForcing.Slalom
public import Mathlib.Order.PiLex
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Wip.EightModels.Ground.DiamondRecursion

/-!
# Borel tests on tuples of reals in a model

Let `U` be a set of reals in a transitive model `N`. We code a finite tuple of elements of `U`
together with a natural number by a real. A Borel test of the model is a relation between tuples and
natural numbers which is given by a Borel set of codes in `N`. We define the section property and
localization for the set `U` in the model, and we show that the Borel tests have all closure
properties which are used for the construction of ultrafilters with parameters in `U`, if `U` has
the section property.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel PartitionTight Encodable RandomGuess PartitionForcing CreatureQSet
open TopologyByExample.EightModels.Trees (look TestClass)

/-- The elements of the set of reals `U`. -/
@[ext] structure Pt (U : ZFSet.{u}) where
  /-- The set of natural numbers. -/
  val : Set ℕ
  /-- It is an element of `U`. -/
  prop : natSet val ∈ U

variable {N : Set ZFSet.{u}} [TransitiveModel N] {U : ZFSet.{u}}

/-! ### The lexicographic order -/

open Classical in
/-- The characteristic function, as an element of the lexicographic product. -/
noncomputable def Pt.lexCode (x : Pt U) : Lex (ℕ → Bool) := toLex fun n ↦ decide (n ∈ x.val)

theorem Pt.lexCode_injective : Function.Injective (Pt.lexCode (U := U)) := fun x y h ↦ by
  refine Pt.ext (Set.ext fun n ↦ ?_)
  have := congrFun (toLex_inj.mp h) n
  simpa using this

/-- The lexicographic order. -/
noncomputable instance : LinearOrder (Pt U) := LinearOrder.lift' Pt.lexCode Pt.lexCode_injective

open Classical in
theorem Pt.lt_iff {x y : Pt U} : x < y ↔ ∃ n, (∀ m < n, m ∈ x.val ↔ m ∈ y.val) ∧
    n ∉ x.val ∧ n ∈ y.val := by
  change (∃ n, (∀ m < n, x.lexCode m = y.lexCode m) ∧ x.lexCode n < y.lexCode n) ↔ _
  refine exists_congr fun n ↦ and_congr (forall₂_congr fun m _ ↦ ?_) ?_
  · change decide (m ∈ x.val) = decide (m ∈ y.val) ↔ _
    exact decide_eq_decide
  · change decide (n ∈ x.val) < decide (n ∈ y.val) ↔ _
    by_cases h : n ∈ x.val <;> by_cases h' : n ∈ y.val <;> simp [h, h']

/-! ### Codes of tuples -/

/-- The code of a tuple of sets of natural numbers and a natural number. -/
def tcode (l : List (Set ℕ)) (n : ℕ) : Set ℕ :=
  {k | k = Nat.pair 0 (Nat.pair l.length n) ∨
    ∃ i m x, l[i]? = some x ∧ m ∈ x ∧ k = Nat.pair (i + 1) m}

@[simp] theorem pair_zero_mem_tcode {l : List (Set ℕ)} {n a : ℕ} :
    Nat.pair 0 a ∈ tcode l n ↔ a = Nat.pair l.length n := by
  simp [tcode, Nat.pair_eq_pair]

@[simp] theorem pair_succ_mem_tcode {l : List (Set ℕ)} {n i m : ℕ} :
    Nat.pair (i + 1) m ∈ tcode l n ↔ ∃ x, l[i]? = some x ∧ m ∈ x := by
  simp only [tcode, Set.mem_ofPred_eq, Nat.pair_eq_pair, Nat.add_eq_zero_iff, one_ne_zero,
    and_false, false_and, false_or, Nat.add_right_cancel_iff]
  exact ⟨fun ⟨_, _, x, h, h', hi, hm⟩ ↦ ⟨x, hi ▸ h, hm ▸ h'⟩, fun ⟨x, h, h'⟩ ↦
    ⟨_, _, x, h, h', rfl, rfl⟩⟩

/-- The sets which are codes of tuples of members of a family. -/
theorem exists_tcode_iff {z : Set ℕ} {X : Set (Set ℕ)} : (∃ l : List (Set ℕ), (∀ x ∈ l, x ∈ X) ∧
    ∃ n, z = tcode l n) ↔ ∃ p : ℕ × ℕ, (∀ a, Nat.pair 0 a ∈ z ↔ a = Nat.pair p.1 p.2) ∧
      (∀ i m, Nat.pair (i + 1) m ∈ z → i < p.1) ∧ ∀ i < p.1, {m | Nat.pair (i + 1) m ∈ z} ∈ X := by
  constructor
  · rintro ⟨l, hl, n, rfl⟩
    refine ⟨(l.length, n), fun a ↦ pair_zero_mem_tcode, fun i m h ↦ ?_, fun i hi ↦ ?_⟩
    · obtain ⟨x, h, -⟩ := pair_succ_mem_tcode.mp h
      exact (List.getElem?_eq_some_iff.mp h).1
    · convert hl _ (List.getElem_mem hi) using 1
      ext m
      simp [List.getElem?_eq_getElem hi]
  · rintro ⟨⟨k, n⟩, h₀, h₁, h₂⟩
    refine ⟨(List.range k).map fun i ↦ {m | Nat.pair (i + 1) m ∈ z}, by simpa using h₂, n, ?_⟩
    ext a
    rw [← Nat.pair_unpair a]
    rcases a.unpair.1 with _ | i
    · rw [h₀, pair_zero_mem_tcode, List.length_map, List.length_range]
    · simp only [pair_succ_mem_tcode, List.getElem?_map, Option.map_eq_some_iff]
      constructor
      · exact fun h ↦ ⟨_, ⟨i, List.getElem?_range (h₁ _ _ h), rfl⟩, h⟩
      · rintro ⟨_, ⟨j, hj, rfl⟩, h⟩
        obtain ⟨hi, hj'⟩ := List.getElem?_eq_some_iff.mp hj
        obtain rfl : i = j := by simpa using hj'
        exact h

/-- The code of a tuple of elements of `U` and a natural number. -/
def code (l : List (Pt U)) (n : ℕ) : Set ℕ := tcode (l.map Pt.val) n

@[simp] theorem pair_zero_mem_code {l : List (Pt U)} {n a : ℕ} :
    Nat.pair 0 a ∈ code l n ↔ a = Nat.pair l.length n := by simp [code]

@[simp] theorem pair_succ_mem_code {l : List (Pt U)} {n i m : ℕ} :
    Nat.pair (i + 1) m ∈ code l n ↔ ∃ x, l[i]? = some x ∧ m ∈ x.val := by
  simp [code]

theorem code_injective {l l' : List (Pt U)} {n n' : ℕ} (h : code l n = code l' n') :
    l = l' ∧ n = n' := by
  have h₀ : Nat.pair 0 (Nat.pair l.length n) ∈ code l' n' := h ▸ by simp
  rw [pair_zero_mem_code, Nat.pair_eq_pair] at h₀
  refine ⟨List.ext_getElem h₀.1 fun i hi hi' ↦ Pt.ext (Set.ext fun m ↦ ?_), h₀.2⟩
  have := Set.ext_iff.mp h (Nat.pair (i + 1) m)
  simpa [hi, hi'] using this

/-- A set of numbers is the code of a given tuple if it has the right members. -/
theorem eq_code {z : Set ℕ} {l : List (Pt U)} {n : ℕ}
    (h₀ : ∀ a, Nat.pair 0 a ∈ z ↔ a = Nat.pair l.length n)
    (h₁ : ∀ i m, Nat.pair (i + 1) m ∈ z ↔ ∃ x, l[i]? = some x ∧ m ∈ x.val) : z = code l n := by
  ext a
  rw [← Nat.pair_unpair a]
  rcases a.unpair.1 with _ | i
  · rw [h₀, pair_zero_mem_code]
  · rw [h₁, pair_succ_mem_code]

/-- The set of the codes of all tuples of elements of `U` and natural numbers. -/
noncomputable def tspace (U : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ (l : List (Pt U)) (n : ℕ), z = natSet (code l n))
    (ZFSet.powerset ZFSet.omega)

theorem code_mem_tspace (l : List (Pt U)) (n : ℕ) : natSet (code l n) ∈ tspace U :=
  ZFSet.mem_sep.mpr ⟨ZFSet.mem_powerset.mpr (natSet_subset _), l, n, rfl⟩

theorem natSet_mem_tspace {z : Set ℕ} : natSet z ∈ tspace U ↔ ∃ l n, z = code (U := U) l n :=
  ⟨fun h ↦ (ZFSet.mem_sep.mp h).2.imp fun _ ↦ Exists.imp fun _ h ↦ natSet_inj h,
    fun ⟨l, n, h⟩ ↦ h ▸ code_mem_tspace l n⟩

omit [TransitiveModel N] in
theorem ar_mem {S : Set ℕ} (hS : S ∈ reals N) : Ar (reals N) fun n : ℕ ↦ n ∈ S := by
  unfold Ar
  simpa using hS

omit [TransitiveModel N] in
theorem mem_of_ar {S : Set ℕ} (hS : Ar (reals N) fun n : ℕ ↦ n ∈ S) : S ∈ reals N := by
  unfold Ar at hS
  simpa using hS

theorem IsSpace.real (hU : IsSpace N U) (x : Pt U) : x.val ∈ reals N := trans hU.mem x.prop

/-- The codes belong to the model. -/
theorem IsSpace.code_real (hU : IsSpace N U) (l : List (Pt U)) (n : ℕ) : code l n ∈ reals N := by
  have h𝒩 := arithClosed_reals (V := N)
  induction l with
  | nil =>
    refine mem_of_ar ?_
    simp only [code, tcode, List.map_nil, List.length_nil, List.getElem?_nil, Set.mem_ofPred_eq,
      reduceCtorEq, false_and, exists_false, or_false]
    arith h𝒩 [Primrec₂.natPair]
  | cons x l ih =>
    have h₁ := ar_mem ih
    have h₂ := ar_mem (hU.real x)
    have : code (x :: l) n = {k | (k.unpair.1 = 0 ∧ k.unpair.2 = Nat.pair (l.length + 1) n) ∨
        (k.unpair.1 = 1 ∧ k.unpair.2 ∈ x.val) ∨
          (2 ≤ k.unpair.1 ∧ Nat.pair (k.unpair.1 - 1) k.unpair.2 ∈ code l n)} := by
      refine (eq_code (fun a ↦ ?_) fun i m ↦ ?_).symm
      · simp
      · rcases i with _ | i <;> simp
    rw [this]
    refine mem_of_ar ?_
    simp only [Set.mem_ofPred_eq]
    arith h𝒩 [h₁, h₂, Primrec₂.natPair, Primrec.unpair]

omit [TransitiveModel N] in
/-- An arithmetical relation between two reals and a number is definable over the model. -/
theorem exists_definable3 {R : Set ℕ → Set ℕ → ℕ → Prop} (h : UAr N R) :
    ∃ P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 N P ∧ ∀ z ∈ reals N,
      ∀ x ∈ reals N, ∀ n : ℕ, P (natSet z) (natSet x) (zfNat n) ↔ R z x n :=
  let ⟨P, hP, h⟩ := h
  ⟨P, hP, fun z hz x hx n ↦ (h z x hz hx n).trans (by simp)⟩

/-- The codes form a set of the model. -/
theorem IsSpace.tspace (hU : IsSpace N U) : IsSpace N (tspace U) := by
  have hω := omega_mem (M := N)
  have hP := powersetIn_mem hω
  have hUm := hU.mem
  have hsub : EightModels.tspace U ⊆ powersetIn N ZFSet.omega := fun z hz ↦ by
    obtain ⟨-, l, n, rfl⟩ := ZFSet.mem_sep.mp hz
    exact (mem_powersetIn hω).mpr ⟨hU.code_real l n, natSet_subset _⟩
  refine ⟨?_, hsub⟩
  obtain ⟨A, hA, hA'⟩ := exists_definable3 (N := N) (R := fun z x i ↦ ∃ p : ℕ × ℕ,
      (∀ a, Nat.pair 0 a ∈ z ↔ a = Nat.pair p.1 p.2) ∧
        (∀ i m, Nat.pair (i + 1) m ∈ z → i < p.1) ∧
          (i < p.1 → ∀ m, m ∈ x ↔ Nat.pair (i + 1) m ∈ z)) (by
    uarith [Primrec₂.natPair])
  obtain ⟨L, hL, hL'⟩ := exists_definable3 (N := N) (R := fun z _ i ↦ ∃ p : ℕ × ℕ,
    Nat.pair 0 (Nat.pair p.1 p.2) ∈ z ∧ p.1 ≤ i) (by uarith [Primrec₂.natPair])
  have he : EightModels.tspace U = ZFSet.sep (fun z ↦ (∃ x ∈ powersetIn N ZFSet.omega.{u},
      ∃ i ∈ ZFSet.omega.{u}, L z x i ∧ A z x i) ∧ ∀ i ∈ ZFSet.omega.{u},
        L z z i ∨ ∃ x ∈ U, A z x i) (powersetIn N ZFSet.omega) := by
    ext z
    rw [ZFSet.mem_sep]
    constructor
    · intro hz
      obtain ⟨-, l, n, rfl⟩ := ZFSet.mem_sep.mp hz
      have hc := hU.code_real l n
      have h₁ (i m) (h : Nat.pair (i + 1) m ∈ code l n) : i < l.length := by
        obtain ⟨x, h, -⟩ := pair_succ_mem_code.mp h
        exact (List.getElem?_eq_some_iff.mp h).1
      refine ⟨hsub hz, ⟨_, hsub hz, _, zfNat_mem_omega l.length, (hL' _ hc _ hc _).mpr
        ⟨(l.length, n), by simp, le_rfl⟩, (hA' _ hc _ hc _).mpr ⟨(l.length, n), fun a ↦
          pair_zero_mem_code, h₁, fun h ↦ (lt_irrefl _ h).elim⟩⟩, fun i hi ↦ ?_⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      by_cases hi : i < l.length
      · refine .inr ⟨_, l[i].prop, (hA' _ hc _ (hU.real _) _).mpr ⟨(l.length, n), fun a ↦
          pair_zero_mem_code, h₁, fun _ m ↦ by simp [hi]⟩⟩
      · exact .inl ((hL' _ hc _ hc _).mpr ⟨(l.length, n), by simp, not_lt.mp hi⟩)
    · rintro ⟨hz, ⟨x, hx, i, hi, -, h⟩, h'⟩
      obtain ⟨hzN, hzω⟩ := (mem_powersetIn hω).mp hz
      obtain ⟨hxN, hxω⟩ := (mem_powersetIn hω).mp hx
      obtain ⟨z, rfl⟩ := exists_natSet hzω
      obtain ⟨x, rfl⟩ := exists_natSet hxω
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨p, h₀, h₁, -⟩ := (hA' _ hzN _ hxN _).mp h
      obtain ⟨l, hl, n, rfl⟩ := (exists_tcode_iff (X := {x | natSet.{u} x ∈ U})).mpr
        ⟨p, h₀, h₁, fun j hj ↦ by
          rcases h' _ (zfNat_mem_omega j) with h | ⟨x, hx, h⟩
          · obtain ⟨q, h, hq⟩ := (hL' _ hzN _ hzN _).mp h
            obtain ⟨h, -⟩ := Nat.pair_eq_pair.mp ((h₀ _).mp h)
            omega
          · obtain ⟨hxN, hxω⟩ := (mem_powersetIn hω).mp (hU.sub hx)
            obtain ⟨x, rfl⟩ := exists_natSet hxω
            obtain ⟨q, h₀', -, h⟩ := (hA' _ hzN _ hxN _).mp h
            obtain ⟨h₂, -⟩ := Nat.pair_eq_pair.mp ((h₀ _).mp ((h₀' _).mpr rfl))
            exact (Set.ext (h (h₂ ▸ hj)) : x = {m | Nat.pair (j + 1) m ∈ z}) ▸ hx⟩
      refine ZFSet.mem_sep.mpr ⟨ZFSet.mem_powerset.mpr hzω, l.pmap Pt.mk hl, n, ?_⟩
      refine congrArg _ (congrArg (tcode · n) ?_)
      exact List.ext_getElem (by simp) fun i _ _ ↦ by simp
  rw [he]
  exact sep_mem_of_definable (by zfdef [hA, hL]) hP

/-! ### Tests -/

/-- The Borel tests of the model `N` on tuples of elements of `U` and natural numbers. -/
def Tests (N : Set ZFSet.{u}) [TransitiveModel N] (U : ZFSet.{u}) : Set (List (Pt U) → ℕ → Prop) :=
  {R | ∃ B ∈ borelIn N (tspace U), ∀ l n, natSet (code l n) ∈ B ↔ R l n}

/-- The sequences of elements of `U` in the model `N`. -/
def Seqs (N : Set ZFSet.{u}) [TransitiveModel N] (U : ZFSet.{u}) : Set (ℕ → Pt U) :=
  {d | ∃ D ∈ reals N, ∀ i, (d i).val = row D i}

/-- **The section property.** For each Borel test there is a sequence in `U` such that, whenever the
test is satisfied by a point outside the given tuple, it is satisfied by a member of the sequence
outside the tuple. -/
def SectionProperty (N : Set ZFSet.{u}) [TransitiveModel N] (U : ZFSet.{u}) : Prop :=
  ∀ R ∈ Tests N U, ∃ d ∈ Seqs N U, ∀ l n, ∀ y ∉ l, R (y :: l) n → ∃ i, d i ∉ l ∧ R (d i :: l) n

/-- **Localization.** The model `V` is contained in `N`. If a Borel test of `N` gives at each tuple
of elements of `U`, each parameter `k` and each number `j` at most one value, and if this value is
smaller than `b k j`, then there is a slalom of width `h` in `V` which contains almost all values at
each tuple and each parameter. -/
def Localizes (V N : Set ZFSet.{u}) [TransitiveModel N] (U : ZFSet.{u}) (b : ℕ → ℕ → ℕ)
    (h : ℕ → ℕ) : Prop :=
  ∀ R ∈ Tests N U, (∀ l k j v, R l (Nat.pair k (Nat.pair j v)) → v < b k j) →
    (∀ l k j v v', R l (Nat.pair k (Nat.pair j v)) → R l (Nat.pair k (Nat.pair j v')) → v = v') →
      ∃ S, Slim V ZFSet.omega h S ∧ ∀ l k, ∃ i, ∀ j ≥ i, ∀ v, R l (Nat.pair k (Nat.pair j v)) →
        ZFSet.pair (zfNat j) (zfNat v) ∈ S

variable {R S : List (Pt U) → ℕ → Prop}

/-- A Borel property of codes is a test. -/
theorem mem_tests_of_bo {α : Type*} [Primcodable α] (hU : IsSpace N U) {Q : Set ℕ → α → Prop}
    (h : Bo N (tspace U) Q) (a : α) (e : ∀ l n, Q (code l n) a ↔ R l n) : R ∈ Tests N U := by
  obtain ⟨B, hB, h⟩ := h.exists_borel hU.tspace a
  exact ⟨B, hB, fun l n ↦ (h _ (code_mem_tspace l n)).trans (e l n)⟩

/-- A test as a Borel property of codes. -/
theorem exists_bo (hU : IsSpace N U) (hR : R ∈ Tests N U) : ∃ Q : Set ℕ → ℕ → Prop,
    Bo N (tspace U) Q ∧ ∀ l n a, Q (code l n) a ↔ R l n :=
  let ⟨_, hB, h⟩ := hR
  ⟨_, .of_mem hU.tspace hB, fun l n _ ↦ h l n⟩

namespace Tests

theorem compl (hU : IsSpace N U) (hR : R ∈ Tests N U) : (fun l n ↦ ¬ R l n) ∈ Tests N U :=
  let ⟨_, hQ, h⟩ := exists_bo hU hR
  mem_tests_of_bo hU (hQ.not hU.tspace) 0 fun l n ↦ not_congr (h l n 0)

theorem inter (hU : IsSpace N U) (hR : R ∈ Tests N U) (hS : S ∈ Tests N U) :
    (fun l n ↦ R l n ∧ S l n) ∈ Tests N U :=
  let ⟨_, hQ, h⟩ := exists_bo hU hR
  let ⟨_, hQ', h'⟩ := exists_bo hU hS
  mem_tests_of_bo hU (hQ.and hU.tspace hQ') 0 fun l n ↦ and_congr (h l n 0) (h' l n 0)

theorem or (hU : IsSpace N U) (hR : R ∈ Tests N U) (hS : S ∈ Tests N U) :
    (fun l n ↦ R l n ∨ S l n) ∈ Tests N U :=
  let ⟨_, hQ, h⟩ := exists_bo hU hR
  let ⟨_, hQ', h'⟩ := exists_bo hU hS
  mem_tests_of_bo hU (hQ.or hU.tspace hQ') 0 fun l n ↦ or_congr (h l n 0) (h' l n 0)

theorem zero (hU : IsSpace N U) : (fun _ n ↦ n = 0) ∈ Tests N U := by
  have hT := hU.tspace
  refine mem_tests_of_bo hU (Q := fun z (_ : ℕ) ↦ ∃ k, Nat.pair 0 (Nat.pair k 0) ∈ z)
    (by borel hT [Primrec₂.natPair]) 0 fun l n ↦ ?_
  simp [Nat.pair_eq_pair, eq_comm]

theorem lt (hU : IsSpace N U) : (fun l _ ↦ ∃ x y t, l = x :: y :: t ∧ x < y) ∈ Tests N U := by
  have hT := hU.tspace
  refine mem_tests_of_bo hU (Q := fun z (_ : ℕ) ↦ ∃ p : ℕ × ℕ, Nat.pair 0 (Nat.pair (p.1 + 2) p.2) ∈
    z ∧ ∃ n, (∀ m, m < n → (Nat.pair 1 m ∈ z ↔ Nat.pair 2 m ∈ z)) ∧ Nat.pair 1 n ∉ z ∧
      Nat.pair 2 n ∈ z) (by borel hT [Primrec₂.natPair]) 0 fun l n ↦ ?_
  rcases l with _ | ⟨x, _ | ⟨y, t⟩⟩
  · simp [Nat.pair_eq_pair]
  · simp [Nat.pair_eq_pair]
  · have h₁ (m : ℕ) : Nat.pair 1 m ∈ code (x :: y :: t) n ↔ m ∈ x.val := by
      rw [show (1 : ℕ) = 0 + 1 from rfl, pair_succ_mem_code]
      simp
    have h₂ (m : ℕ) : Nat.pair 2 m ∈ code (x :: y :: t) n ↔ m ∈ y.val := by
      rw [show (2 : ℕ) = 1 + 1 from rfl, pair_succ_mem_code]
      simp
    simp only [h₁, h₂, pair_zero_mem_code, ← Pt.lt_iff]
    constructor
    · exact fun ⟨_, _, h⟩ ↦ ⟨x, y, t, rfl, h⟩
    · rintro ⟨x', y', t', h, h'⟩
      obtain ⟨rfl, k⟩ := List.cons.inj h
      obtain ⟨rfl, -⟩ := List.cons.inj k
      exact ⟨(t.length, n), by simp, h'⟩

/-- The number `m` belongs to the element with the name `s`; the pair `q` consists of the length of
the tuple and of the number, and `D` codes the sequence. -/
private def InLook (D z : Set ℕ) (a : (ℕ × ℕ) × (ℕ ⊕ ℕ) × ℕ) : Prop :=
  (∃ j, a.2.1 = Sum.inl j ∧ ((j < a.1.1 ∧ Nat.pair (j + 1) a.2.2 ∈ z) ∨
    (a.1.1 ≤ j ∧ Nat.pair 0 a.2.2 ∈ D))) ∨ ∃ j, a.2.1 = Sum.inr j ∧ Nat.pair j a.2.2 ∈ D

private theorem bo_inLook {Y : ZFSet.{u}} (hY : IsSpace N Y) {D : Set ℕ} (hD : D ∈ reals N) :
    Bo N Y (InLook D) := by
  have hDa := Bo.ar hY (ar_mem hD)
  unfold InLook
  borel hY [Primrec₂.natPair, hDa, Primrec.sumInl, Primrec.sumInr]

private theorem inLook_iff {D : Set ℕ} {d : ℕ → Pt U} (hd : ∀ i, (d i).val = row D i)
    (l : List (Pt U)) (n : ℕ) (s : ℕ ⊕ ℕ) (m : ℕ) :
    InLook D (code l n) ((l.length, n), s, m) ↔ m ∈ (look d l s).val := by
  have hd (i m : ℕ) : m ∈ (d i).val ↔ Nat.pair i m ∈ D := by rw [hd]; rfl
  rcases s with j | j
  · by_cases hj : j < l.length
    · simp [InLook, look, hj]
    · simp [InLook, look, hj, not_lt.mp hj, hd]
  · simp [InLook, look, hd]

/-- The code of the tuple of the elements with given names. -/
private def lookCode (f : ℕ × ℕ → ℕ) (p : ℕ × ℕ → List (ℕ ⊕ ℕ)) (D z : Set ℕ) : Set ℕ :=
  {k | ∃ q : ℕ × ℕ, Nat.pair 0 (Nat.pair q.1 q.2) ∈ z ∧
    (k = Nat.pair 0 (Nat.pair (p q).length (f q)) ∨ ∃ (i m : ℕ) (s : ℕ ⊕ ℕ), (p q)[i]? = some s ∧
      k = Nat.pair (i + 1) m ∧ InLook D z (q, s, m))}

private theorem bo_lookCode {Y : ZFSet.{u}} (hY : IsSpace N Y) {D : Set ℕ} (hD : D ∈ reals N)
    {f : ℕ × ℕ → ℕ} {p : ℕ × ℕ → List (ℕ ⊕ ℕ)} (hf : Primrec f) (hp : Primrec p) :
    Bo N Y fun z k ↦ k ∈ lookCode f p D z := by
  have h := bo_inLook hY hD
  simp only [lookCode, Set.mem_ofPred_eq]
  borel hY [Primrec₂.natPair, hf, hp, h]

private theorem lookCode_code {D : Set ℕ} {d : ℕ → Pt U} (hd : ∀ i, (d i).val = row D i)
    (f : ℕ × ℕ → ℕ) (p : ℕ × ℕ → List (ℕ ⊕ ℕ)) (l : List (Pt U)) (n : ℕ) :
    lookCode f p D (code l n) = code ((p (l.length, n)).map (look d l)) (f (l.length, n)) := by
  have hq {q : ℕ × ℕ} (h : Nat.pair 0 (Nat.pair q.1 q.2) ∈ code l n) : q = (l.length, n) := by
    obtain ⟨h₁, h₂⟩ := Nat.pair_eq_pair.mp (pair_zero_mem_code.mp h)
    exact Prod.ext h₁ h₂
  refine eq_code (fun a ↦ ⟨?_, fun h ↦ ⟨(l.length, n), by simp, .inl (by simp [h])⟩⟩) fun i m ↦ ?_
  · rintro ⟨q, h, h' | ⟨i, m, s, -, h', -⟩⟩
    · obtain rfl := hq h
      simpa using (Nat.pair_eq_pair.mp h').2
    · exact absurd (Nat.pair_eq_pair.mp h').1 (by omega)
  · rw [List.getElem?_map]
    constructor
    · rintro ⟨q, h, h' | ⟨i', m', s, hs, he, h'⟩⟩
      · exact absurd (Nat.pair_eq_pair.mp h').1 (by omega)
      · obtain rfl := hq h
        obtain ⟨h₃, rfl⟩ := Nat.pair_eq_pair.mp he
        obtain rfl : i = i' := by omega
        exact ⟨_, by rw [hs]; rfl, (inLook_iff hd l n s m).mp h'⟩
    · rintro ⟨x, hx, h⟩
      obtain ⟨s, hs, rfl⟩ := Option.map_eq_some_iff.mp hx
      exact ⟨(l.length, n), by simp, .inr ⟨i, m, s, hs, rfl, (inLook_iff hd l n s m).mpr h⟩⟩

/-- **Substitution.** The tuple can be replaced by a tuple of named elements. -/
theorem comap (hU : IsSpace N U) (hR : R ∈ Tests N U) {d : ℕ → Pt U} (hd : d ∈ Seqs N U)
    {f : ℕ × ℕ → ℕ} {p : ℕ × ℕ → List (ℕ ⊕ ℕ)} (hf : Primrec f) (hp : Primrec p) :
    (fun l n ↦ R ((p (l.length, n)).map (look d l)) (f (l.length, n))) ∈ Tests N U := by
  have hT := hU.tspace
  obtain ⟨D, hD, hd⟩ := hd
  obtain ⟨B, hB, h⟩ := hR
  obtain ⟨C, hC, h'⟩ := preimage_mem_borelIn hT hT (bo_lookCode hT hD hf hp) (fun z hz ↦ by
    obtain ⟨l, n, rfl⟩ := natSet_mem_tspace.mp hz
    exact lookCode_code hd f p l n ▸ code_mem_tspace _ _) hB
  exact ⟨C, hC, fun l n ↦ (h' _ (code_mem_tspace l n)).trans (by rw [lookCode_code hd, h])⟩

/-- A change of the number, which may depend on the length of the tuple. -/
theorem comapNat (hU : IsSpace N U) (hR : R ∈ Tests N U) {f : ℕ × ℕ → ℕ} (hf : Primrec f) :
    (fun l n ↦ R l (f (l.length, n))) ∈ Tests N U := by
  have hT := hU.tspace
  obtain ⟨B, hB, h⟩ := hR
  let F (z : Set ℕ) : Set ℕ := {k | (1 ≤ k.unpair.1 ∧ k ∈ z) ∨ ∃ q : ℕ × ℕ,
    Nat.pair 0 (Nat.pair q.1 q.2) ∈ z ∧ k = Nat.pair 0 (Nat.pair q.1 (f q))}
  have hF : Bo N (tspace U) fun z k ↦ k ∈ F z := by
    simp only [F, Set.mem_ofPred_eq]
    borel hT [Primrec₂.natPair, hf, Primrec.unpair]
  have hFc (l : List (Pt U)) (n : ℕ) : F (code l n) = code l (f (l.length, n)) := by
    refine eq_code (fun a ↦ ⟨?_, fun h ↦ .inr ⟨(l.length, n), by simp, by simp [h]⟩⟩) fun i m ↦ ?_
    · rintro (⟨h, -⟩ | ⟨q, h, h'⟩)
      · simp at h
      · obtain ⟨h₁, h₂⟩ := Nat.pair_eq_pair.mp (pair_zero_mem_code.mp h)
        obtain rfl : q = (l.length, n) := Prod.ext h₁ h₂
        exact (Nat.pair_eq_pair.mp h').2
    · simp [F, Nat.pair_eq_pair]
  obtain ⟨C, hC, h'⟩ := preimage_mem_borelIn hT hT hF (fun z hz ↦ by
    obtain ⟨l, n, rfl⟩ := natSet_mem_tspace.mp hz
    exact hFc l n ▸ code_mem_tspace _ _) hB
  exact ⟨C, hC, fun l n ↦ (h' _ (code_mem_tspace l n)).trans (by rw [hFc, h])⟩

/-- **Countable unions.** The members of a definable sequence of tests have a union. The relation
`P` gives the sequence in the model. -/
theorem iUnion (hU : IsSpace N U) {T : ℕ → List (Pt U) → ℕ → Prop} (hT : ∀ k, T k ∈ Tests N U)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 N P)
    (h : ∀ k l n, P (zfNat k) (natSet (code l n)) ↔ T k l n) :
    (fun l n ↦ ∃ k, T k l n) ∈ Tests N U := by
  have hS := hU.tspace
  have hB : Bo N (tspace U) fun z (k : ℕ) ↦ P (zfNat k) (natSet z) := by
    refine .of_definable hS hP (fun _ _ _ ↦ Iff.rfl) fun k ↦ ?_
    obtain ⟨B, hB, h'⟩ := hT k
    refine ⟨B, hB, fun z hz ↦ ?_⟩
    obtain ⟨l, n, rfl⟩ := natSet_mem_tspace.mp hz
    exact (h' l n).trans (h k l n).symm
  exact mem_tests_of_bo hU (Q := fun z (_ : ℕ) ↦ ∃ k : ℕ, P (zfNat k) (natSet z))
    (by borel hS [hB]) 0 fun l n ↦ exists_congr fun k ↦ h k l n

theorem proj (hU : IsSpace N U) (hR : R ∈ Tests N U) :
    (fun l n ↦ ∃ m, R l (Nat.pair n m)) ∈ Tests N U := by
  have hS := hU.tspace
  have hω := omega_mem (M := N)
  have hSm := hS.mem
  have hT (m : ℕ) := comapNat hU hR (f := fun q ↦ Nat.pair q.2 m)
    (Primrec₂.natPair.comp .snd (.const m))
  obtain ⟨B, hB, h⟩ := hR
  have hBm := (mem_of_mem_borelIn hSm hB).1
  obtain ⟨J, hJ, hJ'⟩ := exists_definable3 (N := N) (R := fun z w m ↦ (∀ k, 1 ≤ k.unpair.1 →
    (k ∈ w ↔ k ∈ z)) ∧ ∀ q : ℕ × ℕ, Nat.pair 0 (Nat.pair q.1 q.2) ∈ z →
      ∀ a, Nat.pair 0 a ∈ w ↔ a = Nat.pair q.1 (Nat.pair q.2 m)) (by
    uarith [Primrec₂.natPair, Primrec.unpair])
  refine iUnion hU hT (P := fun m z ↦ ∃ w ∈ B, J z w m) (by zfdef [hJ]) fun m l n ↦ ?_
  rw [← h]
  constructor
  · rintro ⟨w, hw, hJw⟩
    obtain ⟨l', n', rfl⟩ := (ZFSet.mem_sep.mp ((mem_of_mem_borelIn hSm hB).2 hw)).2
    obtain ⟨h₁, h₂⟩ := (hJ' _ (hU.code_real l n) _ (hU.code_real l' n') m).mp hJw
    rwa [show code l' n' = code l (Nat.pair n m) from eq_code (h₂ (l.length, n) (by simp))
      fun i a ↦ (h₁ _ (by simp)).trans (by simp)] at hw
  · refine fun hw ↦ ⟨_, hw, (hJ' _ (hU.code_real l n) _ (hU.code_real l _) m).mpr
      ⟨fun k hk ↦ ?_, fun q hq a ↦ ?_⟩⟩
    · rw [← Nat.pair_unpair k]
      obtain ⟨i, hi⟩ : ∃ i, k.unpair.1 = i + 1 := ⟨k.unpair.1 - 1, by omega⟩
      rw [hi]
      simp
    · simp only [pair_zero_mem_code, Nat.pair_eq_pair] at hq
      simp [hq.1, hq.2]

/-- Quantifiers over tuples of a given length. -/
theorem exLength (hU : IsSpace N U) (hs : SectionProperty N U) (hR : R ∈ Tests N U) (k : ℕ) :
    (fun l n ↦ ∃ z : List (Pt U), z.length = k ∧ R (z ++ l) n) ∈ Tests N U := by
  induction k with
  | zero => simpa using hR
  | succ k ih =>
    obtain ⟨d, hd, hsd⟩ := hs _ ih
    have hr : Primrec fun q : ℕ × ℕ ↦ ((List.range q.1).map Sum.inl : List (ℕ ⊕ ℕ)) :=
      Primrec.list_map (Primrec.list_range.comp .fst) (Primrec.sumInl.comp .snd)
    have hu := Primrec.fst.comp (Primrec.unpair.comp (Primrec.snd (α := ℕ) (β := ℕ)))
    have hu' := Primrec.snd.comp (Primrec.unpair.comp (Primrec.snd (α := ℕ) (β := ℕ)))
    have h₁ := proj hU (comap hU ih hd (f := fun q ↦ q.2.unpair.1)
      (p := fun q ↦ Sum.inr q.2.unpair.2 :: (List.range q.1).map Sum.inl) hu
      (Primrec.list_cons.comp (Primrec.sumInr.comp hu') hr))
    have h₂ := proj hU (comap hU ih hd (f := fun q ↦ q.2.unpair.1)
      (p := fun q ↦ Sum.inl q.2.unpair.2 :: (List.range q.1).map Sum.inl) hu
      (Primrec.list_cons.comp (Primrec.sumInl.comp hu') hr))
    have hl (l : List (Pt U)) : ((List.range l.length).map Sum.inl).map (look d l) = l :=
      List.ext_getElem (by simp) fun i h hi ↦ by simp [look, hi]
    convert or hU h₁ h₂ using 3 with l n
    simp only [Nat.unpair_pair, List.map_cons, hl]
    constructor
    · rintro ⟨z, hz, h⟩
      obtain ⟨z, y, rfl⟩ : ∃ z' y, z = z' ++ [y] :=
        ⟨_, _, (List.dropLast_append_getLast (List.ne_nil_of_length_eq_add_one hz)).symm⟩
      have h' : ∃ z' : List (Pt U), z'.length = k ∧ R (z' ++ y :: l) n :=
        ⟨z, by simpa using hz, by simpa using h⟩
      by_cases hy : y ∈ l
      · obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem hy
        exact .inr ⟨i, by simpa [look, hi] using h'⟩
      · obtain ⟨i, -, h⟩ := hsd l n y hy h'
        exact .inl ⟨i, by simpa [look] using h⟩
    · rintro (⟨i, z, hz, h⟩ | ⟨i, z, hz, h⟩) <;>
        exact ⟨z ++ [_], by simp [hz], by simpa using h⟩

/-- Quantifiers over tuples. The number of the test contains the length. -/
theorem tuple (hU : IsSpace N U) (hs : SectionProperty N U) (hR : R ∈ Tests N U) :
    (fun l n ↦ ∃ z : List (Pt U), R (z ++ l) (Nat.pair z.length n)) ∈ Tests N U := by
  have hS := hU.tspace
  have hSm := hS.mem
  have hT (k : ℕ) := comapNat hU (exLength hU hs hR k) (f := fun q ↦ Nat.pair k q.2)
    (Primrec₂.natPair.comp (.const k) .snd)
  obtain ⟨B, hB, h⟩ := hR
  have hBm := (mem_of_mem_borelIn hSm hB).1
  obtain ⟨J, hJ, hJ'⟩ := exists_definable3 (N := N) (R := fun z w k ↦ ∀ q : ℕ × ℕ,
    Nat.pair 0 (Nat.pair q.1 q.2) ∈ z →
      Nat.pair 0 (Nat.pair (k + q.1) (Nat.pair k q.2)) ∈ w ∧
        ∀ i m, Nat.pair (i + k + 1) m ∈ w ↔ Nat.pair (i + 1) m ∈ z) (by
    uarith [Primrec₂.natPair])
  convert iUnion hU hT (P := fun k z ↦ ∃ w ∈ B, J z w k) (by zfdef [hJ]) fun k l n ↦ ?_
    using 3 with l n
  · exact ⟨fun ⟨z, h⟩ ↦ ⟨_, z, rfl, h⟩, fun ⟨_, z, h, h'⟩ ↦ ⟨z, h ▸ h'⟩⟩
  constructor
  · rintro ⟨w, hw, hJw⟩
    obtain ⟨l', n', rfl⟩ := (ZFSet.mem_sep.mp ((mem_of_mem_borelIn hSm hB).2 hw)).2
    obtain ⟨h₁, h₂⟩ := (hJ' _ (hU.code_real l n) _ (hU.code_real l' n') k).mp hJw (l.length, n)
      (by simp)
    simp only [pair_zero_mem_code, Nat.pair_eq_pair] at h₁
    obtain ⟨h₁, rfl⟩ := h₁
    have he : l'.drop k = l := by
      refine List.ext_getElem (by simp; omega) fun i hi hi' ↦ Pt.ext (Set.ext fun m ↦ ?_)
      have := h₂ i m
      have hi₂ : i + k < l'.length := by omega
      simp only [pair_succ_mem_code, List.getElem?_eq_getElem hi₂, List.getElem?_eq_getElem hi',
        Option.some.injEq, exists_eq_left'] at this
      simpa [add_comm k i] using this
    refine ⟨l'.take k, by simp; omega, ?_⟩
    rw [← he, List.take_append_drop]
    exact (h _ _).mp hw
  · rintro ⟨z, rfl, hz⟩
    refine ⟨_, (h _ _).mpr hz, (hJ' _ (hU.code_real l n) _ (hU.code_real _ _) _).mpr
      fun q hq ↦ ?_⟩
    simp only [pair_zero_mem_code, Nat.pair_eq_pair] at hq
    refine ⟨by simp [hq.1, hq.2], fun i m ↦ ?_⟩
    simp only [pair_succ_mem_code]
    rw [List.getElem?_append_right (by omega), Nat.add_sub_cancel]

end Tests

/-- **The Borel tests of a model have all closure properties of a class of tests**, if the set of
points has the section property. -/
theorem testClass (hU : IsSpace N U) (hs : SectionProperty N U) :
    TestClass (Tests N U) (Seqs N U) where
  zero := Tests.zero hU
  compl := Tests.compl hU
  inter := Tests.inter hU
  proj := Tests.proj hU
  comap h hd hf hp := Tests.comap hU h hd hf hp
  lt := Tests.lt hU
  tuple := Tests.tuple hU hs
  sect hR := hs _ hR

end TopologyByExample.Forcing.EightModels
