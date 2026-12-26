/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.OCAReduction
public import TopologyByExample.Theorems.CompletelyNormalTightness
public import TopologyByExample.Forcing.ProperTreeAxiom.Consistent
import TopologyByExample.Axioms.ProperTreeAxiom.Consequences
import TopologyByExample.Forcing.ProperTreeAxiom.OpenColouringAxiom

/-!
# Consequences of the proper forcing axiom for a Souslin tree

The axiom implies the open colouring axiom. Hence every separable completely normal compact
Hausdorff space is countably tight, although there is a Souslin tree and `ℵ₁ < 𝔱`. All this is
consistent with `𝔠 = ℵ₂` relative to a supercompact cardinal.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample

open Forcing CardinalCharacteristics SetTheory

/-- The proper forcing axiom for a Souslin tree implies the open colouring axiom for sets of
reals. -/
theorem SetTheory.ProperTreeAxiom.ocaBaire (h : SetTheory.ProperTreeAxiom) : SetTheory.OCABaire :=
  satisfies_ocaSentence_univ_iff.mp <|
    satisfies_univ_imp_of_forall_ctm (φ := properTreeSentence) (ψ := ocaSentence)
      isSentence_properTreeSentence isSentence_ocaSentence
      (fun _ hM ↦ satisfies_ocaSentence.mpr
        (properTreePrincipleIn_iff.mp (satisfies_properTreeSentence_iff.mp hM)).choose_spec.ocaIn)
      (satisfies_properTreeSentence_univ_iff.mpr h)

/-- **The proper forcing axiom for a Souslin tree implies the open colouring axiom.** -/
theorem SetTheory.ProperTreeAxiom.oca (h : SetTheory.ProperTreeAxiom) : SetTheory.OCA :=
  SetTheory.oca_of_ocaBaire h.ocaBaire

/-- The axiom implies the open colouring axiom for sets of reals of size `ℵ₁`. -/
theorem SetTheory.ProperTreeAxiom.ocaAleph1 (h : SetTheory.ProperTreeAxiom) :
    SetTheory.OCAAleph1 :=
  SetTheory.ocaAleph1_of_ocaBaire h.ocaBaire

/-- **Tightness.** Under the proper forcing axiom for a Souslin tree every separable completely
normal compact Hausdorff space is countably tight. -/
theorem SetTheory.ProperTreeAxiom.separableCompletelyNormalTightness
    (h : SetTheory.ProperTreeAxiom) : SeparableCompletelyNormalTightness :=
  separableCompletelyNormalTightness_of_ocaAlephOne h.ocaAleph1

/-- **One model.** Relative to a supercompact cardinal it is consistent that the proper forcing
axiom for a Souslin tree holds, there is a Souslin tree, `ℵ₁ < 𝔱`, `2^ℵ₁ = 𝔠 = ℵ₂`, the open
colouring axiom holds, and every separable completely normal compact Hausdorff space is countably
tight. -/
noncomputable def Forcing.properTreeAxiomTightConsistent : ConsistentRelativeToSupercompact
    (SetTheory.ProperTreeAxiom ∧ SuslinLine.ExistsBinarySouslinTree ∧ ℵ₁ < towerNumber ∧
      2 ^ ℵ₁ = 𝔠 ∧ 𝔠 = ℵ_ 2 ∧ SetTheory.OCA ∧ SeparableCompletelyNormalTightness) where
  sentence := properTreeAxiomAleph2Consistent.sentence
  isSentence := properTreeAxiomAleph2Consistent.isSentence
  faithful := properTreeAxiomAleph2Consistent.faithful.trans
    ⟨fun ⟨h, hp, hc⟩ ↦ ⟨h, h.existsBinarySouslinTree, h.aleph_one_lt_towerNumber, hp, hc, h.oca,
      h.separableCompletelyNormalTightness⟩, fun ⟨h, _, _, hp, hc, _⟩ ↦ ⟨h, hp, hc⟩⟩
  model := properTreeAxiomAleph2Consistent.model

end TopologyByExample
