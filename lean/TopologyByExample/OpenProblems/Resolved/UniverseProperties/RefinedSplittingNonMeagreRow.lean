/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.Bridge
public import TopologyByExample.Forcing.RandomSplitting.QSetRow
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TreeSplittingRule
import TopologyByExample.Forcing.EfimovSpace.Model

/-!
# Systems of nodes with refinements in the iteration with coding

The coding iteration gives stationary covering along each branch. The general
separation argument for systems of nodes then provides the refinements.

* `IsCodingSetup.refinedSplittingIn`;
* `exists_ctm_refinedSplitting_nonMeagre_qSet`: the model with its profile;
* `exists_sentence_refutes_nonMeagre`: a sentence which holds in the model and refutes the
  properties `A`, `B` and `K` of the universe.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel Book CccPrecaliber IndependentSplitting Runs UniverseProfile
open _root_.TopologyByExample.Forcing.EfimovTree

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {V : Set ZFSet.{u}} [TransitiveModel V]
  {e b₀ c raw E L W : ZFSet.{u}}

/-- **The last model of the iteration with coding has a system of nodes with refinements.** -/
theorem _root_.TopologyByExample.IndependentSplitting.IsCodingSetup.refinedSplittingIn
    (S : IsCodingSetup M V e b₀ c raw E L W) (hB : IsCodingBook raw E L W B)
    (hV : CHIn V) (hCH : CHIn M.carrier) (hG : IsGeneric (B.poset B.index_top) G) :
    RefinedSplittingIn (M.extend _ hG).carrier := by
  obtain ⟨I, hM, hIe⟩ := S.exists_isNodeModel hB hG hCH
  refine refinedSplittingIn_of_separates hG hM
    (separates_of_stationaryCovering hG S.indexing hIe ?_)
  exact fun _ hs hsO ↦ S.stationaryCoveringIn_dataSet hB hV hG hs hsO (empty_mem _)
    empty_subset_aleph1

/-- **The full row.** There is a model with the full profile of the row in which `𝔠 = ℵ₂`, the
independent splitting principle holds and there is a system of nodes with refinements. -/
theorem exists_ctm_refinedSplitting_nonMeagre_qSet :
    ∃ N : CTM.{u}, (withQSet true false true true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ IndependentSplittingIn N.carrier ∧
        RefinedSplittingIn N.carrier := by
  obtain ⟨M₀, M, e, d, c, raw, C, L, D, B, G, hG, S, hB, hCH₀, hGCH, hN, hc⟩ :=
    exists_ctm_codingIteration_profile.{u}
  exact ⟨_, hN, hc, S.independentSplittingIn hB hCH₀ hG,
    S.refinedSplittingIn hB hCH₀ (gchIn_implies_chIn hGCH) hG⟩

/-- **The failure of `A`, `B` and `K` with `non(ℳ) = ℵ₁` and an uncountable `Q`-set.** Some closed
sentence refutes `A`, `B` and `K` if it holds in the universe, and it holds in a model with a
Souslin tree, an uncountable `Q`-set, `𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `𝔡 = cov(ℳ) = 𝔠 = ℵ₂`. -/
theorem exists_sentence_refutes_nonMeagre : ∃ φ : ZFFormula, φ.IsSentence ∧
    (Satisfies (Set.univ : Set ZFSet.{0}) φ →
      ¬ UniverseProperty.A ∧ ¬ UniverseProperty.B ∧ ¬ UniverseProperty.K) ∧
    ∃ N : CTM.{0}, (withQSet true false true true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Satisfies N.carrier φ := by
  obtain ⟨φ, hφ, h⟩ := RefinedSplittingIn.exists_sentence
  refine ⟨φ, hφ, fun hu ↦ ?_, ?_⟩
  · have ht := ((h _).mp hu).treeSplitting
    exact ⟨UniverseRules.treeSplitting_imp_not_A ht, UniverseRules.treeSplitting_imp_not_B ht,
      UniverseRules.treeSplitting_imp_not_K ht⟩
  · obtain ⟨N, hN, hc, -, hR⟩ := exists_ctm_refinedSplitting_nonMeagre_qSet.{0}
    exact ⟨N, hN, hc, (h _).mpr hR⟩

end TopologyByExample.Forcing.EfimovSpace
