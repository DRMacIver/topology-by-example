/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CichonInternal
import all TopologyByExample.Forcing.Bridge.AgreementInSyntax

/-!
# A first-order sentence for the covering number of category

Bind the set of finite binary strings by its closure under extending a
string by one bit. The test that a family of nowhere dense trees covers
Cantor space then quantifies over the binary sequences in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace MeagreCoveringSyntax

open PureDelta0
open SparseAgreementIn (AlephAt aleph_def hasInjection_def)

private def CoverAt (M : Set ZFSet.{u}) (w κ b B : ZFSet.{u}) : Prop :=
  ∃ F ∈ M, HasInjectionIn M F κ ∧
    (∀ T ∈ F, T ⊆ B ∧ ∀ s ∈ B, ∃ t ∈ B, s ⊆ t ∧ t ∉ T) ∧
    ∀ x ∈ M, ZFSet.IsFunc w b x → ∃ T ∈ F, ∀ s ∈ B, s ⊆ x → s ∈ T

private theorem cover_def (w κ b B : ℕ) :
    PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦ CoverAt M (ρ w) (ρ κ) (ρ b) (ρ B)) := by
  have trees := ball 0 ((subset.{u} 0 (B + 2)).and
    (ball (B + 2) (bex (B + 3) ((subset 1 0).and (mem 0 2).not))))
  have cover := PureFormula.all ((isFunc.{u} (w + 2) (b + 2) 0).imp
    (bex 1 (ball (B + 3) ((subset 0 2).imp (mem 0 1))))).toPureFormula
  exact PureFormula.ex ((hasInjection_def 0 (κ + 1)).and (trees.toPureFormula.and cover))

private def Expanded (M : Set ZFSet.{u}) : Prop :=
  ∃ w ∈ M, w = ZFSet.omega ∧ ∃ κ ∈ M, AlephAt M w κ ∧
    ∃ b ∈ M, b = zfNat 2 ∧ ∃ B ∈ M, IsFinSeqs w b B ∧ CoverAt M w κ b B

private theorem expanded_def : PureFormula (fun M : Set ZFSet.{u} ↦ fun _ ↦ Expanded M) :=
  PureFormula.ex ((isOmega 0).toPureFormula.and
    (PureFormula.ex ((aleph_def 1 0).and
      (PureFormula.ex ((isNat 2 0).toPureFormula.and
        (PureFormula.ex ((pureDelta0_isFinSeqs 3 1 0).toPureFormula.and (cover_def 3 2 1 0))))))))

private theorem expanded_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    Expanded M ↔ MeagreCoveringEqAleph1In M := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hb := trans hw (zfNat_mem_omega 2)
  have h : Expanded M ↔ CoverAt M ZFSet.omega (aleph1In M) (zfNat 2) rndBinSeqs := by
    constructor
    · rintro ⟨_, _, rfl, κ, _, ⟨ho, hn, hm⟩, _, _, rfl, B, _, hs, hc⟩
      have eκ : κ = aleph1In M := eq_cardSuccIn_of_char hw ho hn hm
      have eB : B = rndBinSeqs := isFinSeqs_iff.mp hs
      exact eκ ▸ eB ▸ hc
    · exact fun hc ↦ ⟨_, hw, rfl, _, aleph1In_mem,
        ⟨isOrdinal_cardSuccIn hw, not_hasInjectionIn_cardSuccIn hw,
          fun _ hβ ↦ hasInjectionIn_of_mem_cardSuccIn hw hβ⟩,
        _, hb, rfl, _, rndBinSeqs_mem, isFinSeqs_iff.mpr rfl, hc⟩
  rw [h]
  simp only [CoverAt, MeagreCoveringEqAleph1In, IsNowhereDenseTree, InTreeBody,
    cantorRealsIn, mem_funsIn hw hb, and_imp]

end MeagreCoveringSyntax

open MeagreCoveringSyntax

/-- A closed sentence expressing that the covering number of category is ℵ₁
in each transitive model. -/
public theorem exists_meagreCovering_sentence : ∃ σ : ZFFormula, σ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M σ ↔ MeagreCoveringEqAleph1In M) := by
  obtain ⟨φ, hφ⟩ := expanded_def.{0}.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun M _ ↦ ?_⟩
  exact (realize_closeAll (nonempty (M := M)) φ.freeBound φ (Expanded M)
    (hφ M trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem M)).trans (expanded_iff M)

end TopologyByExample.Forcing
