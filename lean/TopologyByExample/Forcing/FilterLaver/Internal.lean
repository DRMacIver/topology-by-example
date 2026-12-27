/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.Theorems.SequentialFamilies.Principle
import TopologyByExample.Forcing.Principles.Coding
import TopologyByExample.Forcing.Principles.Sentences

/-!
# The filling principle for sequential families in a transitive model

We state for a transitive model of ZFC that every sequential family of `ℵ₁` sets of natural numbers
has an infinite pseudo-intersection, we express this by a closed sentence of set theory, and we
show that in the universe of all sets the statement has its usual meaning. Sequences of sets of
natural numbers are given by sets of pairs: the number `n` belongs to the set at `a` if `(a, n)`
belongs to the set of pairs.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The set of the numbers with the property `P` meets every set `v a`, where `a ∈ o`, in an
infinite set. -/
def PositiveOn (o v : ZFSet.{u}) (P : ZFSet.{u} → Prop) : Prop :=
  ∀ a ∈ o, ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ P n ∧ ZFSet.pair a n ∈ v

/-- In the model `M` the family `v` of sets of natural numbers, indexed by `o`, is sequential. -/
structure IsSequentialIn (M : Set ZFSet.{u}) (o v : ZFSet.{u}) : Prop where
  univ : PositiveOn o v fun _ ↦ True
  split : ∀ A ∈ M, ∀ Y ∈ M, PositiveOn o v (· ∈ A) →
    PositiveOn o v (fun n ↦ n ∈ A ∧ n ∈ Y) ∨ PositiveOn o v fun n ↦ n ∈ A ∧ n ∉ Y
  decreasing : ∀ A ∈ M,
    (∀ i ∈ ZFSet.omega, ∀ j ∈ i, ∀ n ∈ ZFSet.omega, ZFSet.pair i n ∈ A → ZFSet.pair j n ∈ A) →
    (∀ i ∈ ZFSet.omega, PositiveOn o v fun n ↦ ZFSet.pair i n ∈ A) →
    ∃ B ∈ M, PositiveOn o v (· ∈ B) ∧
      ∀ i ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → n ∈ B → ZFSet.pair i n ∈ A
  sequences : ∀ B ∈ M, PositiveOn o v (· ∈ B) → ∃ E ∈ M,
    (∀ i ∈ ZFSet.omega, (∀ n ∈ ZFSet.omega, ZFSet.pair i n ∈ E → n ∈ B) ∧
      ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ ZFSet.pair i n ∈ E) ∧
    ∀ C ∈ M, (∀ n ∈ ZFSet.omega, n ∈ C → n ∈ B) →
      (∀ i ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
        k ∈ n ∧ n ∈ C ∧ ZFSet.pair i n ∈ E) → PositiveOn o v (· ∈ C)

/-- In the model `M` the family `v`, indexed by `o`, has an infinite pseudo-intersection. -/
def IsFilledIn (M : Set ZFSet.{u}) (o v : ZFSet.{u}) : Prop :=
  ∃ B ∈ M, (∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ n ∈ B) ∧
    ∀ a ∈ o, ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → n ∈ B → ZFSet.pair a n ∈ v

/-- In the model `M` every sequential family of `ℵ₁` sets of natural numbers has an infinite
pseudo-intersection. -/
def SequentialFamiliesFilledIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ v ∈ M, IsSequentialIn M (aleph1In M) v → IsFilledIn M (aleph1In M) v

/-- A property implied by a positive one is positive. -/
theorem PositiveOn.mono {o v : ZFSet.{u}} {P Q : ZFSet.{u} → Prop} (h : PositiveOn o v P)
    (hPQ : ∀ n ∈ ZFSet.omega.{u}, P n → Q n) : PositiveOn o v Q := fun a ha k hk ↦
  let ⟨n, hn, hkn, hP, hv⟩ := h a ha k hk
  ⟨n, hn, hkn, hPQ n hn hP, hv⟩

section Syntax

open PureDelta0

/-- For each `a ∈ o`, arbitrarily large numbers with the property `P` belong to the row `a` of `v`.
-/
def MeetsAllRows (w o v : ZFSet.{u}) (P : ZFSet.{u} → Prop) : Prop :=
  ∀ a ∈ o, ∀ k ∈ w, ∃ n ∈ w, k ∈ n ∧ P n ∧ ZFSet.pair a n ∈ v

/-- The rows of `v` are infinite, and the sets which meet all rows in infinite sets satisfy the
partition, pseudo-intersection and selection conditions, with quantifiers over `T`. -/
def IsSequentialAt (T : Set ZFSet.{u}) (w o v : ZFSet.{u}) : Prop :=
  (MeetsAllRows w o v fun n ↦ n = n) ∧
  (∀ A ∈ T, ∀ Y ∈ T, MeetsAllRows w o v (· ∈ A) →
    MeetsAllRows w o v (fun n ↦ n ∈ A ∧ n ∈ Y) ∨ MeetsAllRows w o v fun n ↦ n ∈ A ∧ n ∉ Y) ∧
  (∀ A ∈ T, (∀ i ∈ w, ∀ j ∈ i, ∀ n ∈ w, ZFSet.pair i n ∈ A → ZFSet.pair j n ∈ A) →
    (∀ i ∈ w, MeetsAllRows w o v fun n ↦ ZFSet.pair i n ∈ A) →
    ∃ B ∈ T, MeetsAllRows w o v (· ∈ B) ∧
      ∀ i ∈ w, ∃ k ∈ w, ∀ n ∈ w, k ∈ n → n ∈ B → ZFSet.pair i n ∈ A) ∧
  ∀ B ∈ T, MeetsAllRows w o v (· ∈ B) → ∃ E ∈ T,
    (∀ i ∈ w, (∀ n ∈ w, ZFSet.pair i n ∈ E → n ∈ B) ∧
      ∀ k ∈ w, ∃ n ∈ w, k ∈ n ∧ ZFSet.pair i n ∈ E) ∧
    ∀ C ∈ T, (∀ n ∈ w, n ∈ C → n ∈ B) →
      (∀ i ∈ w, ∀ k ∈ w, ∃ n ∈ w, k ∈ n ∧ n ∈ C ∧ ZFSet.pair i n ∈ E) → MeetsAllRows w o v (· ∈ C)

private theorem meetsAllRows_mem (w o v A : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ MeetsAllRows (ρ w) (ρ o) (ρ v) (· ∈ ρ A)) :=
  ball o (ball (w + 1) (bex (w + 2) ((mem 1 0).and ((mem 0 (A + 3)).and (pair_mem 2 0 (v + 3))))))

private theorem meetsAllRows_true (w o v : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ MeetsAllRows (ρ w) (ρ o) (ρ v) fun n ↦ n = n) :=
  ball o (ball (w + 1) (bex (w + 2) ((mem 1 0).and ((eq 0 0).and (pair_mem 2 0 (v + 3))))))

private theorem meetsAllRows_inter (w o v A Y : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      MeetsAllRows (ρ w) (ρ o) (ρ v) fun n ↦ n ∈ ρ A ∧ n ∈ ρ Y) :=
  ball o (ball (w + 1) (bex (w + 2) ((mem 1 0).and (((mem 0 (A + 3)).and (mem 0 (Y + 3))).and
    (pair_mem 2 0 (v + 3))))))

private theorem meetsAllRows_sdiff (w o v A Y : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      MeetsAllRows (ρ w) (ρ o) (ρ v) fun n ↦ n ∈ ρ A ∧ n ∉ ρ Y) :=
  ball o (ball (w + 1) (bex (w + 2) ((mem 1 0).and
    (((mem 0 (A + 3)).and (mem 0 (Y + 3)).not).and (pair_mem 2 0 (v + 3))))))

theorem meetsAllRows_pair (w o v i A : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      MeetsAllRows (ρ w) (ρ o) (ρ v) fun n ↦ ZFSet.pair (ρ i) n ∈ ρ A) :=
  ball o (ball (w + 1) (bex (w + 2) ((mem 1 0).and
    ((pair_mem (i + 3) 0 (A + 3)).and (pair_mem 2 0 (v + 3))))))

theorem isSequentialAt_def (w o v : ℕ) :
    PureFormula (fun (T : Set ZFSet.{u}) ρ ↦ IsSequentialAt T (ρ w) (ρ o) (ρ v)) :=
  (meetsAllRows_true w o v).toPureFormula.and
    ((PureFormula.all (.all ((meetsAllRows_mem (w + 2) (o + 2) (v + 2) 1).imp
      ((meetsAllRows_inter (w + 2) (o + 2) (v + 2) 1 0).or
        (meetsAllRows_sdiff (w + 2) (o + 2) (v + 2) 1 0))).toPureFormula)).and
    ((PureFormula.all ((ball (w + 1) (ball 0 (ball (w + 3)
        ((pair_mem 2 0 3).imp (pair_mem 1 0 3))))).toPureFormula.imp
      ((ball (w + 1) (meetsAllRows_pair (w + 2) (o + 2) (v + 2) 0 1)).toPureFormula.imp
        (.ex ((meetsAllRows_mem (w + 2) (o + 2) (v + 2) 0).and
          (ball (w + 2) (bex (w + 3) (ball (w + 4) ((mem 1 0).imp ((mem 0 3).imp
            (pair_mem 2 0 4))))))).toPureFormula)))).and
    (PureFormula.all ((meetsAllRows_mem (w + 1) (o + 1) (v + 1) 0).toPureFormula.imp
      (.ex ((ball (w + 2) ((ball (w + 3) ((pair_mem 1 0 2).imp (mem 0 3))).and
          (ball (w + 3) (bex (w + 4) ((mem 1 0).and (pair_mem 2 0 3)))))).toPureFormula.and
        (.all ((ball (w + 3) ((mem 0 1).imp (mem 0 3))).imp
          ((ball (w + 3) (ball (w + 4) (bex (w + 5) ((mem 1 0).and ((mem 0 3).and
            (pair_mem 2 0 4)))))).imp
              (meetsAllRows_mem (w + 3) (o + 3) (v + 3) 0))).toPureFormula)))))))

private def FillAt (T : Set ZFSet.{u}) (w o v : ZFSet.{u}) : Prop :=
  ∃ B ∈ T, (∀ k ∈ w, ∃ n ∈ w, k ∈ n ∧ n ∈ B) ∧
    ∀ a ∈ o, ∃ k ∈ w, ∀ n ∈ w, k ∈ n → n ∈ B → ZFSet.pair a n ∈ v

private theorem fillAt_def (w o v : ℕ) :
    PureFormula (fun (T : Set ZFSet.{u}) ρ ↦ FillAt T (ρ w) (ρ o) (ρ v)) :=
  .ex ((ball (w + 1) (bex (w + 2) ((mem 1 0).and (mem 0 2)))).and
    (ball (o + 1) (bex (w + 2) (ball (w + 3) ((mem 1 0).imp ((mem 0 3).imp
      (pair_mem 2 0 (v + 4)))))))).toPureFormula

private def Statement (T : Set ZFSet.{u}) (_ o _ w : ZFSet.{u}) : Prop :=
  ∀ v ∈ T, IsSequentialAt T w o v → FillAt T w o v

private theorem statement_def : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    Statement T (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
  .all ((isSequentialAt_def 4 2 0).imp (fillAt_def 4 2 0))

theorem isSequentialAt_iff {T : Set ZFSet.{u}} {o v : ZFSet.{u}} :
    IsSequentialAt T ZFSet.omega o v ↔ IsSequentialIn T o v := by
  have h : (MeetsAllRows ZFSet.omega o v fun n ↦ n = n) ↔ PositiveOn o v fun _ ↦ True := by
    simp only [MeetsAllRows, PositiveOn]
  exact ⟨fun ⟨h1, h2, h3, h4⟩ ↦ ⟨h.mp h1, h2, h3, h4⟩,
    fun ⟨h1, h2, h3, h4⟩ ↦ ⟨h.mpr h1, h2, h3, h4⟩⟩

/-- A closed sentence says in every transitive model that sequential families have infinite
pseudo-intersections. -/
theorem SequentialFamiliesFilledIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M],
      Satisfies M φ ↔ SequentialFamiliesFilledIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph2 statement_def
  exact ⟨φ, h, fun M _ ↦ (hφ M).trans (forall₂_congr fun _ _ ↦ imp_congr_left isSequentialAt_iff)⟩

end Syntax

section Universe

open Set UniverseCode

private noncomputable abbrev W : UniverseCode OmegaOne (aleph1In (univ : Set ZFSet.{0})) :=
  UniverseCode.ord aleph1In_univ

private noncomputable abbrev V := (univ : Set ZFSet.{0})

private theorem positive_iff {v : ZFSet.{0}} {P : ZFSet.{0} → Prop} :
    PositiveOn (aleph1In V) v P ↔ IsPositive (W.rel nat v) {n | P (nat.enc n)} :=
  W.all_iff.trans (forall_congr' fun _ ↦ nat_often_iff)

private theorem subset_iff {P Q : ZFSet.{0} → Prop} :
    (∀ n ∈ ZFSet.omega, P n → Q n) ↔ {n : ℕ | P (nat.enc n)} ⊆ {n | Q (nat.enc n)} :=
  nat.all_iff

private theorem antitone_iff {A : ZFSet.{0}} :
    (∀ i ∈ ZFSet.omega, ∀ j ∈ i, ∀ n ∈ ZFSet.omega,
      ZFSet.pair i n ∈ A → ZFSet.pair j n ∈ A) ↔ Antitone (nat.rel nat A) :=
  (nat.all_iff.trans (forall_congr' fun _ ↦ all_mem_nat.trans
    (forall₂_congr fun _ _ ↦ subset_iff))).trans
      ⟨fun h ↦ antitone_iff_forall_lt.mpr fun j i hji ↦ h i j hji, fun h _ _ hj ↦ h hj.le⟩

private theorem sequential_iff {v : ZFSet.{0}} :
    IsSequentialIn V (aleph1In V) v ↔ IsSequentialFamily (W.rel nat v) := by
  have h1 : (PositiveOn (aleph1In V) v fun _ ↦ True) ↔ IsPositive (W.rel nat v) univ :=
    positive_iff
  have h2 := nat.all_preim_iff (P := fun A ↦ ∀ Y ∈ V, PositiveOn (aleph1In V) v (· ∈ A) →
    PositiveOn (aleph1In V) v (fun n ↦ n ∈ A ∧ n ∈ Y) ∨
      PositiveOn (aleph1In V) v fun n ↦ n ∈ A ∧ n ∉ Y)
    (Q := fun A ↦ ∀ Y, IsPositive (W.rel nat v) A →
      IsPositive (W.rel nat v) (A ∩ Y) ∨ IsPositive (W.rel nat v) (A \ Y)) fun A ↦
    nat.all_preim_iff fun Y ↦ imp_congr positive_iff (or_congr positive_iff positive_iff)
  have h3 := nat.all_rel_iff nat (P := fun A ↦ (∀ i ∈ ZFSet.omega, ∀ j ∈ i, ∀ n ∈ ZFSet.omega,
      ZFSet.pair i n ∈ A → ZFSet.pair j n ∈ A) →
    (∀ i ∈ ZFSet.omega, PositiveOn (aleph1In V) v fun n ↦ ZFSet.pair i n ∈ A) →
    ∃ B ∈ V, PositiveOn (aleph1In V) v (· ∈ B) ∧ ∀ i ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega,
      ∀ n ∈ ZFSet.omega, k ∈ n → n ∈ B → ZFSet.pair i n ∈ A)
    (Q := fun A ↦ Antitone A → (∀ n, IsPositive (W.rel nat v) (A n)) →
      ∃ B, IsPositive (W.rel nat v) B ∧ ∀ n, (B \ A n).Finite) fun A ↦
    imp_congr antitone_iff (imp_congr (nat.all_iff.trans (forall_congr' fun _ ↦ positive_iff))
      (nat.ex_preim_iff fun B ↦ and_congr positive_iff
        (nat.all_iff.trans (forall_congr' fun _ ↦ nat_almost_imp_iff))))
  have h4 := nat.all_preim_iff (P := fun B ↦ PositiveOn (aleph1In V) v (· ∈ B) → ∃ E ∈ V,
      (∀ i ∈ ZFSet.omega, (∀ n ∈ ZFSet.omega, ZFSet.pair i n ∈ E → n ∈ B) ∧
        ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ ZFSet.pair i n ∈ E) ∧
      ∀ C ∈ V, (∀ n ∈ ZFSet.omega, n ∈ C → n ∈ B) →
        (∀ i ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
          k ∈ n ∧ n ∈ C ∧ ZFSet.pair i n ∈ E) → PositiveOn (aleph1In V) v (· ∈ C))
    (Q := fun B ↦ IsPositive (W.rel nat v) B → ∃ E : ℕ → Set ℕ,
      (∀ i, E i ⊆ B ∧ (E i).Infinite) ∧
        ∀ C ⊆ B, (∀ i, (C ∩ E i).Infinite) → IsPositive (W.rel nat v) C) fun B ↦
    imp_congr positive_iff (nat.ex_rel_iff nat fun E ↦ and_congr
      (nat.all_iff.trans (forall_congr' fun _ ↦ and_congr subset_iff nat_often_iff))
      (nat.all_preim_iff fun C ↦ imp_congr subset_iff (imp_congr
        (nat.all_iff.trans (forall_congr' fun _ ↦ nat_often_iff)) positive_iff)))
  exact ⟨fun ⟨a, b, c, d⟩ ↦ ⟨h1.mp a, h2.mp b, h3.mp c, h4.mp d⟩,
    fun ⟨a, b, c, d⟩ ↦ ⟨h1.mpr a, h2.mpr b, h3.mpr c, h4.mpr d⟩⟩

/-- In the universe of all sets the internal statement says that sequential families have infinite
pseudo-intersections. -/
theorem SequentialFamiliesFilledIn.univ_iff :
    SequentialFamiliesFilledIn (Set.univ : Set ZFSet.{0}) ↔ SequentialFamiliesFilled :=
  W.all_rel_iff nat fun _ ↦ imp_congr sequential_iff (nat.ex_preim_iff fun _ ↦
    and_congr nat_often_iff (W.all_iff.trans (forall_congr' fun _ ↦ nat_almost_imp_iff)))

/-- If a countable transitive model of ZFC satisfies the internal statement, then the filling
principle is consistent with ZFC. -/
noncomputable def consistentWithZFCSequentialFamiliesFilled
    (h : ∃ M : CTM.{0}, SequentialFamiliesFilledIn M.carrier) :
    ConsistentWithZFC SequentialFamiliesFilled where
  sentence := SequentialFamiliesFilledIn.exists_sentence.choose
  isSentence := SequentialFamiliesFilledIn.exists_sentence.choose_spec.1
  faithful := (SequentialFamiliesFilledIn.exists_sentence.choose_spec.2 _).trans
    SequentialFamiliesFilledIn.univ_iff
  model := h.imp fun M ↦ (SequentialFamiliesFilledIn.exists_sentence.choose_spec.2 M.carrier).mpr

end Universe

end TopologyByExample.Forcing
