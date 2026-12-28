/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.Consistent
public import TopologyByExample.Forcing.SequentialModels.FarRelation
public import TopologyByExample.Forcing.UniverseSpectrum.TreeSentences.Sentences
public import TopologyByExample.Theorems.QSetExtent
import TopologyByExample.Forcing.ProperTreeAxiom.FreeSequences
import TopologyByExample.Forcing.SequentialModels.QSetSentence
import TopologyByExample.Forcing.Universe.QSet

/-!
# Sequential compactness under the proper forcing axiom for a Souslin tree

The axiom implies that every splitting relation of being far has a free sequence of length `ω₁`.
Hence countably tight compact Hausdorff spaces are sequentially compact. The axiom also gives an
uncountable `Q`-set. All this is consistent with `𝔠 = ℵ₂` relative to a supercompact cardinal.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample

open Forcing CardinalCharacteristics SetTheory

/-- **The proper forcing axiom for a Souslin tree gives free sequences** for all splitting relations
of being far. -/
theorem SetTheory.ProperTreeAxiom.splittingFarHasFreeSequence (h : SetTheory.ProperTreeAxiom) :
    SplittingFarHasFreeSequence := by
  obtain ⟨φ, hφ, hs⟩ := SplittingFarHasFreeSequenceIn.exists_sentence
  exact splittingFarHasFreeSequenceIn_univ_iff.mp <| (hs Set.univ).mp <|
    satisfies_univ_imp_of_forall_ctm (φ := properTreeSentence) (ψ := φ)
      isSentence_properTreeSentence hφ
      (fun M hM ↦ (hs M.carrier).mpr (properTreePrincipleIn_iff.mp
        (satisfies_properTreeSentence_iff.mp hM)).choose_spec.splittingFarHasFreeSequenceIn)
      (satisfies_properTreeSentence_univ_iff.mpr h)

/-- Under the proper forcing axiom for a Souslin tree every countably tight compact Hausdorff space
is sequentially compact. -/
theorem SetTheory.ProperTreeAxiom.seqCompactSpace (h : SetTheory.ProperTreeAxiom) {X : Type}
    [TopologicalSpace X] [CompactSpace X] [T2Space X] [CountablyTightSpace X] : SeqCompactSpace X :=
  seqCompactSpace_of_splittingFarHasFreeSequence h.splittingFarHasFreeSequence

/-- The proper forcing axiom for a Souslin tree gives an uncountable `Q`-set. -/
theorem SetTheory.ProperTreeAxiom.existsQSet (h : SetTheory.ProperTreeAxiom) :
    ∃ Q : Set (ℕ → Bool), ¬ Q.Countable ∧ IsQSubset Q := by
  obtain ⟨φ, hφ, hs⟩ := UniverseProfile.existsQSet_sentence
  exact existsQSetIn_univ_iff.mp <| (hs Set.univ).mp <|
    satisfies_univ_imp_of_forall_ctm (φ := properTreeSentence) (ψ := φ)
      isSentence_properTreeSentence hφ
      (fun M hM ↦ (hs M.carrier).mpr <| existsQSetIn_of_not_towerNumberEqAleph1In
        (properTreePrincipleIn_iff.mp
          (satisfies_properTreeSentence_iff.mp hM)).choose_spec.not_towerNumberEqAleph1In)
      (satisfies_properTreeSentence_univ_iff.mpr h)

end TopologyByExample
