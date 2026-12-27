/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
public import TopologyByExample.Theorems.TinyBundle001
import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.Forcing.Bridge.AgreementInSyntax
import TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax
import TopologyByExample.Forcing.LindelofCones.Syntax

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

section Syntax

open PureDelta0 MillerSyntax SparseAgreementIn

private def Statement (T : Set ZFSet.{u}) (v P w : ZFSet.{u}) : Prop :=
  ∃ S ∈ T, (∀ s ∈ S, InfiniteAt w s) ∧
    (∀ a ∈ P, InfiniteAt w a → ∃ s ∈ S, (∀ k ∈ w, ∃ n ∈ a, k ∈ n ∧ n ∈ s) ∧
      ∀ k ∈ w, ∃ n ∈ a, k ∈ n ∧ n ∉ s) ∧
    ¬ HasInjectionIn T P S ∧ ¬ HasInjectionIn T v S

private theorem statement_def :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ Statement T (ρ 0) (ρ 1) (ρ 2)) :=
  .ex ((ball 0 (infinite_def 4 0)).toPureFormula.and
    ((ball 2 ((infinite_def 4 0).imp (bex 1
      ((ball 5 (bex 2 ((mem 1 0).and (mem 0 2)))).and
        (ball 5 (bex 2 ((mem 1 0).and (mem 0 2).not))))))).toPureFormula.and
      ((PureFormula.hasInjectionIn 2 0).not.and (PureFormula.hasInjectionIn 1 0).not)))

private theorem statement_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    Statement M (alephOmegaIn M) (powersetIn M ZFSet.omega) ZFSet.omega ↔
      SplittingNumberSmallIn M := by
  refine exists_congr fun S ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    and_congr ?_ Iff.rfl
  refine forall₂_congr fun a ha ↦ imp_congr_right fun _ ↦ exists_congr fun s ↦
    and_congr_right fun _ ↦ ?_
  have haw := ((mem_powersetIn omega_mem).mp ha).2
  refine and_congr ?_ ?_
  · have hs : a ∩ s ⊆ ZFSet.omega := fun x hx ↦ haw (ZFSet.mem_inter.mp hx).1
    rw [IsInfiniteSubOmega, and_iff_right hs]
    refine forall₂_congr fun k _ ↦ exists_congr fun n ↦ ?_
    rw [ZFSet.mem_inter]
    tauto
  · have hs : a \ s ⊆ ZFSet.omega := fun x hx ↦ haw (ZFSet.mem_sdiff.mp hx).1
    rw [IsInfiniteSubOmega, and_iff_right hs]
    refine forall₂_congr fun k _ ↦ exists_congr fun n ↦ ?_
    rw [ZFSet.mem_sdiff]
    tauto

/-- A closed sentence expressing `𝔰 < 𝔠` and `𝔰 < ℵ_ω` in every transitive model. -/
theorem SplittingNumberSmallIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ SplittingNumberSmallIn M) := by
  obtain ⟨ψ, hψ⟩ := statement_def.{0}.exists_formula
  let φ : ZFFormula := .ex (.and (.isOmega 0) (.ex (.and (.isPowersetF 1 0)
    (.ex (.and (.isAlephOmegaF 2 0) ψ)))))
  refine ⟨_, isSentence_closeAll φ, fun M _ ↦ ?_⟩
  refine realize_closeAll (nonempty (M := M)) φ.freeBound φ (SplittingNumberSmallIn M)
    (fun ρ hρ ↦ ?_) (fun _ ↦ ∅) (fun _ ↦ empty_mem M)
  have hT := trans (M := M)
  have hw : ZFSet.omega.{0} ∈ M := omega_mem
  have hP := powersetIn_mem hw
  have hv := alephOmegaIn_mem (M := M)
  have key : Realize M ψ (envCons (alephOmegaIn M)
      (envCons (powersetIn M ZFSet.omega) (envCons ZFSet.omega ρ))) ↔ SplittingNumberSmallIn M :=
    (hψ M hT _ fun
      | 0 => hv
      | 1 => hP
      | 2 => hw
      | n + 3 => hρ n).trans (statement_iff M)
  rw [← key]
  constructor
  · rintro ⟨w, hwM, h, P, hPM, hP', v, hvM, hv', h'⟩
    rw [realize_isOmega_iff hT hwM] at h
    obtain rfl : w = ZFSet.omega := h
    rw [realize_isPowersetF (by simpa using hw) hPM] at hP'
    obtain rfl : P = powersetIn M ZFSet.omega := hP'
    rw [realize_isAlephOmegaF rfl hvM] at hv'
    obtain rfl : v = alephOmegaIn M := hv'
    exact h'
  · intro h
    exact ⟨_, hw, (realize_isOmega_iff hT hw).mpr rfl, _, hP,
      (realize_isPowersetF (by simpa using hw) hP).mpr rfl, _, hv,
      (realize_isAlephOmegaF rfl hv).mpr rfl, h⟩

end Syntax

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
