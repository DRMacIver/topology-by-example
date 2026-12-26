/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.FarRelationIn
public import TopologyByExample.Forcing.CompactPoints.Principle
import TopologyByExample.Forcing.InternalForms.Alephs
import TopologyByExample.Forcing.InternalForms.Codes

/-!
# Sequentially compact families of ultrafilters in a transitive model

We state for a transitive model of ZFC that a sequentially compact family of ultrafilters gives all
points of the compact space described by a relation of being far, unless this relation has a free
sequence of length `ω₁`. We express this by a closed sentence of set theory, and we show that in the
universe of all sets the statement has its usual meaning. A family of ultrafilters is given by the
set of all pairs of an index and a member of the ultrafilter with this index. A sequence of indices
is given by a set of pairs of natural numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The members of `p` with the property `U` form an ultrafilter of subsets of `w`. -/
@[expose] def IsUltraOn (w p : ZFSet.{u}) (U : ZFSet.{u} → Prop) : Prop :=
  (∀ A ∈ p, ∀ B ∈ p, A ⊆ B → U A → U B) ∧
    (∀ A ∈ p, ∀ B ∈ p, ∀ C ∈ p, (∀ n ∈ w, n ∈ C ↔ n ∈ A ∧ n ∈ B) → U A → U B → U C) ∧
    ∀ A ∈ p, ∀ B ∈ p, (∀ n ∈ w, n ∈ B ↔ n ∉ A) → (U B ↔ ¬ U A)

/-- The ultrafilters given by `F` contain ultrafilters for all natural numbers, and for each
sequence of indices, given by a set `s` of pairs, some subsequence of the points converges to a
point of the family. -/
@[expose] def IsSeqCompactFamilyOn (T : Set ZFSet.{u}) (w p R F : ZFSet.{u}) : Prop :=
  (∀ n ∈ w, ∃ x ∈ p, ∀ A ∈ p, ∀ B ∈ p, ZFSet.pair A B ∈ R → n ∈ A → ZFSet.pair x B ∉ F) ∧
    ∀ s ∈ T, ∃ b ∈ p, (∀ k ∈ w, ∃ n ∈ b, k ∈ n) ∧ ∃ x ∈ p, ∀ A ∈ p, ∀ B ∈ p,
      ZFSet.pair A B ∈ R → ZFSet.pair x A ∈ F → ∃ k ∈ w, ∀ n ∈ b, k ∈ n →
        ∀ t ∈ p, (∀ m ∈ w, m ∈ t ↔ ZFSet.pair n m ∈ s) → ZFSet.pair t B ∉ F

/-- The ultrafilter `z` gives the same point as some ultrafilter of the family `F`. -/
@[expose] def IsPointOn (p R F z : ZFSet.{u}) : Prop :=
  ∃ x ∈ p, ∀ A ∈ p, ∀ B ∈ p, ZFSet.pair A B ∈ R → A ∈ z → ZFSet.pair x B ∉ F

/-- In the model `M` each sequentially compact family of ultrafilters gives all points, unless the
relation has a free sequence of length `ω₁`. -/
@[expose] def SeqCompactPointsFullIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ R ∈ M, IsFarOn ZFSet.omega (powersetIn M ZFSet.omega) R → ∀ F ∈ M,
    (∀ x ∈ powersetIn M ZFSet.omega,
      IsUltraOn ZFSet.omega (powersetIn M ZFSet.omega) fun A ↦ ZFSet.pair x A ∈ F) →
    IsSeqCompactFamilyOn M ZFSet.omega (powersetIn M ZFSet.omega) R F → ∀ z ∈ M,
      IsUltraOn ZFSet.omega (powersetIn M ZFSet.omega) (· ∈ z) →
        IsPointOn (powersetIn M ZFSet.omega) R F z ∨ ∃ A ∈ M, ∃ B ∈ M,
          IsFreeSequenceOn M (aleph1In M) (powersetIn M ZFSet.omega) ZFSet.omega R A B

section Syntax

open PureDelta0

private theorem isUltraOn_family_def (w p x F : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsUltraOn (ρ w) (ρ p) fun A ↦ ZFSet.pair (ρ x) A ∈ ρ F) :=
  (ball p (ball (p + 1) ((subset 1 0).imp
    ((pair_mem (x + 2) 1 (F + 2)).imp (pair_mem (x + 2) 0 (F + 2)))))).and
  ((ball p (ball (p + 1) (ball (p + 2) ((ball (w + 3) ((mem 0 1).iff
    ((mem 0 3).and (mem 0 2)))).imp ((pair_mem (x + 3) 2 (F + 3)).imp
      ((pair_mem (x + 3) 1 (F + 3)).imp (pair_mem (x + 3) 0 (F + 3)))))))).and
  (ball p (ball (p + 1) ((ball (w + 2) ((mem 0 1).iff (mem 0 2).not)).imp
    ((pair_mem (x + 2) 0 (F + 2)).iff (pair_mem (x + 2) 1 (F + 2)).not)))))

private theorem isUltraOn_set_def (w p z : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsUltraOn (ρ w) (ρ p) (· ∈ ρ z)) :=
  (ball p (ball (p + 1) ((subset 1 0).imp ((mem 1 (z + 2)).imp (mem 0 (z + 2)))))).and
  ((ball p (ball (p + 1) (ball (p + 2) ((ball (w + 3) ((mem 0 1).iff
    ((mem 0 3).and (mem 0 2)))).imp ((mem 2 (z + 3)).imp ((mem 1 (z + 3)).imp
      (mem 0 (z + 3)))))))).and
  (ball p (ball (p + 1) ((ball (w + 2) ((mem 0 1).iff (mem 0 2).not)).imp
    ((mem 0 (z + 2)).iff (mem 1 (z + 2)).not)))))

private theorem isSeqCompactFamilyOn_def (w p R F : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      IsSeqCompactFamilyOn T (ρ w) (ρ p) (ρ R) (ρ F)) :=
  (ball w (bex (p + 1) (ball (p + 2) (ball (p + 3) ((pair_mem 1 0 (R + 4)).imp
    ((mem 3 1).imp (pair_mem 2 0 (F + 4)).not)))))).toPureFormula.and
  (.all (bex (p + 1) ((ball (w + 2) (bex 1 (mem 1 0))).and (bex (p + 2) (ball (p + 3)
    (ball (p + 4) ((pair_mem 1 0 (R + 5)).imp ((pair_mem 2 1 (F + 5)).imp (bex (w + 5) (ball 4
      ((mem 1 0).imp (ball (p + 7) ((ball (w + 8) ((mem 0 1).iff (pair_mem 2 0 8))).imp
        (pair_mem 0 3 (F + 8)).not)))))))))))).toPureFormula)

private theorem isPointOn_def (p R F z : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsPointOn (ρ p) (ρ R) (ρ F) (ρ z)) :=
  bex p (ball (p + 1) (ball (p + 2) ((pair_mem 1 0 (R + 3)).imp
    ((mem 1 (z + 3)).imp (pair_mem 2 0 (F + 3)).not))))

private def PointsStatement (T : Set ZFSet.{u}) (_ o p w : ZFSet.{u}) : Prop :=
  ∀ R ∈ T, IsFarOn w p R → ∀ F ∈ T, (∀ x ∈ p, IsUltraOn w p fun A ↦ ZFSet.pair x A ∈ F) →
    IsSeqCompactFamilyOn T w p R F → ∀ z ∈ T, IsUltraOn w p (· ∈ z) →
      IsPointOn p R F z ∨ ∃ A ∈ T, ∃ B ∈ T, IsFreeSequenceOn T o p w R A B

private theorem pointsStatement_def : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    PointsStatement T (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
  .all (.imp (isFarOn_def 4 3 0).toPureFormula (.all (.imp
    (ball 4 (isUltraOn_family_def 6 5 0 1)).toPureFormula (.imp (isSeqCompactFamilyOn_def 5 4 1 0)
      (.all (.imp (isUltraOn_set_def 6 5 0).toPureFormula (.or (isPointOn_def 5 2 1 0).toPureFormula
        (.ex (.ex (isFreeSequenceOn_def 6 7 8 4 1 0))))))))))

/-- A closed sentence expressing in every transitive model that sequentially compact families of
ultrafilters give all points unless there is a free sequence of length `ω₁`. -/
theorem SeqCompactPointsFullIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ SeqCompactPointsFullIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph2 pointsStatement_def
  exact ⟨φ, h, fun M _ ↦ hφ M⟩

end Syntax

section Universe

open Set UniverseCode

private noncomputable abbrev P := nat.pow
private noncomputable abbrev W := ord aleph1In_univ

private theorem isUltraOn_iff {U : ZFSet.{0} → Prop} :
    IsUltraOn ZFSet.omega (powersetIn univ ZFSet.omega) U ↔
      ∃ v : Ultrafilter ℕ, ∀ A, U (P.enc A) ↔ A ∈ v := by
  have hi {A B C : Set ℕ} :
      (∀ n ∈ ZFSet.omega, n ∈ P.enc C ↔ n ∈ P.enc A ∧ n ∈ P.enc B) ↔ C = A ∩ B :=
    nat.all_iff.trans (Iff.trans (forall_congr' fun _ ↦ iff_congr nat.enc_mem
      (and_congr nat.enc_mem nat.enc_mem)) (Set.ext_iff (a := C) (b := A ∩ B)).symm)
  rw [IsUltraOn]
  simp only [P.all_iff, sub_iff, hi, compl_iff]
  constructor
  · rintro ⟨h1, h2, h3⟩
    have huniv : U (P.enc univ) := by
      by_cases h : U (P.enc ∅)
      · exact h1 _ _ (empty_subset _) h
      · exact (h3 ∅ univ compl_empty.symm).mpr h
    let f : Filter ℕ :=
      { sets := {A | U (P.enc A)}
        univ_sets := huniv
        sets_of_superset := fun h h' ↦ h1 _ _ h' h
        inter_sets := fun h h' ↦ h2 _ _ _ rfl h h' }
    refine ⟨.ofComplNotMemIff f fun A ↦ ?_, fun A ↦ Iff.rfl⟩
    exact (not_congr (h3 A Aᶜ rfl)).trans not_not
  · rintro ⟨v, hv⟩
    simp only [hv]
    exact ⟨fun _ _ h h' ↦ Filter.mem_of_superset h' h, fun _ _ _ h h' h'' ↦
      h ▸ Filter.inter_mem h' h'', fun _ _ h ↦ h ▸ Ultrafilter.compl_mem_iff_notMem⟩

variable {R F z : ZFSet.{0}} {y : Set ℕ → Ultrafilter ℕ} {v : Ultrafilter ℕ}

private theorem isSeqCompactFamily_iff
    (hF : ∀ x A, ZFSet.pair (P.enc x) (P.enc A) ∈ F ↔ A ∈ y x) :
    IsSeqCompactFamilyOn univ ZFSet.omega (powersetIn univ ZFSet.omega) R F ↔
      IsSeqCompactFamily (far R) y := by
  have hn {n : ℕ} {A : Set ℕ} : nat.enc n ∈ P.enc A ↔ n ∈ A := nat.enc_mem
  have h1 : (∀ n ∈ ZFSet.omega, ∃ x ∈ powersetIn univ ZFSet.omega,
      ∀ A ∈ powersetIn univ ZFSet.omega, ∀ B ∈ powersetIn univ ZFSet.omega,
        ZFSet.pair A B ∈ R → n ∈ A → ZFSet.pair x B ∉ F) ↔
      ∀ n, ∃ x, ∀ A B, far R A B → n ∈ A → B ∉ y x := by
    simp only [nat.all_iff, P.all_iff, P.ex_iff, hF, hn]
    rfl
  have h2 : (∀ s ∈ (univ : Set ZFSet.{0}), ∃ b ∈ powersetIn univ ZFSet.omega,
      (∀ k ∈ ZFSet.omega, ∃ n ∈ b, k ∈ n) ∧ ∃ x ∈ powersetIn univ ZFSet.omega,
        ∀ A ∈ powersetIn univ ZFSet.omega, ∀ B ∈ powersetIn univ ZFSet.omega,
          ZFSet.pair A B ∈ R → ZFSet.pair x A ∈ F → ∃ k ∈ ZFSet.omega, ∀ n ∈ b, k ∈ n →
            ∀ t ∈ powersetIn univ ZFSet.omega,
              (∀ m ∈ ZFSet.omega, m ∈ t ↔ ZFSet.pair n m ∈ s) → ZFSet.pair t B ∉ F) ↔
      ∀ s : ℕ → Set ℕ, ∃ b : Set ℕ, b.Infinite ∧ ∃ x, ∀ A B, far R A B → A ∈ y x →
        ∃ k, ∀ n ∈ b, k < n → B ∉ y (s n) := by
    refine nat.all_rel_iff nat fun s ↦ P.ex_iff.trans (exists_congr fun b ↦
      and_congr unbounded_enc_iff ?_)
    have ht {n : ℕ} {t : Set ℕ} : (∀ m ∈ ZFSet.omega, m ∈ P.enc t ↔
        ZFSet.pair (nat.enc n) m ∈ s) ↔ t = nat.rel nat s n :=
      nat.all_iff.trans (Iff.trans (forall_congr' fun _ ↦ iff_congr nat.enc_mem Iff.rfl)
        (Set.ext_iff (a := t) (b := nat.rel nat s n)).symm)
    simp only [P.all_iff, P.ex_iff, nat.ex_iff, hF]
    refine exists_congr fun x ↦ forall₂_congr fun A B ↦ imp_congr Iff.rfl (imp_congr_right fun _ ↦
      exists_congr fun k ↦ nat.all_subset_iff.trans (forall₂_congr fun n _ ↦ ?_))
    simp only [ht, forall_eq, nat_mem_nat]
  exact (and_congr h1 h2).trans ⟨fun h ↦ ⟨h.1, h.2⟩, fun h ↦ ⟨h.dense, h.sequences⟩⟩

private theorem isPoint_iff (hF : ∀ x A, ZFSet.pair (P.enc x) (P.enc A) ∈ F ↔ A ∈ y x)
    (hz : ∀ A, P.enc A ∈ z ↔ A ∈ v) : IsPointOn (powersetIn univ ZFSet.omega) R F z ↔
      ∃ x, SamePoint (far R) v (y x) := by
  simp only [IsPointOn, P.ex_iff, P.all_iff, hF, hz]
  rfl

private theorem exists_isFreeSequence_iff : (∃ A ∈ (univ : Set ZFSet.{0}),
    ∃ B ∈ (univ : Set ZFSet.{0}), IsFreeSequenceOn univ (aleph1In univ)
      (powersetIn univ ZFSet.omega) ZFSet.omega R A B) ↔
        ∃ A B, IsFreeSequenceOfPairs (far R) A B := by
  constructor
  · rintro ⟨A, -, B, -, hAB⟩
    obtain ⟨A, rfl⟩ := ((W.maps P).mem_iff A).mp
      ((mem_funsIn (mem_univ _) (mem_univ _)).mpr ⟨mem_univ _, hAB.1⟩)
    obtain ⟨B, rfl⟩ := ((W.maps P).mem_iff B).mp
      ((mem_funsIn (mem_univ _) (mem_univ _)).mpr ⟨mem_univ _, hAB.2.1⟩)
    exact ⟨A, B, isFreeSequence_iff.mp hAB⟩
  · exact fun ⟨A, B, hAB⟩ ↦ ⟨_, mem_univ _, _, mem_univ _, isFreeSequence_iff.mpr hAB⟩

/-- In the universe of all sets the internal statement has its usual meaning. -/
theorem seqCompactPointsFullIn_univ_iff :
    SeqCompactPointsFullIn (Set.univ : Set ZFSet.{0}) ↔ SeqCompactPointsFull := by
  constructor
  · intro H R hR y hy v
    let Z := (P.pairs P).subsetCode {q | R q.1 q.2}
    let F := (P.pairs P).subsetCode {q | q.2 ∈ y q.1}
    let z := P.subsetCode {A | A ∈ v}
    have hZ : far Z = R := by
      funext A B
      exact propext ((P.pairs P).enc_mem (a := (A, B)))
    have hF (x A) : ZFSet.pair (P.enc x) (P.enc A) ∈ F ↔ A ∈ y x :=
      (P.pairs P).enc_mem (a := (x, A))
    have hz (A) : P.enc A ∈ z ↔ A ∈ v := P.enc_mem
    have h := H Z (mem_univ _) (isFar_iff.mpr (hZ.symm ▸ hR)) F (mem_univ _)
      (P.all_iff.mpr fun x ↦ isUltraOn_iff.mpr ⟨y x, hF x⟩)
      ((isSeqCompactFamily_iff hF).mpr (hZ.symm ▸ hy)) z (mem_univ _) (isUltraOn_iff.mpr ⟨v, hz⟩)
    rwa [isPoint_iff hF hz, exists_isFreeSequence_iff, hZ] at h
  · intro H R _ hR F _ hF hc z _ hz
    choose y hy using fun x ↦ isUltraOn_iff.mp (P.all_iff.mp hF x)
    obtain ⟨v, hv⟩ := isUltraOn_iff.mp hz
    rw [isPoint_iff hy hv, exists_isFreeSequence_iff]
    exact H _ (isFar_iff.mp hR) y ((isSeqCompactFamily_iff hy).mp hc) v

end Universe

end TopologyByExample.Forcing
