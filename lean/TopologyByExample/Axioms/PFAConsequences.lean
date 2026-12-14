/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.NSVTower
public import TopologyByExample.Axioms.Independence.PFA
public import TopologyByExample.Forcing.Bridge.Transfer

/-!
# Lean-level consequences of the Proper Forcing Axiom

The forcing library proves implications such as `PFAIn M → OCAAleph1In M` inside every countable
transitive model `M`. By the transfer theorem `satisfies_univ_imp_of_forall_ctm` (a sentence
satisfied by every countable transitive model of ZFC holds in the universe if its hypothesis
does), each becomes an implication between Lean-level statements, through the faithfulness
lemmas that identify the internal axioms evaluated in `Set.univ : Set ZFSet.{0}` with the
Lean-level ones.

## Main results

* `SetTheory.ocaAleph1_of_pfa`: `PFA → OCAAleph1`.
* `SetTheory.not_existsNSVTower_of_pfa`: `PFA → ¬ ExistsNSVTower`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SetTheory

open TopologyByExample.Forcing

/-- The Proper Forcing Axiom implies `OCA(ℵ₁)`. -/
theorem ocaAleph1_of_pfa (h : PFA) : OCAAleph1 :=
  satisfies_ocaAleph1Sentence_univ_iff.mp <|
    satisfies_univ_imp_of_forall_ctm (φ := pfaSentence) (ψ := ocaAleph1Sentence)
      isSentence_pfaSentence isSentence_ocaAleph1Sentence
      (fun M hM => satisfies_ocaAleph1Sentence.mpr
        (pfaIn_implies_ocaAleph1In M (satisfies_pfaSentence.mp hM)))
      (satisfies_pfaSentence_univ_iff.mpr h)

/-- The Proper Forcing Axiom implies that there is no NSV tower. -/
theorem not_existsNSVTower_of_pfa (h : PFA) : ¬ OrdinalCombinatorics.ExistsNSVTower := by
  intro hT
  have key := satisfies_univ_imp_of_forall_ctm (φ := pfaSentence)
    (ψ := ZFFormula.not existsNSVTowerSentence) isSentence_pfaSentence
    (show (ZFFormula.not existsNSVTowerSentence).IsSentence from
      isSentence_existsNSVTowerSentence)
    (fun M hM hT => pfaIn_implies_not_existsNSVTowerIn M (satisfies_pfaSentence.mp hM)
      (satisfies_existsNSVTowerSentence.mp hT))
    (satisfies_pfaSentence_univ_iff.mpr h)
  exact key (satisfies_existsNSVTowerSentence_univ_iff.mpr hT)

end TopologyByExample.SetTheory
