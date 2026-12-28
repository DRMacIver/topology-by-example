/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.SortedLift
public import TopologyByExample.Forcing.EfimovSpace.SortedStages
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.Ground
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Boolean.Steps
import TopologyByExample.Forcing.IndependentSplitting.Reals
import TopologyByExample.Forcing.IndependentSplitting.Rows
import TopologyByExample.Forcing.JointProfiles.FiniteSupport
import TopologyByExample.Forcing.RandomTreeIteration.SmallNumbers
import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.UniverseSpectrum.Joint.MathiasPair

/-!
# Refined splitting with no uncountable Q-set

Interleave Cohen stages, avoiding orders and the sorted orders with countable
traces whose product with a fixed coherent Souslin tree is ccc. Put the tree
last to see that neither Souslin trees nor uncountable Q-sets survive. Put
it first to build a tree of splitting reals with refinements.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel UniverseProfile IndependentSplitting Sorted

/-- The two forcing steps work over every ground with GCH and diamond. -/
theorem builds_refinedSplitting_noTree : CTM.Builds.{u} Signed.Ground fun N ↦
    (withoutTree false true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ RefinedSplittingIn N.carrier := by
  refine ⟨1, ?_⟩
  rintro M ⟨hg, hd⟩
  obtain ⟨S, hS, ht, hm⟩ := SouslinPair.diamondIn_exists_merging_souslin hd
  have hc := CoherentTree.coherent_of_merging hS ht hm
  have hCH := gchIn_implies_chIn hg
  obtain ⟨raw, hr, hrf, -⟩ := exists_fsBookkeeping_of_gch hg
  obtain ⟨E, -⟩ := exists_setup M hr hrf
  obtain ⟨B, hB, hu, hv⟩ := exists_sortedSteps
    (hg _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In) E true
    (L := avoiding E) (Avoid.followable_alwaysCopy M hCH E.codes.B_mem)
    (Φ := SomeSet AdmitsSort) pureFormula_admitsSort.ex hS
  change TreeSteps E S B at hB
  refine CTM.Recipe.prepend (souslinTreePoset S hS ht)
    (fun _ hb ↦ Signed.strict_souslin hS ht hb) ?_
  intro b hb
  obtain ⟨C, hl, E', hC⟩ := hB.lift hS ht hb
  have hCH' := (souslinTree_chIn_iff M hS ht hb).mpr hCH
  refine CTM.Next.recipe (CTM.Next.of_change (M.extend _ hb) (C.poset C.index_top)
    (fun h ↦ continuumEqAleph2In_implies_not_chIn h.2.1 hCH') ?_)
  intro G hG
  have hsplit := hC.refinedSplittingIn hG hCH'
  obtain ⟨hG', hb', he⟩ := hl.top hG
  rw [he] at hsplit ⊢
  have hs := hB.sorted.splittingNumberEqAleph1In hG' hCH
  obtain ⟨hn, hcov⟩ := not_bounding_and_not_meagreCovering M B.mem B.func hCH
    E.codes.B_mem (hv _ bad_mem) hG'
  obtain ⟨hcont, hp⟩ := Book.cardinals_of_not_meagreCovering hg hG' hcov
  have ht' := HechlerSouslin.stage_souslin B.mem B.func hB.stages hS ht B.index_top hG'
  obtain ⟨hstep, hrow⟩ := holds_withoutTree_souslinTree (subset_genericExtension _ hG'.one_mem hS)
    ht' hcont hp (iff_of_true rfl hs) hn hcov hb' (hB.noTree hS ht hc (hu rfl) hG' hb')
  exact ⟨hrow, hstep.continuumEqAleph2In hcont, hsplit⟩

/-- Refined splitting when `𝔰 = ℵ₁ < 𝔟`, without Souslin trees or uncountable Q-sets. -/
theorem exists_ctm_refinedSplitting_noTree :
    ∃ N : CTM.{u}, (withoutTree false true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ RefinedSplittingIn N.carrier :=
  (Signed.byRecipe builds_refinedSplitting_noTree).exists_model

assert_standard_axioms exists_ctm_refinedSplitting_noTree

end TopologyByExample.Forcing.EfimovSpace
