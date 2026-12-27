/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.Forcing.Certificates.Sentence
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Principles.Coding
public import TopologyByExample.Theorems.UniverseProperties.NullSetCodes
import TopologyByExample.Forcing.Principles.Sentences

/-!
# The equation `cov(𝒩) = 𝔠` in a transitive model

A null set of the Cantor space is coded by a sparse family: a set of pairs `(n, s)` with `s` a set
of numbers below `n` such that, for each `m`, there are at most `2 ^ m` pairs `(n, y)` with `n < m`
and `y` a set of numbers below `m` for which `(n, y ∩ n)` belongs to the family. The points of the
null set are the sets `x` such that `(n, x ∩ n)` belongs to the family for infinitely many `n`.

With these codes the equation `cov(𝒩) = 𝔠` is stated for a transitive model of ZFC and expressed by
a closed sentence of set theory. In the universe of all sets it is the equation `cov(𝒩) = 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel
open MillerBridge (R U)

/-- The set `F` is a sparse family in the model `M`, a code for a null set: it consists of pairs of
a natural number and a set of natural numbers and, for each `m`, some set which contains all pairs
`(n, y)` with `n ∈ m`, `y ⊆ m` and `(n, y ∩ n) ∈ F` injects into the power set of `m`. -/
def IsSparseFamilyIn (M : Set ZFSet.{u}) [TransitiveModel M] (F : ZFSet.{u}) : Prop :=
  F ⊆ ZFSet.prod ZFSet.omega (powersetIn M ZFSet.omega) ∧ ∀ m ∈ ZFSet.omega, ∃ E ∈ M,
    (∀ n ∈ m, ∀ y ∈ powersetIn M m, ZFSet.pair n (y ∩ n) ∈ F → ZFSet.pair n y ∈ E) ∧
      HasInjectionIn M E (powersetIn M m)

/-- The set `x` of natural numbers belongs to the null set coded by `F`: the pair `(n, x ∩ n)`
belongs to `F` for infinitely many `n`. -/
def IsHitBy (F x : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ ZFSet.pair n (x ∩ n) ∈ F

/-- The equation `cov(𝒩) = 𝔠` in the model `M`: the power set of `ω` injects into each set of codes
for null sets such that these null sets cover all subsets of `ω`. -/
def NullCoveringEqContinuumIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ D ∈ M, (∀ F ∈ D, IsSparseFamilyIn M F) →
    (∀ x ∈ powersetIn M ZFSet.omega, ∃ F ∈ D, IsHitBy F x) →
    HasInjectionIn M (powersetIn M ZFSet.omega) D

/-- A closed sentence expressing `cov(𝒩) = 𝔠` in every transitive model. -/
theorem NullCoveringEqContinuumIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ NullCoveringEqContinuumIn M :=
  HasSentence.of_uniform (by
    unfold NullCoveringEqContinuumIn IsSparseFamilyIn IsHitBy; uform_auto)

/-! ### The interpretation in the universe -/

section Universe

open UniverseCode Set Cardinal NullCodes

private abbrev C := nat.pairs R

private theorem inter_eq (y : Set ℕ) (n : ℕ) : R.enc y ∩ nat.enc n = R.enc (y ∩ Iio n) := by
  ext z
  rw [ZFSet.mem_inter]
  constructor
  · rintro ⟨hz, hn⟩
    obtain ⟨i, hi, rfl⟩ := nat.mem_subsetCode.mp hz
    exact nat.enc_mem.mpr ⟨hi, zfNat_mem_iff.mp hn⟩
  · intro hz
    obtain ⟨i, hi, rfl⟩ := nat.mem_subsetCode.mp hz
    exact ⟨nat.enc_mem.mpr hi.1, zfNat_mem_iff.mpr hi.2⟩

private theorem pair_mem_iff {F : Set (ℕ × Set ℕ)} {n : ℕ} {y : Set ℕ} :
    ZFSet.pair (nat.enc n) (R.enc y ∩ nat.enc n) ∈ C.subsetCode F ↔ (n, y ∩ Iio n) ∈ F := by
  rw [inter_eq]
  exact C.enc_mem (a := (n, y ∩ Iio n))

theorem isHitBy_iff {F : Set (ℕ × Set ℕ)} {x : Set ℕ} :
    IsHitBy ((nat.pairs R).subsetCode F) (R.enc x) ↔ Hit F x :=
  nat.all_iff.trans (forall_congr' fun _ ↦ nat.ex_iff.trans (exists_congr fun _ ↦
    and_congr zfNat_mem_iff pair_mem_iff))

private theorem subset_iff {y : Set ℕ} {m : ℕ} : R.enc y ⊆ nat.enc m ↔ y ⊆ Iio m := by
  constructor
  · exact fun h i hi ↦ zfNat_mem_iff.mp (h (nat.enc_mem.mpr hi))
  · intro h z hz
    obtain ⟨i, hi, rfl⟩ := nat.mem_subsetCode.mp hz
    exact zfNat_mem_iff.mpr (h hi)

private theorem card_powersetIn (m : ℕ) : ZFSet.card (powersetIn U (nat.enc m)) = 2 ^ m := by
  rw [powersetIn_univ, ZFSet.card_powerset]
  rw [show nat.enc m = zfNat m from rfl, zfNat_eq_toZFSet, Ordinal.card_toZFSet, Ordinal.card_nat,
    Cardinal.power_natCast]

theorem isSparseFamilyIn_iff {F : Set (ℕ × Set ℕ)} :
    IsSparseFamilyIn U ((nat.pairs R).subsetCode F) ↔ Sparse F := by
  refine (and_iff_right (mem_powersetIn_univ.mp (C.pow.mem F))).trans
    (nat.all_iff.trans (forall_congr' fun m ↦ ?_))
  have hc : (hits F m).encard ≤ 2 ^ m ↔ #(hits F m) ≤ 2 ^ m := by
    rw [encard, ENat.card]
    exact_mod_cast Cardinal.toENat_le_natCast (n := 2 ^ m)
  rw [hc]
  constructor
  · rintro ⟨E, -, hE, hi⟩
    rw [hasInjectionIn_univ_iff, card_powersetIn] at hi
    rw [← C.card_subsetCode]
    refine (ZFSet.card_mono fun z hz ↦ ?_).trans hi
    obtain ⟨⟨n, y⟩, ⟨hn, hy, h⟩, rfl⟩ := C.mem_subsetCode.mp hz
    exact hE _ (zfNat_mem_iff.mpr hn) _ (mem_powersetIn_univ.mpr (subset_iff.mpr hy))
      (pair_mem_iff.mpr h)
  · intro h
    refine ⟨C.subsetCode (hits F m), mem_univ _, fun n hn y hy hF ↦ ?_, ?_⟩
    · have hym := mem_powersetIn_univ.mp hy
      have ho {i : ZFSet.{0}} (hi : i ∈ nat.enc m) : i ∈ ZFSet.omega :=
        isOrdinal_omega.isTransitive _ (nat.mem m) hi
      obtain ⟨n, rfl⟩ := (nat.mem_iff n).mp (ho hn)
      obtain ⟨y, rfl⟩ := (R.mem_iff y).mp (mem_powersetIn_univ.mpr fun i hi ↦ ho (hym hi))
      exact C.enc_mem (a := (n, y)).mpr
        ⟨zfNat_mem_iff.mp hn, subset_iff.mp hym, pair_mem_iff.mp hF⟩
    · rwa [hasInjectionIn_univ_iff, card_powersetIn, C.card_subsetCode]

/-- In the universe of all sets the internal equation is `cov(𝒩) = 𝔠`. -/
theorem nullCoveringEqContinuumIn_univ_iff :
    NullCoveringEqContinuumIn (Set.univ : Set ZFSet.{0}) ↔
      CardinalCharacteristics.nullCoveringNumber = 𝔠 := by
  rw [nullCoveringNumber_eq_continuum_iff]
  have hi {D : Set (Set (ℕ × Set ℕ))} :
      HasInjectionIn U (powersetIn U ZFSet.omega) (C.pow.subsetCode D) ↔ 𝔠 ≤ #D := by
    rw [hasInjectionIn_univ_iff, C.pow.card_subsetCode,
      (congrArg ZFSet.card (powersetIn_univ _)).trans card_powerset_omega]
  have hs {D : Set (Set (ℕ × Set ℕ))} : (∀ F ∈ C.pow.subsetCode D, IsSparseFamilyIn U F) ↔
      ∀ F ∈ D, Sparse F :=
    C.pow.all_subset_iff.trans (forall₂_congr fun _ _ ↦ isSparseFamilyIn_iff)
  have hh {D : Set (Set (ℕ × Set ℕ))} :
      (∀ x ∈ powersetIn U ZFSet.omega, ∃ F ∈ C.pow.subsetCode D, IsHitBy F x) ↔
        ∀ x, ∃ F ∈ D, Hit F x :=
    R.all_iff.trans (forall_congr' fun _ ↦ C.pow.ex_subset_iff.trans
      (exists_congr fun _ ↦ and_congr_right fun _ ↦ isHitBy_iff))
  constructor
  · exact fun h D h₁ h₂ ↦ hi.mp (h _ (mem_univ _) (hs.mpr h₁) (hh.mpr h₂))
  · intro h D _ h₁ h₂
    obtain ⟨D, rfl⟩ := (C.pow.pow.mem_iff D).mp
      (mem_powersetIn_univ.mpr fun F hF ↦ mem_powersetIn_univ.mpr (h₁ F hF).1)
    exact hi.mpr (h D (hs.mp h₁) (hh.mp h₂))

end Universe

end TopologyByExample.Forcing
