/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.FiniteSupport
public import TopologyByExample.Forcing.SequentialModels.FarRelationIn
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import TopologyByExample.Forcing.Examples.MartinAxiomConsequences
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.SequentialModels.FreeModel

/-!
# The model before the last step

The model with free sequences for all splitting relations of being far is an extension `V[b]` by a
branch of a Souslin tree `S`. We record the profile of `V` as well. In `V` the tower number is
greater than `ℵ₁`, so there is an uncountable `Q`-set, and `S` is a Souslin tree. In `V[b]` there
is neither.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel

/-- **The model before and after forcing with the tree.** In `V` we have `𝔱 > ℵ₁`, `𝔠 = ℵ₂` and a
Souslin tree `S`. After forcing with `S` there are free sequences for all splitting relations of
being far, no Souslin trees and no uncountable `Q`-sets, and `𝔰`, `𝔟`, `𝔡`, `cov(ℳ)` and `non(ℳ)`
are greater than `ℵ₁`. -/
theorem exists_largeTowerNumber_tree_free :
    ∃ (V : CTM.{u}) (S : ZFSet.{u}) (hS : S ∈ V.carrier) (hT : IsBinarySouslinTreeIn V.carrier S),
      (largeTowerNumber false).Holds V.carrier ∧ ContinuumEqAleph2In V.carrier ∧
      CoherentTree.MartinAxiomFor V.carrier (b3SouslinTreePoset S hS hT) ∧
      ∀ b (hb : IsGeneric (b3SouslinTreePoset S hS hT) b),
        (withoutTree false false true true true true false false).Holds (V.extend _ hb).carrier ∧
          ContinuumEqAleph2In (V.extend _ hb).carrier ∧
          SplittingFarHasFreeSequenceIn (V.extend _ hb).carrier := by
  obtain ⟨V, S, hS, hT, hco, hMA, hCH, hc, hp, hfree⟩ :=
    NamedOrder.exists_ctm_martinAxiomFor_free.{u}
  have hMAs : b3MAaleph1SigmaCentred V.carrier := fun Q hQ ↦
    hMA Q (b3_prod_hasCCC_of_sigmaCentred Q _ hQ (b3SouslinTreePoset_hasCCC S hS hT))
  have hSC := b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hMAs hc
  have ht : ¬ TowerNumberEqAleph1In V.carrier := fun h ↦
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hCH h
      (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
        (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hSC))
  have hcov := martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hSC hCH
  have hTr : ExistsBinarySouslinTreeIn V.carrier := ⟨S, hS, hT⟩
  refine ⟨V, S, hS, hT, holds_largeTowerNumber ht hcov
    (fun h ↦ martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn h hTr) false
      (iff_of_false Bool.false_ne_true (not_not_intro hTr)), hc, hMA, fun b hb ↦ ?_⟩
  obtain ⟨hL, h⟩ := holds_withoutTree_souslinTree (s := false) hS hT hc hp
    (iff_of_false Bool.false_ne_true
      (mt splittingNumberEqAleph1In_implies_towerNumberEqAleph1In ht))
    (b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMAs) hcov hb
    (CoherentTree.not_existsBinarySouslinTreeIn V hS hT hco hMA hb)
  exact ⟨h, hL.continuumEqAleph2In hc, hfree b hb⟩

end TopologyByExample.Forcing.UniverseProfile
