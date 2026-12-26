/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer007
public import TopologyByExample.Forcing.Bridge.MillerPrinciplesBridge
public import TopologyByExample.Forcing.InternalForms.NullCodes
public import TopologyByExample.Forcing.Layer009
public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Forcing.Bridge.MillerPrinciplesCoding
public import TopologyByExample.Axioms.CichonDiagram
import TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax
import TopologyByExample.Forcing.Bridge.AgreementInSyntax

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

section Syntax

open PureDelta0 MillerSyntax SparseAgreementIn

/-- The set `y ∩ n` is listed in `F` at `n`. -/
def HitAt (P F n y : ZFSet.{u}) : Prop :=
  ∃ s ∈ P, ZFSet.pair n s ∈ F ∧ (∀ i ∈ s, i ∈ y ∧ i ∈ n) ∧ ∀ i ∈ n, i ∈ y → i ∈ s

theorem hitAt_def (P F n y : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ HitAt (ρ P) (ρ F) (ρ n) (ρ y)) :=
  bex P ((pair_mem (n + 1) 0 (F + 1)).and ((ball 0 ((mem 0 (y + 2)).and (mem 0 (n + 2)))).and
    (ball (n + 1) ((mem 0 (y + 2)).imp (mem 0 1)))))

theorem hitAt_iff {w P F n y : ZFSet.{u}} (hF : F ⊆ ZFSet.prod w P) :
    HitAt P F n y ↔ ZFSet.pair n (y ∩ n) ∈ F := by
  constructor
  · rintro ⟨s, -, hs, h₁, h₂⟩
    have : s = y ∩ n := by
      ext i
      rw [ZFSet.mem_inter]
      exact ⟨h₁ i, fun h ↦ h₂ i h.2 h.1⟩
    exact this ▸ hs
  · exact fun h ↦ ⟨_, (ZFSet.pair_mem_prod.mp (hF h)).2, h, fun i ↦ ZFSet.mem_inter.mp,
      fun i h₁ h₂ ↦ ZFSet.mem_inter.mpr ⟨h₂, h₁⟩⟩

/-- The set `F` lists sets of finite initial traces such that for each `m` at most `2 ^ m` traces
are hit below `m`. -/
def SparseAt (T : Set ZFSet.{u}) (w P F : ZFSet.{u}) : Prop :=
  (∀ z ∈ F, ∃ n ∈ w, ∃ s ∈ P, z = ZFSet.pair n s) ∧ ∀ m ∈ w, ∃ Q ∈ T, (∀ y ∈ T, y ∈ Q ↔ y ⊆ m) ∧
    ∃ E ∈ T, (∀ n ∈ m, ∀ y ∈ Q, HitAt P F n y → ZFSet.pair n y ∈ E) ∧ HasInjectionIn T E Q

theorem sparseAt_def (w P F : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ SparseAt T (ρ w) (ρ P) (ρ F)) :=
  (ball F (bex (w + 1) (bex (P + 2) (isPair 1 0 2)))).toPureFormula.and
    (.ball w (.ex ((PureFormula.all ((mem 0 1).iff (subset 0 2)).toPureFormula).and
      (.ex ((ball 2 (ball 2 ((hitAt_def (P + 5) (F + 5) 1 0).imp
        (pair_mem 1 0 2)))).toPureFormula.and (PureFormula.hasInjectionIn 0 1))))))

theorem sparseAt_iff {M : Set ZFSet.{u}} [TransitiveModel M] {F : ZFSet.{u}} :
    SparseAt M ZFSet.omega (powersetIn M ZFSet.omega) F ↔ IsSparseFamilyIn M F := by
  have h : (∀ z ∈ F, ∃ n ∈ ZFSet.omega, ∃ s ∈ powersetIn M ZFSet.omega, z = ZFSet.pair n s) ↔
      F ⊆ ZFSet.prod ZFSet.omega (powersetIn M ZFSet.omega) :=
    forall₂_congr fun z _ ↦ ZFSet.mem_prod.symm
  refine (and_congr_left' h).trans (and_congr_right fun hF ↦ forall₂_congr fun m hm ↦ ?_)
  have hmM : m ∈ M := trans omega_mem hm
  have hP {x : ZFSet.{u}} : x ∈ powersetIn M m ↔ x ∈ M ∧ x ⊆ m := mem_powersetIn hmM
  constructor
  · rintro ⟨Q, hQ, hQm, E, hE, h₁, h₂⟩
    have : Q = powersetIn M m := by
      ext x
      rw [hP]
      exact ⟨fun hx ↦ ⟨trans hQ hx, (hQm x (trans hQ hx)).mp hx⟩, fun hx ↦ (hQm x hx.1).mpr hx.2⟩
    subst this
    exact ⟨E, hE, fun n hn y hy h ↦ h₁ n hn y hy ((hitAt_iff hF).mpr h), h₂⟩
  · rintro ⟨E, hE, h₁, h₂⟩
    exact ⟨_, powersetIn_mem hmM, fun x hx ↦ hP.trans (and_iff_right hx), E, hE,
      fun n hn y hy h ↦ h₁ n hn y hy ((hitAt_iff hF).mp h), h₂⟩

private def Statement : Body.{0} := fun M w _ P _ _ _ ↦
  ∀ D ∈ M, (∀ F ∈ D, SparseAt M w P F) →
    (∀ x ∈ P, ∃ F ∈ D, ∀ k ∈ w, ∃ n ∈ w, k ∈ n ∧ HitAt P F n x) → HasInjectionIn M P D

private theorem statement_def : Expressible Statement :=
  .all ((PureFormula.ball 0 (sparseAt_def 7 5 0)).imp (.imp
    (ball 4 (bex 1 (ball 8 (bex 9 ((mem 1 0).and (hitAt_def 8 2 0 3)))))).toPureFormula
    (PureFormula.hasInjectionIn 4 0)))

/-- A closed sentence expressing `cov(𝒩) = 𝔠` in every transitive model. -/
theorem NullCoveringEqContinuumIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M],
      (Satisfies M φ ↔ NullCoveringEqContinuumIn M) := by
  refine MillerSyntax.closed statement_def NullCoveringEqContinuumIn fun M _ ↦ ?_
  refine forall₂_congr fun D _ ↦ imp_congr_ctx (forall₂_congr fun F _ ↦ sparseAt_iff) fun hD ↦
    imp_congr_left ?_
  exact forall₂_congr fun x _ ↦ exists_congr fun F ↦ and_congr_right fun hF ↦
    forall₂_congr fun k _ ↦ exists_congr fun n ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      hitAt_iff (hD F hF).1

end Syntax

/-! ### The interpretation in the universe -/

section Universe

open UniverseCode Set Cardinal NullCodes

/-- The coding of pairs by pairs of codes. -/
def UniverseCode.prod {α β : Type} {X Y : ZFSet.{0}} (c : UniverseCode α X)
    (d : UniverseCode β Y) : UniverseCode (α × β) (ZFSet.prod X Y) where
  enc p := ZFSet.pair (c.enc p.1) (d.enc p.2)
  inj p q h := Prod.ext (c.inj (ZFSet.pair_inj.mp h).1) (d.inj (ZFSet.pair_inj.mp h).2)
  mem_iff x := by
    rw [ZFSet.mem_prod]
    constructor
    · rintro ⟨a, ha, b, hb, rfl⟩
      obtain ⟨a, rfl⟩ := (c.mem_iff a).mp ha
      obtain ⟨b, rfl⟩ := (d.mem_iff b).mp hb
      exact ⟨(a, b), rfl⟩
    · rintro ⟨p, rfl⟩
      exact ⟨_, c.mem _, _, d.mem _, rfl⟩

private abbrev C := nat.prod R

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
    IsHitBy ((nat.prod R).subsetCode F) (R.enc x) ↔ Hit F x :=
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
    IsSparseFamilyIn U ((nat.prod R).subsetCode F) ↔ Sparse F := by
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
