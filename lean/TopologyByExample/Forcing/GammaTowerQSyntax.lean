/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Properties
public import TopologyByExample.Forcing.CoherentTree.Truth
public import TopologyByExample.Forcing.Definability.PureNotions

/-!
# A sentence for uncountable Q-sets

A tree code imposes one closed condition. The sentence binds all
finite binary strings before quantifying over the countable families
of codes that realise relatively Fσ subsets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.LargeQ

open PureDelta0 TransitiveModel

universe u

private def Nodes (M : Set ZFSet.{u}) (w b R : ZFSet.{u}) : Prop :=
  ∀ s ∈ M, s ∈ R ↔ ∃ n ∈ w, ZFSet.IsFunc n b s

private def Codes (R X A F : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, x ∈ A ↔ ∃ T ∈ F, ∀ s ∈ R, s ⊆ x → s ∈ T

private def Good (M : Set ZFSet.{u}) (w b R X : ZFSet.{u}) : Prop :=
  ¬ HasInjectionIn M X w ∧ (∀ x ∈ X, ZFSet.IsFunc w b x) ∧
    ∀ A ∈ M, A ⊆ X → ∃ F ∈ M, HasInjectionIn M F w ∧ Codes R X A F

private def Expanded (M : Set ZFSet.{u}) : Prop :=
  ∃ w ∈ M, w = ZFSet.omega ∧ ∃ b ∈ M, b = zfNat 2 ∧ ∃ R ∈ M, Nodes M w b R ∧
    ∃ X ∈ M, Good M w b R X

private theorem nodes_def :
    PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦ Nodes M (ρ 2) (ρ 1) (ρ 0)) :=
  PureFormula.all ((mem 0 1).iff (bex 3 (isFunc 0 3 1))).toPureFormula

private theorem codes_def :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Codes (ρ 3) (ρ 2) (ρ 1) (ρ 0)) :=
  ball 2 ((mem 0 2).iff (bex 1 (ball 5 ((subset 0 2).imp (mem 0 1)))))

private theorem good_def :
    PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦ Good M (ρ 3) (ρ 2) (ρ 1) (ρ 0)) :=
  (PureFormula.hasInjectionIn 0 3).not.and
    ((ball 0 (isFunc 4 3 0)).toPureFormula.and (PureFormula.all
      ((subset 0 1).toPureFormula.imp (PureFormula.ex
        ((PureFormula.hasInjectionIn 0 5).and codes_def.toPureFormula)))))

private theorem expanded_def : PureFormula (fun M : Set ZFSet.{u} ↦ fun _ ↦ Expanded M) :=
  PureFormula.ex ((isOmega 0).toPureFormula.and (PureFormula.ex
    ((isNat 2 0).toPureFormula.and (PureFormula.ex (nodes_def.and (PureFormula.ex good_def))))))

private theorem nodes_iff {M : Set ZFSet.{u}} [TransitiveModel M] {R : ZFSet.{u}}
    (hr : R ∈ M) : Nodes M ZFSet.omega (zfNat 2) R ↔ R = rndBinSeqs := by
  constructor
  · intro h
    ext s
    exact ⟨fun hs ↦ mem_finSeqs.mpr ((h _ (trans hr hs)).mp hs),
      fun hs ↦ (h _ (trans rndBinSeqs_mem hs)).mpr (mem_finSeqs.mp hs)⟩
  rintro rfl s _
  exact mem_finSeqs

private theorem expanded_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    Expanded M ↔ ExistsQSetIn M := by
  constructor
  · rintro ⟨_, _, rfl, _, _, rfl, R, hr, hs, X, hx, hu, hf, h⟩
    obtain rfl := (nodes_iff hr).mp hs
    exact ⟨X, hx, hu, fun x h' ↦ mem_cantorRealsIn.mpr ⟨trans hx h', hf x h'⟩, h⟩
  rintro ⟨X, hx, hu, hf, h⟩
  exact ⟨_, omega_mem, rfl, _, trans omega_mem (zfNat_mem_omega 2), rfl, _, rndBinSeqs_mem,
    (nodes_iff rndBinSeqs_mem).mpr rfl, X, hx, hu, fun _ h' ↦ (mem_cantorRealsIn.mp (hf h')).2, h⟩

/-- The same closed sentence expresses existence of an uncountable Q-set
in every transitive model. -/
theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ ExistsQSetIn M) := by
  obtain ⟨φ, hφ⟩ := expanded_def.{0}.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun M _ ↦ ?_⟩
  exact (realize_closeAll (nonempty (M := M)) φ.freeBound φ (Expanded M)
    (hφ M trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem M)).trans (expanded_iff M)

end TopologyByExample.Forcing.LargeQ
