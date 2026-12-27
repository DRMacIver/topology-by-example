/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.SplittingTower
public import TopologyByExample.Forcing.Cardinals.UnderCH
public import TopologyByExample.Forcing.Certificates.Sentence
public import TopologyByExample.Forcing.Cohen.SplittingNumber
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.MartinAxiom.Definitions
public import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
public import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
public import TopologyByExample.Theorems.TinyBundle001
import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.Forcing.Principles.Sentences

/-!
# A small splitting number in a transitive model

The inequalities `𝔰 < 𝔠` and `𝔰 < ℵ_ω` together say that some splitting family has fewer than `𝔠`
and fewer than `ℵ_ω` members. This is stated for a transitive model of ZFC and expressed by a closed
sentence of set theory. In the universe of all sets it is equivalent to the two inequalities.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The inequalities `𝔰 < 𝔠` and `𝔰 < ℵ_ω` in the model `M`: there is a set of infinite subsets of
`ω` which splits every infinite subset of `ω` in `M`, and neither the power set of `ω` nor `ℵ_ω`
injects into this set. -/
@[expose] def SplittingNumberSmallIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ S ∈ M, (∀ s ∈ S, IsInfiniteSubOmega s) ∧
    (∀ a ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega a →
      ∃ s ∈ S, IsInfiniteSubOmega (a ∩ s) ∧ IsInfiniteSubOmega (a \ s)) ∧
    ¬ HasInjectionIn M (powersetIn M ZFSet.omega) S ∧ ¬ HasInjectionIn M (alephOmegaIn M) S

/-- A closed sentence expressing `𝔰 < 𝔠` and `𝔰 < ℵ_ω` in every transitive model. -/
theorem SplittingNumberSmallIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ SplittingNumberSmallIn M :=
  HasSentence.of_uniform (by
    unfold SplittingNumberSmallIn; uform_auto)

open CardinalCharacteristics Cardinal

/-- In the universe of all sets the internal statement says that `𝔰 < 𝔠` and `𝔰 < ℵ_ω`. -/
theorem splittingNumberSmallIn_univ_iff :
    SplittingNumberSmallIn (Set.univ : Set ZFSet.{0}) ↔
      splittingNumber < 𝔠 ∧ splittingNumber < ℵ_ Ordinal.omega0 := by
  have hc {F : Set (Set ℕ)} :
      (¬ HasInjectionIn Set.univ (powersetIn Set.univ ZFSet.omega) (codeSetNatFamily F) ∧
        ¬ HasInjectionIn Set.univ (alephOmegaIn Set.univ) (codeSetNatFamily F)) ↔
      #F < 𝔠 ∧ #F < ℵ_ Ordinal.omega0 := by
    rw [hasInjectionIn_univ_iff, hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega,
      card_alephOmegaIn_univ, card_codeSetNatFamily, not_le, not_le]
  constructor
  · rintro ⟨S, -, hS, hs, h⟩
    have he : codeSetNatFamily {s | codeSetNat s ∈ S} = S := by
      ext s
      refine ⟨fun hs ↦ ?_, fun hs ↦ ?_⟩
      · obtain ⟨-, t, ht, rfl⟩ := ZFSet.mem_sep.mp hs
        exact ht
      · have he := codeSetNat_decodeSetNat (hS s hs).1
        rw [← he] at hs ⊢
        exact codeSetNat_mem_codeSetNatFamily_iff.mpr hs
    rw [← he] at h
    have hsp : IsSplitting {s | codeSetNat s ∈ S} := fun A hA ↦ by
      obtain ⟨s, hs, h₁, h₂⟩ := hs _ (codeSetNat_mem_powerset_omega A)
        (isInfiniteSubOmega_codeSetNat_iff.mpr hA)
      have he := codeSetNat_decodeSetNat (hS s hs).1
      rw [← he] at hs h₁ h₂
      rw [← codeSetNat_inter, isInfiniteSubOmega_codeSetNat_iff] at h₁
      rw [← codeSetNat_sdiff, isInfiniteSubOmega_codeSetNat_iff] at h₂
      exact ⟨_, hs, h₁, h₂⟩
    exact (hc.mp h).imp hsp.splittingNumber_le.trans_lt hsp.splittingNumber_le.trans_lt
  · intro h
    obtain ⟨F, hF, hFc⟩ := exists_splitting_cardinal_eq
    have hle : #{s ∈ F | s.Infinite} ≤ splittingNumber :=
      hFc ▸ mk_le_mk_of_subset fun _ hs ↦ hs.1
    refine ⟨codeSetNatFamily {s ∈ F | s.Infinite}, Set.mem_univ _, fun s hs ↦ ?_,
      fun a ha hai ↦ ?_, hc.mpr (h.imp hle.trans_lt hle.trans_lt)⟩
    · obtain ⟨-, t, ht, rfl⟩ := ZFSet.mem_sep.mp hs
      exact isInfiniteSubOmega_codeSetNat_iff.mpr ht.2
    · rw [mem_powersetIn_univ] at ha
      have he := codeSetNat_decodeSetNat ha
      rw [← he] at hai ⊢
      obtain ⟨s, hs, h₁, h₂⟩ := hF.infinite_members _ (isInfiniteSubOmega_codeSetNat_iff.mp hai)
      refine ⟨_, codeSetNat_mem_codeSetNatFamily_iff.mpr hs, ?_, ?_⟩
      · rw [← codeSetNat_inter]
        exact isInfiniteSubOmega_codeSetNat_iff.mpr h₁
      · rw [← codeSetNat_sdiff]
        exact isInfiniteSubOmega_codeSetNat_iff.mpr h₂

end TopologyByExample.Forcing
