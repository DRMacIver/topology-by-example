/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Forcing.OstaszewskiModels.Sentence
public import TopologyByExample.OpenProblems.Resolved.SubOstaszewski.Catalogue
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.OstaszewskiModels.Limit
import TopologyByExample.Forcing.OstaszewskiModels.TameCatches
import TopologyByExample.Forcing.OstaszewskiModels.TreeBook
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.RandomTreeIteration.SmallNumbers
import TopologyByExample.Forcing.RandomTreeIteration.Runs
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.Universe.Partition

/-!
# An Ostaszewski space without Souslin trees

Start from the constructible universe of a countable model and iterate with finite supports in `ω₂`
steps, adding an antichain to every tree order without uncountable chains, and generic sequences
which avoid narrow sets. In the last model there is no Souslin tree. All stages are tame, so the
guessing principle for increasing sequences of finite sets survives. It gives a countably compact
sub-Ostaszewski space.

The long constant runs of a Luzin set survive as well, hence `𝔟 = 𝔰 = ℵ₁`, and there is no
uncountable `Q`-set. The arguments for these two statements follow the ones for the iteration of
Souslin trees with the same poset for the reals.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile Hechler Narrow Runs

/-- There is a model of the guessing principle for finite sets without Souslin trees and without
uncountable `Q`-sets in which `𝔟 = 𝔰 = ℵ₁`, `non(ℳ), cov(ℳ) > ℵ₁` and `2^ℵ₀ = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_guess_noSouslin_noQSet :
    ∃ N : CTM.{u}, ExistsGuessIn N.carrier ∧
      ¬ ExistsBinarySouslinTreeIn N.carrier ∧ ¬ ExistsQSetIn N.carrier ∧
      BoundingNumberEqAleph1In N.carrier ∧ SplittingNumberEqAleph1In N.carrier ∧
      ¬ MeagreUniformityEqAleph1In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, -, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hGCH
  have hW := aleph1In_mem (M := M.carrier)
  have hΦ := isFins_finSubsetsIn hW
  have hΦM := finSubsetsIn_mem (M := M.carrier) hW
  obtain ⟨B, hstg, hlast⟩ := exists_tree_book M hGCH
  have htame : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K, Runs.Tame (M.extend _ hK).carrier
        (aleph1In M.carrier) (finSubsetsIn M.carrier (aleph1In M.carrier)) (B.rel hβ K) :=
    fun β hβ _ ↦ (hstg β hβ).2
  let P := B.poset B.index_top
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ B.index_top
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨hST, hnon, hcov⟩ := hlast G hG
  let N := M.extend P hG
  have h1 : aleph1In N.carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  -- The guess of the ground model survives.
  have hguess : ExistsGuessIn N.carrier := by
    obtain ⟨Φ, hΦ₁, S, hS, a, ha, h⟩ := existsGuessIn_of_diamondIn hD
    have he : Φ = finSubsetsIn M.carrier (aleph1In M.carrier) :=
      ZFSet.ext fun y ↦ (h.fins y).trans (hΦ y).symm
    have hMN : M.carrier ⊆ N.carrier := subset_genericExtension _ hG.one_mem
    refine ⟨Φ, hMN hΦ₁, S, hMN hS, a, hMN ha, .of_kept hΦ₁ hS ha h h1 ?_⟩
    exact he ▸ Book.kept_extend hΦM hΦ (hasInjectionIn_finSubsetsIn hW hW isCardinalIn_aleph1In
      omega_subset_aleph1In (hasInjectionIn_refl hW)) htame _ B.index_top G hG
  obtain ⟨hb, hs, hQ⟩ := B.small_of_catches hCH hG fun γ hγ hK r hr E hEm hE hs h ↦
    Book.catches_extend_tame hΦM hΦ questions_mem isCountableIn_questions htame hE
      (B.index_lt hγ) hK hr hEm hs h _ (isOrdinal_aleph2In.isTransitive _ hγ) B.index_top G hG rfl
  obtain ⟨hc, hp⟩ := B.cardinals_of_not_meagreCovering hGCH hG hcov
  exact ⟨N, hguess, hST, hQ, hb, hs, hnon, hcov, hc, hp⟩

/-- **A model with its profile.** The guessing principle for finite sets holds, there is no Souslin
tree and no uncountable `Q`-set, `𝔰 = 𝔟 = ℵ₁`, `𝔡, cov(ℳ), non(ℳ) > ℵ₁` and
`2^ℵ₀ = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_guess_withoutTree :
    ∃ N : CTM.{u}, (withoutTree false true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsGuessIn N.carrier := by
  obtain ⟨M, hg, hST, hQ, hb, hs, hn, hcov, hc, hp⟩ := exists_ctm_guess_noSouslin_noQSet.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd : ¬ DominatingNumberEqAleph1In M.carrier := fun h ↦ hcov
    (dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In h)
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M, holds_of_cell (v := withoutTree false true false true true true false false) ?_
    (by simp [withoutTree, hST]) (by simp [withoutTree, withTree, hQ])
    (UniverseProfile.tower hQ) rfl rfl, hc, hg⟩
  constructor <;> simp [withoutTree, withTree, *]

/-- **It is consistent with ZFC that the guessing principle for finite sets holds and that there is
no Souslin tree.** -/
def escapingGuessNoSouslinConsistent :
    ConsistentWithZFC (EscapingGuess ∧ ¬ SuslinLine.ExistsBinarySouslinTree) where
  sentence := .and escapingGuessSentence (.not existsBinarySouslinTreeSentence)
  isSentence := by
    change max _ _ = 0
    have h : escapingGuessSentence.freeBound = 0 := isSentence_escapingGuessSentence
    rw [h]
    rfl
  faithful := and_congr
    ((satisfies_escapingGuessSentence_iff Set.univ).trans Runs.existsGuessIn_univ_iff)
    (not_congr satisfies_existsBinarySouslinTreeSentence_univ_iff)
  model := by
    obtain ⟨N, hN, -, hg⟩ := exists_ctm_guess_withoutTree.{0}
    exact ⟨N, (satisfies_escapingGuessSentence_iff N.carrier).mpr hg,
      fun h ↦ hN.souslinHypothesis.mp rfl (satisfies_existsBinarySouslinTreeSentence_iff.mp h)⟩

end TopologyByExample.Forcing

namespace TopologyByExample.OpenProblems.SubOstaszewski

open FrontierMined

/-- TBE-OP-4997 follows from the guessing principle for finite sets. -/
theorem op4997_of_escapingGuess (h : EscapingGuess) :
    CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable :=
  op4997_of_exists (existsSubOstaszewskiSpace_of_escapingGuess h)

/-- TBE-OP-4864 follows from the guessing principle for finite sets. -/
theorem op4864_of_escapingGuess (h : EscapingGuess) :
    OtherPropsFrontier10T6AndNotCompactAndCountCompact :=
  op4864_of_exists (existsCountablyCompactSubOstaszewskiSpace_of_escapingGuess h)

end TopologyByExample.OpenProblems.SubOstaszewski
