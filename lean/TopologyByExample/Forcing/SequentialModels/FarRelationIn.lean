/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.MillerPrinciplesCoding
public import TopologyByExample.Forcing.Layer009
public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Forcing.LindelofCones.Sentences
public import TopologyByExample.Forcing.SequentialModels.FarRelation
public import TopologyByExample.Forcing.InternalForms.Codes
import TopologyByExample.Forcing.InternalForms.Alephs

/-!
# Free sequences of pairs of sets of natural numbers in a transitive model

We state for a transitive model of ZFC that every splitting relation between sets of natural
numbers has a free sequence of length `ω₁`, we express this by a closed sentence of set theory, and
we show that in the universe of all sets the statement has its usual meaning. A relation is given by
the set of its pairs.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The set `R` of pairs of members of `p` is a relation of being far: it is symmetric, holds only
between disjoint sets, is inherited by subsets, is closed under finite unions, and two far sets are
separated by a set `C` and its complement `D` in `w`. -/
@[expose] def IsFarOn (w p R : ZFSet.{u}) : Prop :=
  (∀ A ∈ p, ∀ B ∈ p, ZFSet.pair A B ∈ R → ZFSet.pair B A ∈ R) ∧
    (∀ A ∈ p, ∀ B ∈ p, ZFSet.pair A B ∈ R → ∀ n ∈ A, n ∉ B) ∧
    (∀ A ∈ p, ∀ A' ∈ p, ∀ B ∈ p, A ⊆ A' → ZFSet.pair A' B ∈ R → ZFSet.pair A B ∈ R) ∧
    (∀ A ∈ p, ∀ A' ∈ p, ∀ B ∈ p, ∀ C ∈ p, C = A ∪ A' →
      ZFSet.pair A B ∈ R → ZFSet.pair A' B ∈ R → ZFSet.pair C B ∈ R) ∧
    ∀ A ∈ p, ∀ B ∈ p, ZFSet.pair A B ∈ R → ∃ C ∈ p, ZFSet.pair A C ∈ R ∧
      ∃ D ∈ p, (∀ n ∈ w, n ∈ D ↔ n ∉ C) ∧ ZFSet.pair D B ∈ R

/-- The relation `R` is splitting: each unbounded set `b` of natural numbers meets both members of
some pair of far sets in unbounded sets. -/
@[expose] def IsSplittingFarOn (w p R : ZFSet.{u}) : Prop :=
  ∀ b ∈ p, (∀ k ∈ w, ∃ n ∈ b, k ∈ n) → ∃ A ∈ p, ∃ B ∈ p, ZFSet.pair A B ∈ R ∧
    (∀ k ∈ w, ∃ n ∈ b, k ∈ n ∧ n ∈ A) ∧ ∀ k ∈ w, ∃ n ∈ b, k ∈ n ∧ n ∈ B

/-- The functions `A` and `B` on `o` form a free sequence of pairs in `R`, where finite sets are
those which are finite in `T`. -/
@[expose] def IsFreeSequenceOn (T : Set ZFSet.{u}) (o p w R A B : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc o p A ∧ ZFSet.IsFunc o p B ∧
    (∀ ξ ∈ o, ∀ a ∈ p, ∀ b ∈ p, ZFSet.pair ξ a ∈ A → ZFSet.pair ξ b ∈ B → ZFSet.pair a b ∈ R) ∧
    ∀ η ∈ o, ∀ s ∈ T, ∀ t ∈ T, (s ⊆ o ∧ ∃ n ∈ w, HasInjectionIn T s n) →
      (t ⊆ o ∧ ∃ n ∈ w, HasInjectionIn T t n) → (∀ ξ ∈ s, ξ ⊆ η) → (∀ ξ ∈ t, η ∈ ξ) →
        ∃ n ∈ w, (∀ ξ ∈ s, ∃ b ∈ p, ZFSet.pair ξ b ∈ B ∧ n ∈ b) ∧
          ∀ ξ ∈ t, ∃ a ∈ p, ZFSet.pair ξ a ∈ A ∧ n ∈ a

/-- In the model `M` every splitting relation between sets of natural numbers has a free sequence
of length `ω₁`. -/
@[expose] def SplittingFarHasFreeSequenceIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ R ∈ M, IsFarOn ZFSet.omega (powersetIn M ZFSet.omega) R →
    IsSplittingFarOn ZFSet.omega (powersetIn M ZFSet.omega) R →
      ∃ A ∈ M, ∃ B ∈ M,
        IsFreeSequenceOn M (aleph1In M) (powersetIn M ZFSet.omega) ZFSet.omega R A B

section Syntax

open PureDelta0

theorem isFarOn_def (w p R : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsFarOn (ρ w) (ρ p) (ρ R)) :=
  (ball p (ball (p + 1) ((pair_mem 1 0 (R + 2)).imp (pair_mem 0 1 (R + 2))))).and
  ((ball p (ball (p + 1) ((pair_mem 1 0 (R + 2)).imp (ball 1 (mem 0 1).not)))).and
  ((ball p (ball (p + 1) (ball (p + 2) ((subset 2 1).imp
    ((pair_mem 1 0 (R + 3)).imp (pair_mem 2 0 (R + 3))))))).and
  ((ball p (ball (p + 1) (ball (p + 2) (ball (p + 3) ((isUnion 3 2 0).imp
    ((pair_mem 3 1 (R + 4)).imp ((pair_mem 2 1 (R + 4)).imp (pair_mem 0 1 (R + 4))))))))).and
  (ball p (ball (p + 1) ((pair_mem 1 0 (R + 2)).imp (bex (p + 2) ((pair_mem 2 0 (R + 3)).and
    (bex (p + 3) ((ball (w + 4) ((mem 0 1).iff (mem 0 2).not)).and
      (pair_mem 0 2 (R + 4))))))))))))

private theorem isSplittingFarOn_def (w p R : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsSplittingFarOn (ρ w) (ρ p) (ρ R)) :=
  ball p ((ball (w + 1) (bex 1 (mem 1 0))).imp (bex (p + 1) (bex (p + 2)
    ((pair_mem 1 0 (R + 3)).and ((ball (w + 3) (bex 3 ((mem 1 0).and (mem 0 3)))).and
      (ball (w + 3) (bex 3 ((mem 1 0).and (mem 0 2)))))))))

theorem isFreeSequenceOn_def (o p w R A B : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      IsFreeSequenceOn T (ρ o) (ρ p) (ρ w) (ρ R) (ρ A) (ρ B)) :=
  (isFunc o p A).toPureFormula.and ((isFunc o p B).toPureFormula.and
    ((ball o (ball (p + 1) (ball (p + 2) ((pair_mem 2 1 (A + 3)).imp
      ((pair_mem 2 0 (B + 3)).imp (pair_mem 1 0 (R + 3))))))).toPureFormula.and
    (.ball o (.all (.all (.imp (PureFormula.finitePart 1 (o + 3) (w + 3))
      (.imp (PureFormula.finitePart 0 (o + 3) (w + 3))
        ((ball 1 (subset 0 3)).imp ((ball 0 (mem 3 0)).imp (bex (w + 3)
          ((ball 2 (bex (p + 5) ((pair_mem 1 0 (B + 6)).and (mem 2 0)))).and
            (ball 1 (bex (p + 5) ((pair_mem 1 0 (A + 6)).and
              (mem 2 0)))))))).toPureFormula)))))))

private def Statement (T : Set ZFSet.{u}) (_ o p w : ZFSet.{u}) : Prop :=
  ∀ R ∈ T, IsFarOn w p R → IsSplittingFarOn w p R →
    ∃ A ∈ T, ∃ B ∈ T, IsFreeSequenceOn T o p w R A B

private theorem statement_def : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    Statement T (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
  .all (.imp (isFarOn_def 4 3 0).toPureFormula (.imp (isSplittingFarOn_def 4 3 0).toPureFormula
    (.ex (.ex (isFreeSequenceOn_def 4 5 6 2 1 0)))))

/-- A closed sentence expressing in every transitive model that every splitting relation has a free
sequence of length `ω₁`. -/
theorem SplittingFarHasFreeSequenceIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M],
      Satisfies M φ ↔ SplittingFarHasFreeSequenceIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph2 statement_def
  exact ⟨φ, h, fun M _ ↦ hφ M⟩

end Syntax

section Universe

open Set UniverseCode

private noncomputable abbrev W := ord aleph1In_univ
private noncomputable abbrev P := nat.pow

/-- The relation given by a set of pairs. -/
@[expose] def far (R : ZFSet.{0}) (A B : Set ℕ) : Prop :=
  ZFSet.pair (nat.pow.enc A) (nat.pow.enc B) ∈ R

theorem sub_iff {A B : Set ℕ} : nat.pow.enc A ⊆ nat.pow.enc B ↔ A ⊆ B := nat.subsetCode_subset_iff

private theorem union_iff {A B C : Set ℕ} : P.enc C = P.enc A ∪ P.enc B ↔ C = A ∪ B := by
  have h : P.enc A ∪ P.enc B = P.enc (A ∪ B) := by
    ext x
    simp only [ZFSet.mem_union, show ∀ s, P.enc s = nat.subsetCode s from fun _ ↦ rfl,
      nat.mem_subsetCode, Set.mem_union, or_and_right, exists_or]
  rw [h, P.inj.eq_iff]

theorem compl_iff {C D : Set ℕ} :
    (∀ n ∈ ZFSet.omega, n ∈ nat.pow.enc D ↔ n ∉ nat.pow.enc C) ↔ D = Cᶜ :=
  nat.all_iff.trans (Iff.trans (forall_congr' fun _ ↦ iff_congr nat.enc_mem
    (not_congr nat.enc_mem)) (Set.ext_iff (a := D) (b := Cᶜ)).symm)

theorem isFar_iff {R : ZFSet.{0}} :
    IsFarOn ZFSet.omega (powersetIn univ ZFSet.omega) R ↔ IsFar (far R) := by
  have h : IsFar (far R) ↔ (∀ A B, far R A B → far R B A) ∧
      (∀ A B, far R A B → ∀ n ∈ A, n ∉ B) ∧
      (∀ A A' B, A ⊆ A' → far R A' B → far R A B) ∧
      (∀ A A' B C, C = A ∪ A' → far R A B → far R A' B → far R C B) ∧
      ∀ A B, far R A B → ∃ C, far R A C ∧ ∃ D, D = Cᶜ ∧ far R D B :=
    ⟨fun h ↦ ⟨fun _ _ ↦ (h.symm ·), fun _ _ hR _ hn ↦ disjoint_left.mp (h.disjoint hR) hn,
      fun _ _ _ ↦ (h.mono · ·), fun _ _ _ _ he ↦ he ▸ (h.union · ·),
      fun _ _ hR ↦ let ⟨C, h₁, h₂⟩ := h.between hR; ⟨C, h₁, _, rfl, h₂⟩⟩,
      fun ⟨h₁, h₂, h₃, h₄, h₅⟩ ↦ ⟨fun _ _ ↦ h₁ _ _, fun _ _ hR ↦ disjoint_left.mpr (h₂ _ _ hR),
        fun _ _ _ ↦ h₃ _ _ _, fun _ _ _ ↦ h₄ _ _ _ _ rfl, fun _ _ hR ↦
          let ⟨C, h, D, hD, h'⟩ := h₅ _ _ hR; ⟨C, h, hD ▸ h'⟩⟩⟩
  have hd {A B : Set ℕ} : (∀ n ∈ P.enc A, n ∉ P.enc B) ↔ ∀ n ∈ A, n ∉ B :=
    nat.all_subset_iff.trans (forall₂_congr fun _ _ ↦ not_congr nat.enc_mem)
  rw [h, IsFarOn]
  simp only [P.all_iff, P.ex_iff, sub_iff, union_iff, compl_iff, hd]
  rfl

theorem unbounded_enc_iff {b : Set ℕ} :
    (∀ k ∈ ZFSet.omega, ∃ n ∈ nat.pow.enc b, k ∈ n) ↔ b.Infinite :=
  Iff.trans (nat.all_iff.trans (forall_congr' fun _ ↦ nat.ex_subset_iff.trans
    (exists_congr fun _ ↦ and_comm.trans (and_congr_left' nat_mem_nat)))) forall_exists_lt_iff

private theorem unbounded_inter_iff {b A : Set ℕ} :
    (∀ k ∈ ZFSet.omega, ∃ n ∈ P.enc b, k ∈ n ∧ n ∈ P.enc A) ↔ (b ∩ A).Infinite :=
  Iff.trans (nat.all_iff.trans (forall_congr' fun _ ↦ nat.ex_subset_iff.trans
    (exists_congr fun _ ↦ and_left_comm.trans (and_congr nat_mem_nat
      (and_congr_right' nat.enc_mem))))) forall_exists_lt_iff

private theorem isSplittingFar_iff {R : ZFSet.{0}} :
    IsSplittingFarOn ZFSet.omega (powersetIn univ ZFSet.omega) R ↔ IsSplittingFar (far R) :=
  P.all_iff.trans (forall_congr' fun _ ↦ imp_congr unbounded_enc_iff (P.ex_iff.trans
    (exists_congr fun _ ↦ P.ex_iff.trans (exists_congr fun _ ↦ and_congr_right' (and_congr
      unbounded_inter_iff unbounded_inter_iff)))))

theorem isFreeSequence_iff {R : ZFSet.{0}} {A B : CountableOrdinal → Set ℕ} :
    IsFreeSequenceOn univ (aleph1In univ) (powersetIn univ ZFSet.omega) ZFSet.omega R
      ((UniverseCode.ord aleph1In_univ).graph nat.pow A)
      ((UniverseCode.ord aleph1In_univ).graph nat.pow B) ↔
        IsFreeSequenceOfPairs (far R) A B := by
  rw [IsFreeSequenceOn, and_iff_right (W.isFunc_graph P A), and_iff_right (W.isFunc_graph P B)]
  have hv {f : CountableOrdinal → Set ℕ} {ξ : CountableOrdinal} {n : ℕ} :
      (∃ b ∈ powersetIn univ ZFSet.omega, ZFSet.pair (W.enc ξ) b ∈ W.graph P f ∧
        nat.enc n ∈ b) ↔ n ∈ f ξ := by
    refine P.ex_iff.trans ?_
    simp only [W.pair_mem_graph P]
    exact exists_eq_left'.trans nat.enc_mem
  refine and_congr ?_ ?_
  · refine W.all_iff.trans (forall_congr' fun ξ ↦ ?_)
    simp only [P.all_iff, W.pair_mem_graph P]
    exact ⟨fun h ↦ h _ _ rfl rfl, fun h a b ha hb ↦ ha ▸ hb ▸ h⟩
  · refine W.all_iff.trans (forall_congr' fun η ↦ ?_)
    have hc (s t : Finset CountableOrdinal) :
        ((∀ ξ ∈ W.subsetCode (s : Set CountableOrdinal), ξ ⊆ W.enc η) →
          (∀ ξ ∈ W.subsetCode (t : Set CountableOrdinal), W.enc η ∈ ξ) → ∃ n ∈ ZFSet.omega,
            (∀ ξ ∈ W.subsetCode (s : Set CountableOrdinal),
              ∃ b ∈ powersetIn univ ZFSet.omega, ZFSet.pair ξ b ∈ W.graph P B ∧ n ∈ b) ∧
            ∀ ξ ∈ W.subsetCode (t : Set CountableOrdinal),
              ∃ a ∈ powersetIn univ ZFSet.omega, ZFSet.pair ξ a ∈ W.graph P A ∧ n ∈ a) ↔
        ((∀ ξ ∈ s, ξ ≤ η) → (∀ ξ ∈ t, η < ξ) →
          ∃ n, (∀ ξ ∈ s, n ∈ B ξ) ∧ ∀ ξ ∈ t, n ∈ A ξ) := by
      refine imp_congr (W.all_subset_iff.trans (forall₂_congr fun _ _ ↦ ord_subset_ord))
        (imp_congr (W.all_subset_iff.trans (forall₂_congr fun _ _ ↦ ord_mem_ord))
          (nat.ex_iff.trans (exists_congr fun n ↦ and_congr ?_ ?_)))
      · exact W.all_subset_iff.trans (forall₂_congr fun _ _ ↦ hv)
      · exact W.all_subset_iff.trans (forall₂_congr fun _ _ ↦ hv)
    constructor
    · intro h s t
      exact (hc s t).mp (h _ (mem_univ _) _ (mem_univ _) (W.finitePart_iff.mpr s.finite_toSet)
        (W.finitePart_iff.mpr t.finite_toSet))
    · intro h s hs t ht hs' ht'
      have hf : ∀ z ∈ (univ : Set ZFSet.{0}), FinitePartIn univ (aleph1In univ) z →
          ∃ s : Finset CountableOrdinal, W.subsetCode s = z :=
        W.all_finite_iff.mpr fun s ↦ ⟨s, rfl⟩
      obtain ⟨s, rfl⟩ := hf s hs hs'
      obtain ⟨t, rfl⟩ := hf t ht ht'
      exact (hc s t).mpr (h s t)

/-- In the universe of all sets the internal statement says that every splitting relation has a free
sequence of length `ω₁`. -/
theorem splittingFarHasFreeSequenceIn_univ_iff :
    SplittingFarHasFreeSequenceIn (Set.univ : Set ZFSet.{0}) ↔ SplittingFarHasFreeSequence := by
  have h (R : ZFSet.{0}) : (∃ A ∈ (univ : Set ZFSet.{0}), ∃ B ∈ (univ : Set ZFSet.{0}),
      IsFreeSequenceOn univ (aleph1In univ) (powersetIn univ ZFSet.omega) ZFSet.omega R A B) ↔
        ∃ A B, IsFreeSequenceOfPairs (far R) A B := by
    constructor
    · rintro ⟨A, -, B, -, hAB⟩
      obtain ⟨A, rfl⟩ := ((W.maps P).mem_iff A).mp
        ((mem_funsIn (mem_univ _) (mem_univ _)).mpr ⟨mem_univ _, hAB.1⟩)
      obtain ⟨B, rfl⟩ := ((W.maps P).mem_iff B).mp
        ((mem_funsIn (mem_univ _) (mem_univ _)).mpr ⟨mem_univ _, hAB.2.1⟩)
      exact ⟨A, B, isFreeSequence_iff.mp hAB⟩
    · exact fun ⟨A, B, hAB⟩ ↦ ⟨_, mem_univ _, _, mem_univ _, isFreeSequence_iff.mpr hAB⟩
  constructor
  · intro H R hR hs
    let Z := (P.pairs P).subsetCode {q | R q.1 q.2}
    have hZ : far Z = R := by
      funext A B
      exact propext ((P.pairs P).enc_mem (a := (A, B)))
    have := (h Z).mp (H Z (mem_univ _) (isFar_iff.mpr (hZ.symm ▸ hR))
      (isSplittingFar_iff.mpr (hZ.symm ▸ hs)))
    rwa [hZ] at this
  · exact fun H R _ hR hs ↦ (h R).mpr (H _ (isFar_iff.mp hR) (isSplittingFar_iff.mp hs))

end Universe

end TopologyByExample.Forcing
