/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Forcing.Layer009
import TopologyByExample.Forcing.InternalForms.Alephs
import TopologyByExample.Forcing.InternalForms.Codes

/-!
# Nontrivial automorphisms of `P(ω)` modulo finite sets in transitive models

An automorphism of the order of the sets of natural numbers modulo finite sets is trivial if it is
given by preimages under some self-map of `ℕ`. We state that there is a nontrivial automorphism, for
sets of natural numbers and inside a transitive model. A single closed sentence expresses the
statement in every transitive model, and its interpretation in the universe is the statement for
sets of natural numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample

/-- The function `Φ` lifts an automorphism of the order of the sets of natural numbers modulo finite
sets. -/
structure SetTheory.LiftsOrderAut (Φ : Set ℕ → Set ℕ) : Prop where
  le_iff : ∀ X Y, (X \ Y).Finite ↔ (Φ X \ Φ Y).Finite
  surj : ∀ Y : Set ℕ, ∃ X, {n : ℕ | ¬ (n ∈ Φ X ↔ n ∈ Y)}.Finite

/-- Some automorphism of the sets of natural numbers modulo finite sets is not given by preimages
under any self-map of `ℕ`. -/
@[expose] def SetTheory.NontrivialAutomorphism : Prop :=
  ∃ Φ, LiftsOrderAut Φ ∧ ∀ g : ℕ → ℕ, ∃ X : Set ℕ, ¬ {n : ℕ | ¬ (n ∈ Φ X ↔ g n ∈ X)}.Finite

namespace Forcing

open TransitiveModel

/-- The function `F` from `p`, the power set of `w = ω`, to itself lifts an automorphism of the
order modulo finite sets. -/
@[expose] def LiftsOrderAut (w p F : ZFSet.{u}) : Prop :=
  (∀ x ∈ p, ∀ y ∈ p, ∀ x' ∈ p, ∀ y' ∈ p, ZFSet.pair x x' ∈ F → ZFSet.pair y y' ∈ F →
    ((∃ k ∈ w, ∀ n ∈ w, k ∈ n → n ∈ x → n ∈ y) ↔ ∃ k ∈ w, ∀ n ∈ w, k ∈ n → n ∈ x' → n ∈ y')) ∧
  ∀ y ∈ p, ∃ x ∈ p, ∃ x' ∈ p, ZFSet.pair x x' ∈ F ∧
    ∃ k ∈ w, ∀ n ∈ w, k ∈ n → (n ∈ x' ↔ n ∈ y)

/-- The function `F` is given, modulo finite sets, by preimages under the map `g`. -/
@[expose] def GivenByMap (w p F g : ZFSet.{u}) : Prop :=
  ∀ x ∈ p, ∀ x' ∈ p, ZFSet.pair x x' ∈ F →
    ∃ k ∈ w, ∀ n ∈ w, k ∈ n → (n ∈ x' ↔ ∃ m ∈ x, ZFSet.pair n m ∈ g)

/-- In the model `M` some automorphism of the subsets of `ω` modulo finite sets is not given by
preimages under any self-map of `ω`. -/
@[expose] def NontrivialAutomorphismIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ F ∈ M, ZFSet.IsFunc (powersetIn M ZFSet.omega) (powersetIn M ZFSet.omega) F ∧
    LiftsOrderAut ZFSet.omega (powersetIn M ZFSet.omega) F ∧
    ∀ g ∈ M, ZFSet.IsFunc ZFSet.omega ZFSet.omega g →
      ¬ GivenByMap ZFSet.omega (powersetIn M ZFSet.omega) F g

namespace NontrivialAutomorphismIn

section Syntax

open PureDelta0

private theorem lifts_def (w p F : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ LiftsOrderAut (ρ w) (ρ p) (ρ F)) :=
  (ball p (ball (p + 1) (ball (p + 2) (ball (p + 3) ((pair_mem 3 1 (F + 4)).imp
    ((pair_mem 2 0 (F + 4)).imp
      ((bex (w + 4) (ball (w + 5) ((mem 1 0).imp ((mem 0 5).imp (mem 0 4))))).iff
        (bex (w + 4) (ball (w + 5) ((mem 1 0).imp ((mem 0 3).imp (mem 0 2)))))))))))).and
  (ball p (bex (p + 1) (bex (p + 2) ((pair_mem 1 0 (F + 3)).and
    (bex (w + 3) (ball (w + 4) ((mem 1 0).imp ((mem 0 2).iff (mem 0 4)))))))))

private theorem given_def (w p F g : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ GivenByMap (ρ w) (ρ p) (ρ F) (ρ g)) :=
  ball p (ball (p + 1) ((pair_mem 1 0 (F + 2)).imp (bex (w + 2) (ball (w + 3) ((mem 1 0).imp
    ((mem 0 2).iff (bex 3 (pair_mem 1 0 (g + 5)))))))))

private def Statement (T : Set ZFSet.{u}) (p w : ZFSet.{u}) : Prop :=
  ∃ F ∈ T, ZFSet.IsFunc p p F ∧ LiftsOrderAut w p F ∧
    ∀ g ∈ T, ZFSet.IsFunc w w g → ¬ GivenByMap w p F g

private theorem statement_def :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ Statement T (ρ 2) (ρ 3)) :=
  .ex ((isFunc 3 3 0).toPureFormula.and ((lifts_def 4 3 0).toPureFormula.and
    (.all (.imp (isFunc 5 5 0).toPureFormula (given_def 5 4 1 0).not.toPureFormula))))

/-- A closed sentence says in every transitive model that some automorphism of the subsets of `ω`
modulo finite sets is not given by preimages under any self-map of `ω`. -/
theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ NontrivialAutomorphismIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph2
    (P := fun T _ _ p w ↦ Statement T p w) statement_def
  exact ⟨φ, h, fun M _ ↦ hφ M⟩

end Syntax

section Universe

open Set UniverseCode

private noncomputable abbrev R := nat.pow

private theorem mem_R {n : ℕ} {x : Set ℕ} : nat.enc n ∈ R.enc x ↔ n ∈ x := nat.enc_mem

private theorem almost_iff {P : ZFSet.{0} → Prop} :
    (∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → P n) ↔ {n : ℕ | ¬ P (nat.enc n)}.Finite := by
  refine nat.ex_iff.trans (Iff.trans ?_ (exists_forall_lt_iff (P := fun n ↦ ¬ P (nat.enc n))))
  refine exists_congr fun k ↦ nat.all_iff.trans (forall_congr' fun n ↦ imp_congr nat_mem_nat ?_)
  exact not_not.symm

private theorem lifts_iff {Φ : Set ℕ → Set ℕ} :
    LiftsOrderAut ZFSet.omega (powersetIn univ ZFSet.omega) (R.graph R Φ) ↔
      SetTheory.LiftsOrderAut Φ := by
  have hle (x y : Set ℕ) : (∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → n ∈ R.enc x →
      n ∈ R.enc y) ↔ (x \ y).Finite := by
    rw [almost_iff]
    refine iff_of_eq (congrArg Set.Finite (Set.ext fun n ↦ ?_))
    simp only [mem_ofPred_eq, mem_R, Classical.not_imp, Set.mem_sdiff]
  have heq (x y : Set ℕ) : (∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → (n ∈ R.enc x ↔
      n ∈ R.enc y)) ↔ {n | ¬ (n ∈ x ↔ n ∈ y)}.Finite := by
    rw [almost_iff]
    simp only [mem_R]
  rw [LiftsOrderAut]
  simp only [R.all_iff, R.ex_iff, R.pair_mem_graph R, hle, heq]
  exact ⟨fun ⟨h1, h2⟩ ↦ ⟨fun X Y ↦ h1 X Y _ _ rfl rfl, fun Y ↦
    let ⟨X, _, h, h'⟩ := h2 Y; ⟨X, h ▸ h'⟩⟩, fun h ↦ ⟨fun X Y _ _ h1 h2 ↦ h1 ▸ h2 ▸ h.le_iff X Y,
      fun Y ↦ let ⟨X, h⟩ := h.surj Y; ⟨X, _, rfl, h⟩⟩⟩

private theorem given_iff {Φ : Set ℕ → Set ℕ} {g : ℕ → ℕ} :
    GivenByMap ZFSet.omega (powersetIn univ ZFSet.omega) (R.graph R Φ) (nat.graph nat g) ↔
      ∀ X, {n | ¬ (n ∈ Φ X ↔ g n ∈ X)}.Finite := by
  have h (X : Set ℕ) (n : ℕ) : (∃ m ∈ R.enc X, ZFSet.pair (nat.enc n) m ∈ nat.graph nat g) ↔
      g n ∈ X := by
    refine nat.ex_subset_iff.trans ?_
    simp only [nat.pair_mem_graph nat]
    exact ⟨fun ⟨_, h, he⟩ ↦ he ▸ h, fun h ↦ ⟨_, h, rfl⟩⟩
  rw [GivenByMap]
  simp only [R.all_iff, R.pair_mem_graph R, almost_iff, mem_R, h]
  exact ⟨fun h X ↦ h X _ rfl, fun h X _ h' ↦ h' ▸ h X⟩

/-- In the universe of all sets the internal statement says that some automorphism of the sets of
natural numbers modulo finite sets is not given by preimages under any self-map of `ℕ`. -/
theorem univ_iff : NontrivialAutomorphismIn (Set.univ : Set ZFSet.{0}) ↔
    SetTheory.NontrivialAutomorphism := by
  refine (R.ex_graph_iff R).trans (exists_congr fun Φ ↦ and_congr lifts_iff ?_)
  refine Iff.trans ⟨fun h ↦ fun g hg ↦ h g (mem_univ _) hg, fun h g _ hg ↦ h g hg⟩
    ((nat.all_graph_iff nat).trans (forall_congr' fun g ↦ ?_))
  rw [given_iff, not_forall]

/-- If a countable transitive model of ZFC has a nontrivial automorphism of the subsets of `ω`
modulo finite sets, then this statement is certified consistent with ZFC. -/
theorem nonempty_consistentWithZFC (h : ∃ M : CTM.{0}, NontrivialAutomorphismIn M.carrier) :
    Nonempty (ConsistentWithZFC SetTheory.NontrivialAutomorphism) := by
  obtain ⟨φ, h1, h2⟩ := exists_sentence
  obtain ⟨M, hM⟩ := h
  exact ⟨⟨φ, h1, (h2 _).trans univ_iff, M, (h2 _).mpr hM⟩⟩

end Universe

end NontrivialAutomorphismIn

end Forcing

end TopologyByExample
