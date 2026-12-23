/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Forcing.Tall.Narrow
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import all TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The reaping number is the continuum

When the continuum is ℵ₃ it suffices to split all families of at most ℵ₂
infinite sets. We express the resulting equality by a sentence and compare
its interpretation in the universe with the ordinary reaping number.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Cardinal CardinalCharacteristics SetTheory

/-- Every family of infinite sets of naturals is at least as large as the
continuum or admits a single infinite set splitting all of its members. -/
@[expose] def ReapingNumberEqContinuumIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ F ∈ M, (∀ Y ∈ F, IsInfiniteSubOmega Y) →
    HasInjectionIn M (powersetIn M ZFSet.omega) F ∨
    ∃ X ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega X ∧
      ∀ Y ∈ F, IsInfiniteSubOmega (Y ∩ X) ∧ IsInfiniteSubOmega (Y \ X)

/-- The upper bound on the size of all smaller families suffices. -/
theorem Tall.SplitsSmall.reaping {M : Set ZFSet.{u}} [TransitiveModel M]
    (hs : Tall.SplitsSmall M) (hc : ContinuumEqAleph3In M) : ReapingNumberEqContinuumIn M := by
  intro F hF hinf
  by_cases h : HasInjectionIn M F (aleph2In M)
  · right
    obtain ⟨X, hX, hsplit⟩ := hs F hF h fun Y hY ↦ (hinf Y hY).1
    by_cases hn : ∃ Y, Y ∈ F
    · obtain ⟨Y, hY⟩ := hn
      refine ⟨X, hX, ⟨((mem_powersetIn omega_mem).mp hX).2, fun m hm ↦ ?_⟩,
        fun Y hY ↦ hsplit Y hY (hinf Y hY)⟩
      obtain ⟨n, hn, hmn⟩ := (hsplit Y hY (hinf Y hY)).1.2 m hm
      exact ⟨n, (ZFSet.mem_inter.mp hn).2, hmn⟩
    refine ⟨ZFSet.omega, (mem_powersetIn omega_mem).mpr ⟨omega_mem, fun _ h ↦ h⟩,
      ⟨fun _ h ↦ h, fun m hm ↦ ?_⟩, fun Y hY ↦ (hn ⟨Y, hY⟩).elim⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨_, zfNat_mem_omega (m + 1), zfNat_mem_iff.mpr (Nat.lt_succ_self m)⟩
  exact .inl (hasInjectionIn_trans (powersetIn_mem omega_mem) aleph3In_mem hF hc.2
    (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hF aleph2In_mem h))

/-- The interpretation in the universe agrees with the cardinal equality. -/
theorem reapingNumberEqContinuumIn_univ_iff :
    ReapingNumberEqContinuumIn (Set.univ : Set ZFSet.{0}) ↔ reapingNumber = 𝔠 := by
  constructor
  · intro h
    obtain ⟨F, hF, hc⟩ := reapingNumber_exists_witness
    have hi : ∀ Y ∈ codeSetNatFamily F, IsInfiniteSubOmega Y := by
      intro Y hY
      have he := codeSetNat_decodeSetNat (mem_powersetIn_univ.mp
        (codeSetNatFamily_subset_powerset F hY))
      rw [← he, codeSetNat_mem_codeSetNatFamily_iff] at hY
      exact he ▸ isInfiniteSubOmega_codeSetNat_iff.mpr (hF.1 _ hY)
    rcases h _ (Set.mem_univ _) hi with hinj | ⟨X, hX, hXi, hs⟩
    · rw [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega,
        card_codeSetNatFamily, hc] at hinj
      exact reapingNumber_le_continuum.antisymm hinj
    have he := codeSetNat_decodeSetNat (mem_powersetIn_univ.mp hX)
    refine absurd ⟨decodeSetNat X, isInfiniteSubOmega_codeSetNat_iff.mp (he.symm ▸ hXi),
      fun Y hY ↦ ?_⟩ hF.2
    obtain ⟨h1, h2⟩ := hs _ (codeSetNat_mem_codeSetNatFamily_iff.mpr hY)
    constructor
    · rwa [← isInfiniteSubOmega_codeSetNat_iff, codeSetNat_inter, he]
    · rwa [← isInfiniteSubOmega_codeSetNat_iff, codeSetNat_sdiff, he]
  · intro hr F _ hi
    let R := decodeSetNat '' (F : Set ZFSet.{0})
    by_cases h : ∃ X : Set ℕ, X.Infinite ∧ ∀ Y ∈ R, Splits X Y
    · obtain ⟨X, hXi, hs⟩ := h
      refine .inr ⟨codeSetNat X, codeSetNat_mem_powerset_omega X,
        isInfiniteSubOmega_codeSetNat_iff.mpr hXi, fun Y hY ↦ ?_⟩
      have he := codeSetNat_decodeSetNat (hi Y hY).1
      obtain ⟨h1, h2⟩ := hs (decodeSetNat Y) ⟨Y, hY, rfl⟩
      rw [← isInfiniteSubOmega_codeSetNat_iff, codeSetNat_inter, he] at h1
      rw [← isInfiniteSubOmega_codeSetNat_iff, codeSetNat_sdiff, he] at h2
      exact ⟨h1, h2⟩
    have hR : IsReapingFamily R := by
      refine ⟨?_, h⟩
      rintro _ ⟨Y, hY, rfl⟩
      rw [← isInfiniteSubOmega_codeSetNat_iff, codeSetNat_decodeSetNat (hi Y hY).1]
      exact hi Y hY
    left
    rw [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega, ← hr]
    exact (reapingNumber_le_of_witness hR).trans (card_image_zfSet_le decodeSetNat F)

end TopologyByExample.Forcing

assert_standard_axioms TopologyByExample.Forcing.reapingNumberEqContinuumIn_univ_iff
