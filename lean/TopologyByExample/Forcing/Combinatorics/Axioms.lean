/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Regular

/-!
# Statements about the continuum and `ω₁` in a model

Definitions, relative to a transitive model, of the generalized continuum hypothesis and several
other statements on the size of the continuum and of its power set, of unbounded families and towers
and the statements on the cardinals `𝔟` and `𝔱`, of clubs and stationary sets, of the principles
`♢`, `♢*` and `♣*` on `ω₁` and binary Souslin trees, and of Fleissner's version of `♢` for
stationary systems on a regular cardinal.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Cardinal Arithmetic Axioms inside `M` -/

/-- The Generalized Continuum Hypothesis inside `M`: for every infinite cardinal `κ ∈ M`,
`𝒫^M(κ)` injects into `(κ^+)^M`. -/
def GCHIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ κ ∈ M, IsCardinalIn M κ → ZFSet.omega ⊆ κ →
    HasInjectionIn M (TransitiveModel.powersetIn M κ) (cardSuccIn M κ)

/-- `𝔠 = ℵ₂` inside `M`: `ω₂^M` and `𝒫^M(ω)` inject into each other inside `M`. -/
def ContinuumEqAleph2In (M : Set ZFSet.{u}) [TransitiveZF M] : Prop :=
  HasInjectionIn M (aleph2In M) (TransitiveModel.powersetIn M ZFSet.omega) ∧
  HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) (aleph2In M)

/-- `ℵ₂ < 𝔠` inside `M`: `𝒫^M(ω)` does not inject into `ω₂^M` inside `M` (equivalently,
`ω₃^M` injects into `𝒫^M(ω)`). -/
def ContinuumGtAleph2In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ¬ HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) (aleph2In M)

/-- `ℵ_ω ≤ 𝔠` inside `M`: `ℵ_ω^M` injects into `𝒫^M(ω)` inside `M`. -/
def ContinuumGeAlephOmegaIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (alephOmegaIn M) (TransitiveModel.powersetIn M ZFSet.omega)

/-- `ℵ_ω ≤ 2^𝔠` inside `M`: `ℵ_ω^M` injects into `𝒫^M(𝒫^M(ω))` inside `M`. -/
def PowerContinuumGeAlephOmegaIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (alephOmegaIn M)
    (TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega))

/-- `2^{ℵ₁} = 𝔠` inside `M`: `𝒫^M(ω₁^M)` injects into `𝒫^M(ω)` inside `M` (the reverse injection
always holds in ZFC since `ω ⊆ ω₁^M`). -/
def PowerAleph1EqContinuumIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M))
    (TransitiveModel.powersetIn M ZFSet.omega)

/-! ### Cardinal Characteristics `𝔟` and `𝔱` inside `M` -/

/-- The space `ω^ω` of functions `ω → ω` inside `M`. -/
def omegaFunsIn (M : Set ZFSet.{u}) [TransitiveZF M] : ZFSet.{u} :=
  ZFSet.sep (fun f => ZFSet.IsFunc ZFSet.omega ZFSet.omega f)
    (TransitiveModel.powersetIn M (ZFSet.prod ZFSet.omega ZFSet.omega))

theorem mem_omegaFunsIn {M : Set ZFSet.{u}} [TransitiveZF M] {f : ZFSet.{u}} :
    f ∈ omegaFunsIn M ↔ f ∈ M ∧ ZFSet.IsFunc ZFSet.omega ZFSet.omega f := by
  unfold omegaFunsIn
  rw [ZFSet.mem_sep,
    TransitiveModel.mem_powersetIn
      (TransitiveModel.prod_mem TransitiveModel.omega_mem TransitiveModel.omega_mem)]
  exact ⟨fun ⟨⟨hfM, _⟩, hf⟩ => ⟨hfM, hf⟩, fun ⟨hfM, hf⟩ => ⟨⟨hfM, hf.1⟩, hf⟩⟩

theorem omegaFunsIn_mem {M : Set ZFSet.{u}} [TransitiveZF M] : omegaFunsIn M ∈ M := by
  unfold omegaFunsIn
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hP : Definable1 M (fun f => ZFSet.IsFunc ZFSet.omega ZFSet.omega f) :=
    (((Delta0Pred.isFunc hTrans hNe 1 0 2).spec hW).spec hW).toDefinable.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  exact TransitiveModel.sep_mem_of_definable hP
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hW hW))

/-- Eventual domination `f ≤* g` on `ω^ω`: there exists `N ∈ ω` such that `f(n) ≤ g(n)` (i.e.,
`f(n) ⊆ g(n)`) for all `n ∈ ω` with `N ⊆ n`. -/
def EventuallyLe (f g : ZFSet.{u}) : Prop :=
  ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n → apply f n ⊆ apply g n

/-- `F` is an unbounded family in `(ω^ω, ≤*)` inside `M`. -/
def IsUnboundedIn (M : Set ZFSet.{u}) [TransitiveModel M] (F : ZFSet.{u}) : Prop :=
  F ⊆ omegaFunsIn M ∧ ∀ g ∈ omegaFunsIn M, ∃ f ∈ F, ¬ EventuallyLe f g

/-- `𝔟 = ℵ₁` inside `M`: there is an unbounded family in `ω^ω` of size `≤ ℵ₁` (since `ℵ₁ ≤ 𝔟`
always holds in ZFC). -/
def BoundingNumberEqAleph1In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ F ∈ M, HasInjectionIn M F (aleph1In M) ∧ IsUnboundedIn M F

/-- `a ⊆ ω` is infinite (cofinal in `ω`). -/
def IsInfiniteSubOmega (a : ZFSet.{u}) : Prop :=
  a ⊆ ZFSet.omega ∧ ∀ N ∈ ZFSet.omega, ∃ n ∈ a, N ∈ n

/-- Almost containment `a ⊆* b` for subsets of `ω`: `a \ b` is bounded in `ω`. -/
def AlmostSubset (a b : ZFSet.{u}) : Prop :=
  ∃ N ∈ ZFSet.omega, ∀ n ∈ a, N ∈ n → n ∈ b

/-- `T` is a tower of ordinal length `κ` inside `M`: a strictly almost-decreasing `κ`-indexed
family of infinite subsets of `ω` with no infinite pseudo-intersection in `M`. -/
def IsTowerIn (M : Set ZFSet.{u}) [TransitiveModel M] (κ T : ZFSet.{u}) : Prop :=
  ZFSet.IsOrdinal κ ∧
  ZFSet.IsFunc κ (TransitiveModel.powersetIn M ZFSet.omega) T ∧
  (∀ α ∈ κ, IsInfiniteSubOmega (apply T α)) ∧
  (∀ α ∈ κ, ∀ β ∈ κ, α ∈ β →
    AlmostSubset (apply T β) (apply T α) ∧ ¬ AlmostSubset (apply T α) (apply T β)) ∧
  (∀ S ∈ TransitiveModel.powersetIn M ZFSet.omega, IsInfiniteSubOmega S →
    ∃ α ∈ κ, ¬ AlmostSubset S (apply T α))

/-- `𝔱 = ℵ₁` inside `M`: there exists a tower of length `ω₁^M` in `M` (since every tower has
uncountable length in ZFC). -/
def TowerNumberEqAleph1In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ T ∈ M, IsTowerIn M (aleph1In M) T

/-- `𝔱 = 𝔠` inside `M`: every tower in `M` has length at least `|𝒫^M(ω)|` (since `𝔱 ≤ 𝔠` always
holds in ZFC). -/
def TowerNumberEqContinuumIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ κ ∈ M, ZFSet.IsOrdinal κ → (∃ T ∈ M, IsTowerIn M κ T) →
    HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) κ

/-! ### Clubs and stationary sets -/

/-- `C` is a closed unbounded (club) subset of an ordinal `κ`. -/
def IsClubInAt (κ C : ZFSet.{u}) : Prop :=
  C ⊆ κ ∧
  (∀ α ∈ κ, ∃ β ∈ C, α ∈ β) ∧
  (∀ α ∈ κ, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ C, β ∈ γ ∧ γ ∈ α) → α ∈ C)

/-- `S` is a stationary subset of `κ` inside `M`. -/
def IsStationaryInAt (M : Set ZFSet.{u}) (κ S : ZFSet.{u}) : Prop :=
  S ⊆ κ ∧ ∀ C ∈ M, IsClubInAt κ C → ∃ α ∈ S, α ∈ C

/-- `C` is a closed unbounded (club) subset of `ω₁^M`. -/
abbrev IsClubIn (M : Set ZFSet.{u}) [TransitiveModel M] (C : ZFSet.{u}) : Prop :=
  IsClubInAt (aleph1In M) C

/-- `S` is a stationary subset of `ω₁^M` inside `M`. -/
abbrev IsStationaryIn (M : Set ZFSet.{u}) [TransitiveModel M] (S : ZFSet.{u}) : Prop :=
  IsStationaryInAt M (aleph1In M) S

/-! ### Combinatorial principles on `ω₁` inside `M` -/

/-- Jensen's diamond principle `♢` on `ω₁^M` inside `M`. -/
def DiamondIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ D ∈ M, ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M (aleph1In M)) D ∧
    (∀ α ∈ aleph1In M, apply D α ⊆ α) ∧
    ∀ A ∈ TransitiveModel.powersetIn M (aleph1In M),
      IsStationaryIn M (ZFSet.sep (fun α => apply D α = A ∩ α) (aleph1In M))

/-- Jensen's `♢*` principle on `ω₁^M` inside `M`: countable guessing families catching every
subset of `ω₁^M` on a club. -/
def DiamondStarIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ A ∈ M,
    ZFSet.IsFunc (aleph1In M)
      (TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M))) A ∧
    (∀ α ∈ aleph1In M, IsCountableIn M (apply A α) ∧ ∀ s ∈ apply A α, s ⊆ α) ∧
    ∀ X ∈ TransitiveModel.powersetIn M (aleph1In M),
      ∃ C ∈ M, IsClubIn M C ∧ ∀ α ∈ C, X ∩ α ∈ apply A α

/-- `L` is a strictly increasing cofinal `ω`-ladder into the nonzero limit ordinal `α`. -/
def IsLadder (α L : ZFSet.{u}) : Prop :=
  IsLimitOrdinal α ∧
  ZFSet.IsFunc ZFSet.omega α L ∧
  (∀ n ∈ ZFSet.omega, apply L n ∈ apply L (insert n n)) ∧
  (∀ β ∈ α, ∃ n ∈ ZFSet.omega, β ∈ apply L n)

/-- Good's club-guessing-star principle `♣*` on `ω₁^M` inside `M`: a ladder system hitting every
uncountable subset of `ω₁^M` cofinally on a club of limit stages. -/
def ClubGuessingStarIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ L ∈ M,
    (∀ α ∈ aleph1In M, IsLimitOrdinal α → IsLadder α (apply L α)) ∧
    ∀ A ∈ TransitiveModel.powersetIn M (aleph1In M), ¬ IsCountableIn M A →
      ∃ C ∈ M, IsClubIn M C ∧ ∀ α ∈ C,
        IsLimitOrdinal α ∧
        ∀ β ∈ α, ∃ n ∈ ZFSet.omega, β ∈ apply (apply L α) n ∧ apply (apply L α) n ∈ A

/-- `T` is a normal binary Souslin tree of height `ω₁^M` inside `M`: a nonempty set of binary
sequences `t : α → 2` (`α < ω₁^M`) closed under initial segments, with binary splitting,
normality (extending to every higher countable level), and no uncountable antichains in `M`. -/
def IsBinarySouslinTreeIn (M : Set ZFSet.{u}) [TransitiveModel M] (T : ZFSet.{u}) : Prop :=
  (∀ t ∈ T, ∃ α ∈ aleph1In M, ZFSet.IsFunc α (zfNat.{u} 2) t) ∧
  T ≠ ∅ ∧
  (∀ t ∈ T, ∀ β ∈ dom t,
    ZFSet.sep (fun p => ∃ γ ∈ β, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) t ∈ T) ∧
  (∀ t ∈ T, ∀ b ∈ zfNat.{u} 2, insert (ZFSet.pair (dom t) b) t ∈ T) ∧
  (∀ t ∈ T, ∀ β ∈ aleph1In M, dom t ⊆ β → ∃ s ∈ T, dom s = β ∧ t ⊆ s) ∧
  (∀ A ∈ M, A ⊆ T → (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ (s ⊆ t)) → IsCountableIn M A)

/-- Existence of a normal binary Souslin tree inside `M`. -/
def ExistsBinarySouslinTreeIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ T ∈ M, IsBinarySouslinTreeIn M T

/-! ### Fleissner's principle for stationary systems -/

/-- `S` is a stationary system on `κ` inside `M`: a function `(κ → κ)^M → 𝒫^M(κ)` whose values
are stationary in `κ` and whose membership at stage `α ∈ κ` depends only on `f ↾ α`. -/
def IsStationarySystemIn (M : Set ZFSet.{u}) [TransitiveModel M] (κ S : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (TransitiveModel.funsIn M κ κ) (TransitiveModel.powersetIn M κ) S ∧
  (∀ f ∈ TransitiveModel.funsIn M κ κ, IsStationaryInAt M κ (apply S f)) ∧
  (∀ f ∈ TransitiveModel.funsIn M κ κ, ∀ g ∈ TransitiveModel.funsIn M κ κ, ∀ α ∈ κ,
    (∀ β ∈ α, apply f β = apply g β) → (α ∈ apply S f ↔ α ∈ apply S g))

/-- Fleissner's diamond for stationary systems at a cardinal `κ ∈ M`. -/
def DiamondStatInAt (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) : Prop :=
  ∀ S ∈ M, IsStationarySystemIn M κ S →
    ∃ g ∈ M,
      ZFSet.IsFunc κ (TransitiveModel.powersetIn M (ZFSet.prod κ κ)) g ∧
      (∀ α ∈ κ, ZFSet.IsFunc α κ (apply g α)) ∧
      ∀ f ∈ TransitiveModel.funsIn M κ κ,
        IsStationaryInAt M κ (ZFSet.sep (fun α => α ∈ apply S f ∧ restrict f α = apply g α) κ)

/-- Fleissner's diamond for stationary systems at all regular uncountable cardinals inside `M`. -/
def DiamondStatIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ κ ∈ M, IsRegularUncountableIn M κ → DiamondStatInAt M κ

end TopologyByExample.Forcing
