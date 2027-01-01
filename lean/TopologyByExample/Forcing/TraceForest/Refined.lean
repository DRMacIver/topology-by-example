/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.EfimovSpace.Internal
public import TopologyByExample.Forcing.FilteredReals.Internal
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.HechlerSouslin.Catch
import TopologyByExample.Forcing.IndependentSplitting.Reals
import TopologyByExample.Forcing.IndependentSplitting.Splitting
import TopologyByExample.Forcing.JointProfiles.Category
import TopologyByExample.Forcing.JointProfiles.FiniteSupport
import TopologyByExample.Forcing.TraceForest.Blocks
import TopologyByExample.Forcing.TraceForest.Model

/-!
# Refined splitting in two models with a strict power gap and no Souslin trees

The ground supplies a forest at each stage whose specialisation treats many
names for Souslin trees at once. The Cohen iteration also gives a traced
filtration. Pairing the Cohen blocks with Laver–Prikry orders instead raises
the splitting number, and the avoiding stages raise the bounding number.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.TraceForest

open TransitiveModel UniverseProfile EfimovSpace IndependentSplitting

/-- Small uniformity and large covering, with both a refined splitting system
and a traced filtration in the same model. -/
theorem exists_cohen_refined : ∃ N : CTM.{u},
    (withoutTree true true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ RefinedSplittingIn N.carrier ∧
      TracedFiltrationIn N.carrier := by
  obtain ⟨M, A, h⟩ := exists_ground.{u}
  obtain ⟨S, -⟩ := exists_setup_empty M
  obtain ⟨B, hs, hc, hb, ht⟩ := h.exists_strings_steps S
  obtain ⟨G, hg, -⟩ := exists_generic M _ (B.poset B.index_top).one_mem_P
  have hn := B.meagreUniformity_of_traces h.ch (fun β hβ _ ↦ ht β hβ) hg
  obtain ⟨hp, h2⟩ := h.profile hs hg (.of_small_uniformity hn (hc.not_covering hg))
  exact ⟨_, hp, h2, hb.refinedSplittingIn hg h.ch, Book.TraceSteps.tracedFiltrationIn h.ch
    (B := B) (fun β hβ _ K hk ↦ Or.inl (ht β hβ K hk)) hg⟩

/-- Large splitting and bounding numbers, with a refined splitting system. -/
theorem exists_large_refined : ∃ N : CTM.{u},
    (withoutTree true false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ RefinedSplittingIn N.carrier := by
  obtain ⟨M, A, h, hd⟩ := exists_ground_diamond.{u}
  obtain ⟨S, he⟩ := exists_setup_empty M
  obtain ⟨B, hs, hb, ha⟩ := h.exists_paired_steps S he
  obtain ⟨G, hg, -⟩ := exists_generic M _ (B.poset B.index_top).one_mem_P
  have hsplit := hb.limitPairs.not_splittingNumberEqAleph1In h.ch hd hg
  obtain ⟨hn, hc⟩ := not_bounding_and_not_meagreCovering M B.mem B.func h.ch S.codes.B_mem ha hg
  obtain ⟨hp, h2⟩ := h.profile hs hg
    (.of_large_bounding (iff_of_false Bool.false_ne_true hsplit) hn hc)
  obtain ⟨I, hN, -, hcov⟩ := exists_branchCovers hg h.ch S (fun _ ↦ hb.good)
    (fun _ ↦ hb.sortedAt hg) (fun _ ↦ hb.cohenAt) (fun _ ↦ hb.preservesGenerated hg h.ch hd)
  exact ⟨_, hp, h2, refinedSplittingIn_of_separates hg hN (separates_of_columnCover hg hcov)⟩

assert_standard_axioms exists_cohen_refined
assert_standard_axioms exists_large_refined

end TopologyByExample.Forcing.TraceForest
