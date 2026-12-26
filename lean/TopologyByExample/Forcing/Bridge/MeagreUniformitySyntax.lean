/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CichonInternal
public import TopologyByExample.Forcing.LindelofCones.Syntax
import all TopologyByExample.Forcing.Bridge.AgreementInSyntax

/-!
# A first-order sentence for the uniformity number of category

Bind the finite binary strings along with ω, ℵ₁ and the two possible
bits. A set of at most ℵ₁ binary sequences witnesses the assertion
when every countable family of nowhere dense trees misses one of its
members.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace MeagreUniformitySyntax

open PureDelta0
open SparseAgreementIn (hasInjection_def)

private def UniformAt (M : Set ZFSet.{u}) (w κ b B : ZFSet.{u}) : Prop :=
  ∃ X ∈ M, HasInjectionIn M X κ ∧ (∀ x ∈ X, ZFSet.IsFunc w b x) ∧
    ∀ F ∈ M, HasInjectionIn M F w →
      (∀ T ∈ F, T ⊆ B ∧ ∀ s ∈ B, ∃ t ∈ B, s ⊆ t ∧ t ∉ T) →
      ∃ x ∈ X, ∀ T ∈ F, ¬ ∀ s ∈ B, s ⊆ x → s ∈ T

private theorem uniform_def (w κ b B : ℕ) :
    PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦ UniformAt M (ρ w) (ρ κ) (ρ b) (ρ B)) := by
  have reals := ball 0 (isFunc.{u} (w + 2) (b + 2) 0)
  -- With F and X bound, F occupies slot 0 and X occupies slot 1.
  have trees := ball 0 ((subset.{u} 0 (B + 3)).and
    (ball (B + 3) (bex (B + 4) ((subset 1 0).and (mem 0 2).not))))
  have missed := bex 1 (ball 1 (ball (B + 4) ((subset.{u} 0 2).imp (mem 0 1))).not)
  have test := PureFormula.all ((hasInjection_def 0 (w + 2)).imp
    (trees.imp missed).toPureFormula)
  exact PureFormula.ex ((hasInjection_def 0 (κ + 1)).and (reals.toPureFormula.and test))

private def Expanded (M : Set ZFSet.{u}) : Prop :=
  ∃ w ∈ M, w = ZFSet.omega ∧ ∃ κ ∈ M, PureFormula.AlephAt M w κ ∧
    ∃ b ∈ M, b = zfNat 2 ∧ ∃ B ∈ M, IsFinSeqs w b B ∧ UniformAt M w κ b B

private theorem expanded_def : PureFormula (fun M : Set ZFSet.{u} ↦ fun _ ↦ Expanded M) :=
  PureFormula.ex ((isOmega 0).toPureFormula.and
    (PureFormula.ex ((PureFormula.alephAt 1 0).and
      (PureFormula.ex ((isNat 2 0).toPureFormula.and
        (PureFormula.ex ((pureDelta0_isFinSeqs 3 1 0).toPureFormula.and (uniform_def 3 2 1 0))))))))

private theorem expanded_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    Expanded M ↔ MeagreUniformityEqAleph1In M := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hb := trans hw (zfNat_mem_omega 2)
  have h : Expanded M ↔ UniformAt M ZFSet.omega (aleph1In M) (zfNat 2) rndBinSeqs := by
    constructor
    · rintro ⟨_, _, rfl, κ, _, ⟨ho, hn, hm⟩, _, _, rfl, B, _, hs, hc⟩
      have eκ : κ = aleph1In M := eq_cardSuccIn_of_char hw ho hn hm
      have eB : B = rndBinSeqs := isFinSeqs_iff.mp hs
      exact eκ ▸ eB ▸ hc
    exact fun hc ↦ ⟨_, hw, rfl, _, aleph1In_mem,
      ⟨isOrdinal_cardSuccIn hw, not_hasInjectionIn_cardSuccIn hw,
        fun _ hβ ↦ hasInjectionIn_of_mem_cardSuccIn hw hβ⟩,
      _, hb, rfl, _, rndBinSeqs_mem, isFinSeqs_iff.mpr rfl, hc⟩
  rw [h]
  constructor
  · rintro ⟨X, hx, hi, hf, ht⟩
    exact ⟨X, hx, hi, fun x h ↦ mem_cantorRealsIn.mpr ⟨trans hx h, hf x h⟩, ht⟩
  rintro ⟨X, hx, hi, hf, ht⟩
  exact ⟨X, hx, hi, fun _ h ↦ (mem_cantorRealsIn.mp (hf h)).2, ht⟩

end MeagreUniformitySyntax

open MeagreUniformitySyntax

/-- A closed sentence expressing that the uniformity number of category is ℵ₁
in each transitive model. -/
public theorem exists_meagreUniformity_sentence : ∃ σ : ZFFormula, σ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M σ ↔ MeagreUniformityEqAleph1In M) := by
  obtain ⟨φ, hφ⟩ := expanded_def.{0}.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun M _ ↦ ?_⟩
  exact (realize_closeAll (nonempty (M := M)) φ.freeBound φ (Expanded M)
    (hφ M trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem M)).trans (expanded_iff M)

end TopologyByExample.Forcing
