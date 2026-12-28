/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.SortedLift
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.Ground
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Boolean.Steps
import TopologyByExample.Forcing.IndependentSplitting.Reals
import TopologyByExample.Forcing.IndependentSplitting.Rows
import TopologyByExample.Forcing.IndependentSplitting.Splitting
import TopologyByExample.Forcing.JointProfiles.FiniteSupport
import TopologyByExample.Forcing.RandomTreeIteration.SmallNumbers
import TopologyByExample.Forcing.SouslinPair.Coherent

/-!
# Refined splitting with no uncountable Q-set

Interleave Cohen stages, avoiding orders and the sorted orders with countable
traces whose product with a fixed coherent Souslin tree is ccc. To obtain
a large splitting number, add a Laver-Prikry stage after each limit. Put
the tree last to read off the splitting number and see that neither Souslin
trees nor uncountable Q-sets survive. Put it first to build a tree of
splitting reals with refinements.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel UniverseProfile IndependentSplitting Sorted

/-- The two forcing steps work over every ground with GCH and diamond, with either
value of the splitting number. -/
theorem builds_refinedSplitting_noTree_of_splitting (small : Bool) :
    CTM.Builds.{u} Signed.Ground fun N ↦
    (withoutTree false small true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ RefinedSplittingIn N.carrier := by
  refine ⟨1, ?_⟩
  rintro M ⟨hg, hd⟩
  obtain ⟨S, hS, ht, hm⟩ := SouslinPair.diamondIn_exists_merging_souslin hd
  have hc := CoherentTree.coherent_of_merging hS ht hm
  have hCH := gchIn_implies_chIn hg
  obtain ⟨raw, hr, hrf, -⟩ := exists_fsBookkeeping_of_gch hg
  obtain ⟨E, -⟩ := exists_setup M hr hrf
  have hpow := hg _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
  obtain ⟨B, hB, hu, hv⟩ : ∃ B : Book M, TreeSteps E S B small ∧
      B.SchedulesNames (SomeSet AdmitsSort) S ∧ B.Visits (avoiding E) := by
    cases small
    · obtain ⟨B, hB, hu, hv⟩ := exists_pairedSteps hCH hpow E true
        (Φ := SomeSet AdmitsSort) pureFormula_admitsSort.ex hS
      exact ⟨B, .inr ⟨Bool.false_ne_true, hB⟩, hu rfl, hv⟩
    obtain ⟨B, hB, hu, hv⟩ := exists_sortedSteps hpow E true
      (L := avoiding E) (Avoid.followable_alwaysCopy M hCH E.codes.B_mem)
      (Φ := SomeSet AdmitsSort) pureFormula_admitsSort.ex hS
    exact ⟨B, .inl ⟨rfl, hB⟩, hu rfl, hv⟩
  refine CTM.Recipe.split (souslinTreePoset S hS ht) (souslinTreePoset_splits hS ht) ?_
  intro b hb
  obtain ⟨C, hl, hC⟩ := hB.stages.exists_lift hS ht (fun _ ↦ hB.good) hb
  have hCH' := (souslinTree_chIn_iff M hS ht hb).mpr hCH
  refine CTM.Next.recipe (CTM.Next.of_change (M.extend _ hb) (C.poset C.index_top)
    (fun h ↦ continuumEqAleph2In_implies_not_chIn h.2.1 hCH') ?_)
  intro G hG
  obtain ⟨hG', hb', he⟩ := hl.top hG
  have hsplit := hB.refinedSplittingIn hl hG' hG hC hCH hd hCH'
  rw [he] at hsplit ⊢
  have hs : small ↔ SplittingNumberEqAleph1In (M.extend _ hG').carrier := by
    rcases hB with ⟨hsmall, hs⟩ | ⟨hn, hp⟩
    · exact iff_of_true hsmall (hs.of_admitsSort.splittingNumberEqAleph1In hG' hCH)
    exact iff_of_false hn (hp.of_admitsSort.limitPairs.not_splittingNumberEqAleph1In hCH hd hG')
  obtain ⟨hn, hcov⟩ := not_bounding_and_not_meagreCovering M B.mem B.func hCH
    E.codes.B_mem (hv _ bad_mem) hG'
  obtain ⟨hcont, hp⟩ := Book.cardinals_of_not_meagreCovering hg hG' hcov
  have ht' := HechlerSouslin.stage_souslin B.mem B.func hB.stages hS ht B.index_top hG'
  obtain ⟨hstep, hrow⟩ := holds_withoutTree_souslinTree (subset_genericExtension _ hG'.one_mem hS)
    ht' hcont hp hs hn hcov hb' (hB.noTree hS ht hc hu hG' hb')
  exact ⟨hrow, hstep.continuumEqAleph2In hcont, hsplit⟩

/-- Refined splitting with large bounding number, no Souslin trees, no uncountable
Q-sets and either value of the splitting number. -/
theorem exists_ctm_refinedSplitting_noTree_of_splitting (small : Bool) :
    ∃ N : CTM.{u}, (withoutTree false small true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ RefinedSplittingIn N.carrier :=
  (Signed.byRecipe (builds_refinedSplitting_noTree_of_splitting small)).exists_model

assert_standard_axioms exists_ctm_refinedSplitting_noTree_of_splitting

/-- The construction with a surviving ground-model splitting family. -/
theorem builds_refinedSplitting_noTree : CTM.Builds.{u} Signed.Ground fun N ↦
    (withoutTree false true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ RefinedSplittingIn N.carrier :=
  builds_refinedSplitting_noTree_of_splitting true

/-- Refined splitting when `𝔰 = ℵ₁ < 𝔟`, without Souslin trees or uncountable Q-sets. -/
theorem exists_ctm_refinedSplitting_noTree :
    ∃ N : CTM.{u}, (withoutTree false true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ RefinedSplittingIn N.carrier :=
  exists_ctm_refinedSplitting_noTree_of_splitting true

assert_standard_axioms exists_ctm_refinedSplitting_noTree

end TopologyByExample.Forcing.EfimovSpace
