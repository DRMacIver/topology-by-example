/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BorelGuesses.Steps
public import TopologyByExample.Forcing.DenseChains.Souslin
public import TopologyByExample.Forcing.JointProfiles.FiniteSupport
public import TopologyByExample.Forcing.SequentialModels.FarRelationIn
public import TopologyByExample.Forcing.TreeNormality.Extension
import TopologyByExample.Forcing.MillerModels.Grouping
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.SelfTree.Diamond
import TopologyByExample.Forcing.SelfTree.Quotient
import TopologyByExample.Forcing.SequentialModels.FreeModel

/-!
# A Souslin tree, free sequences and missed Borel guesses

Begin with a Souslin tree that projects onto itself. Preserve the tree in an
iteration giving free sequences in every branch extension, and then add a branch.
The even halves above this branch form a Souslin tree. Borel guesses are missed
by the branch extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel CoherentNormality

/-- **Large cardinal characteristics, a Souslin tree and free sequences.** There
are no uncountable `Q`-sets, Borel guesses are missed, and every splitting relation
of being far has a free sequence. -/
theorem exists_all_large_free :
    ∃ N : CTM.{u}, (withTree false false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
      MillerGroupingIn N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      TowerFamily.LargeTowerFamilyIn N.carrier ∧ DenseChain.PrincipleIn N.carrier := by
  obtain ⟨M, hL, hGCH, -, hdia⟩ := exists_ctm_constructible.{u}
  obtain ⟨S, hS, hT, hm, hπ⟩ := SelfTree.exists_tree hdia
  obtain ⟨V, hSV, hTV, h1, hMA, hCH, hc, hp, hfree⟩ :=
    NamedOrder.exists_ctm_martinAxiomFor_free_of_tree hGCH
      (diamondStatIn_of_satisfies_axL hL) hS hT hm
  have hMAs : MartinAxiomAleph1SigmaCentredIn V.carrier := fun Q hQ ↦
    hMA Q (prod_hasCCC_of_sigmaCentred Q _ hQ (souslinTreePoset_hasCCC S hSV hTV))
  have hSC := ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hMAs hc
  have htc := TowerFamily.towerNumberEqContinuumIn_of_martin hSC
  have ht : ¬ TowerNumberEqAleph1In V.carrier := fun h ↦
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hCH h htc
  obtain ⟨G, hG, -⟩ := exists_generic V (souslinTreePoset S hSV hTV) (ForcingPoset.one_mem_P _)
  let N := V.extend _ hG
  have hVN : TreeExtension V N := .mk hSV hTV hG
  have hT' := SelfTree.exists_souslin hSV hTV (hπ.mono h1) hG
  have hQ := souslinTree_not_existsQSetIn V hSV hTV hG
  have hc' := hVN.continuumEqAleph2In hc
  have hp' := (souslinTree_powerAleph1EqContinuumIn_iff V hSV hTV hG).mpr hp
  have hv := InvariantValues.of_large_bounding (s := false)
    (iff_of_false Bool.false_ne_true
      (mt (souslinTree_splittingNumberEqAleph1In_iff V hSV hTV hG).mp
        (mt splittingNumberEqAleph1In_implies_towerNumberEqAleph1In ht)))
    (mt (souslinTree_boundingNumberEqAleph1In_iff V hSV hTV hG).mp
      (ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMAs))
    (mt (souslinTree_meagreCoveringEqAleph1In_iff V hSV hTV hG).mp
      (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hSC hCH))
  have hcell : (withTree false false true true true true false false).Cell N.carrier :=
    ⟨iff_of_false Bool.false_ne_true (continuumEqAleph2In_implies_not_chIn hc'),
      iff_of_false Bool.false_ne_true (not_not_intro hp'), hv.splitting, hv.bounding,
      hv.dominating, hv.covering, hv.uniformity, hv.borel, hv.partition⟩
  exact ⟨N, hcell.holds hT' hQ (tower hQ) rfl rfl rfl rfl, hc', hfree G hG,
    hVN.treeStep.millerGroupingIn_iff.mpr (millerGroupingIn_of_not_towerNumberEqAleph1In ht),
    hVN.separationPrincipleIn, hVN.unpredictabilityPrincipleIn, hVN.borelGuessesMissedIn,
    DenseChain.of_treeExtension hVN htc hc⟩

end TopologyByExample.Forcing.UniverseProfile
