/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Finite
public import TopologyByExample.Forcing.Combinatorics.TowerOfCH

/-!
# The strong finite intersection property and the cardinal `𝔭`

A family of subsets of `ω` has the strong finite intersection property if the intersections of its
nonempty finite subfamilies are infinite. The cardinal `𝔭` is the least size of such a family
without an infinite pseudointersection.

* `IsTowerIn.hasSFIPIn`: the members of a tower have the strong finite intersection property.
* `pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn`: `𝔭 = 𝔠` implies
  `𝔱 = 𝔠`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- `ℱ ⊆ 𝒫^M(ω)` has the strong finite intersection property (SFIP) inside `M`: `ℱ` is nonempty
and every nonempty finite subset `F ⊆ ℱ` in `M` has infinite intersection. -/
def HasSFIPIn (M : Set ZFSet.{u}) [TransitiveModel M] (ℱ : ZFSet.{u}) : Prop :=
  ℱ ⊆ TransitiveModel.powersetIn M ZFSet.omega ∧ ℱ ≠ ∅ ∧
  ∀ F ∈ M, F ⊆ ℱ → F ≠ ∅ → IsFiniteIn M F →
    ∀ N ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, N ∈ n ∧ ∀ X ∈ F, n ∈ X

/-- `𝔭 = 𝔠` inside `M`: every nonempty family `ℱ ∈ M` of subsets of `ω` of size `< 𝔠` with the
strong finite intersection property has an infinite pseudo-intersection in `M`. -/
def PseudoIntersectionNumberEqContinuumIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ κ ∈ M, ZFSet.IsOrdinal κ →
    ¬ HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) κ →
    ∀ ℱ ∈ M, HasInjectionIn M ℱ κ → HasSFIPIn M ℱ →
      ∃ P ∈ TransitiveModel.powersetIn M ZFSet.omega,
        IsInfiniteSubOmega P ∧ ∀ X ∈ ℱ, AlmostSubset P X

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ T : ZFSet.{u}}

/-- The range of a sequence of subsets of `ω` has the strong finite intersection property if any
finitely many terms have an infinite intersection. -/
theorem hasSFIPIn_ran (hT : ZFSet.IsFunc κ (powersetIn M ZFSet.omega) T) (h0 : ∃ α, α ∈ κ)
    (h : ∀ K : Set ZFSet.{u}, K.Finite → (∀ α ∈ K, α ∈ κ) → ∀ N ∈ ZFSet.omega,
      ∃ n ∈ ZFSet.omega, N ∈ n ∧ ∀ α ∈ K, n ∈ apply T α) : HasSFIPIn M (ran T) := by
  have hF := isFunction_of_isFunc hT
  have hmem {X : ZFSet.{u}} (hX : X ∈ ran T) : ∃ α ∈ κ, apply T α = X :=
    have ⟨α, hα⟩ := mem_ran.mp hX
    ⟨α, (ZFSet.pair_mem_prod.mp (hT.1 hα)).1, apply_eq_of_mem hF hα⟩
  refine ⟨fun X hX ↦ ?_, fun he ↦ ?_, fun F _ hFT _ hFf N hN ↦ ?_⟩
  · obtain ⟨α, hα, rfl⟩ := hmem hX
    exact apply_mem_codomain hT hα
  · obtain ⟨α, hα⟩ := h0
    exact ZFSet.notMem_empty _ (he ▸ mem_ran.mpr ⟨α, pair_apply_mem hF
      ((dom_eq_of_isFunc hT).symm ▸ hα)⟩)
  · choose! g hg hgX using fun X (hX : X ∈ F) ↦ hmem (hFT hX)
    obtain ⟨n, hn, hNn, hnK⟩ := h _ (hFf.finite.image g) (by rintro _ ⟨X, hX, rfl⟩; exact hg X hX)
      N hN
    exact ⟨n, hn, hNn, fun X hX ↦ hgX X hX ▸ hnK _ ⟨X, hX, rfl⟩⟩

/-- Finitely many members of a tower almost contain one member of the tower. -/
theorem IsTowerIn.exists_almostSubset (hT : IsTowerIn M κ T) (h0 : ∃ α, α ∈ κ)
    {K : Set ZFSet.{u}} (hK : K.Finite) (hKκ : ∀ β ∈ K, β ∈ κ) :
    ∃ α ∈ κ, ∃ N ∈ ZFSet.omega, ∀ x ∈ apply T α, N ∈ x → ∀ β ∈ K, x ∈ apply T β := by
  induction K, hK using Set.Finite.induction_on with
  | empty => exact h0.imp fun α hα ↦ ⟨hα, ∅, ZFSet.omega_zero, fun _ _ _ _ h ↦ h.elim⟩
  | @insert β K _ _ ih =>
    obtain ⟨α, hα, N, hN, h⟩ := ih fun γ hγ ↦ hKκ γ (.inr hγ)
    have hβ := hKκ β (.inl rfl)
    rcases ZFSet.IsOrdinal.mem_trichotomous (hT.1.mem hα) (hT.1.mem hβ) with hlt | rfl | hlt
    · obtain ⟨N', hN', h'⟩ := (hT.2.2.2.1 α hα β hβ hlt).1
      obtain ⟨m, hm, hmax⟩ := omega_max hN hN'
      refine ⟨β, hβ, m, hm, fun x hx hmx γ hγ ↦ ?_⟩
      obtain ⟨h1, h2⟩ := hmax x ((hT.2.2.1 β hβ).1 hx) hmx
      exact hγ.elim (· ▸ hx) (h x (h' x hx h2) h1 γ)
    · exact ⟨α, hα, N, hN, fun x hx hNx γ hγ ↦ hγ.elim (· ▸ hx) (h x hx hNx γ)⟩
    · obtain ⟨N', hN', h'⟩ := (hT.2.2.2.1 β hβ α hα hlt).1
      obtain ⟨m, hm, hmax⟩ := omega_max hN hN'
      refine ⟨α, hα, m, hm, fun x hx hmx γ hγ ↦ ?_⟩
      obtain ⟨h1, h2⟩ := hmax x ((hT.2.2.1 α hα).1 hx) hmx
      exact hγ.elim (· ▸ h' x hx h2) (h x hx h1 γ)

/-- The members of a tower have the strong finite intersection property. -/
theorem IsTowerIn.hasSFIPIn (hT : IsTowerIn M κ T) (h0 : ∃ α, α ∈ κ) : HasSFIPIn M (ran T) :=
  hasSFIPIn_ran hT.2.1 h0 fun K hK hKκ N hN ↦ by
    obtain ⟨α, hα, N', hN', h⟩ := hT.exists_almostSubset h0 hK hKκ
    obtain ⟨m, hm, hmax⟩ := omega_max hN hN'
    obtain ⟨n, hn, hmn⟩ := (hT.2.2.1 α hα).2 m hm
    have hnω := (hT.2.2.1 α hα).1 hn
    obtain ⟨h1, h2⟩ := hmax n hnω hmn
    exact ⟨n, hnω, h1, h n hn h2⟩

/-- The members of a tower have no infinite pseudointersection. -/
theorem IsTowerIn.not_exists_pseudointersection (hT : IsTowerIn M κ T) :
    ¬ ∃ P ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega P ∧ ∀ X ∈ ran T, AlmostSubset P X := by
  rintro ⟨P, hP, hi, h⟩
  obtain ⟨α, hα, hn⟩ := hT.2.2.2.2 P hP hi
  exact hn (h _ (mem_ran.mpr ⟨α, pair_apply_mem (isFunction_of_isFunc hT.2.1)
    ((dom_eq_of_isFunc hT.2.1).symm ▸ hα)⟩))

/-- `𝔭 = 𝔠` implies `𝔱 = 𝔠`: the members of a tower have the strong finite intersection property
and no infinite pseudointersection. -/
theorem pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
    (hP : PseudoIntersectionNumberEqContinuumIn M) : TowerNumberEqContinuumIn M := by
  rintro κ hκ hκo ⟨T, hTM, hT⟩
  by_contra hc
  have h0 : ∃ α, α ∈ κ := (ZFSet.eq_empty_or_nonempty κ).resolve_left fun h ↦
    not_isCountableIn_of_isTowerIn hκ hTM hT (h ▸ isCountableIn_empty)
  exact hT.not_exists_pseudointersection (hP κ hκ hκo hc _ (ran_mem hTM)
    (hasInjectionIn_ran_of_func hκ hTM hT.2.1) (hT.hasSFIPIn h0))

end TopologyByExample.Forcing
