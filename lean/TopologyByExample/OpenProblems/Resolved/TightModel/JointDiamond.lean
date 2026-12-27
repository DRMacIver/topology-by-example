/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Diamond
public import TopologyByExample.OpenProblems.Resolved.TightModel.Joint
import TopologyByExample.Forcing.CoherentTree.Models

/-!
# Higher diamond in the tree model

Transfer higher diamond twice, first through the finite support iteration
and then through the Souslin tree. The proof of the ground model assertion
adapts the restricted Martin axiom construction in Forcing.CoherentTree.Models
by Claude (Anthropic's AI model) under the direction of David R. MacIver,
as used for merging trees in TreeIncidence.Models by Deklan Webster.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.TightReflection

open Forcing Forcing.TransitiveModel Forcing.CoherentTree

/-- The last forcing is small enough to preserve all the large diamond instances. -/
theorem tree_aboveTwo (N : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (b3SouslinTreePoset S hS hT) G) (hd : HighDiamond.AboveTwo N.carrier) :
    HighDiamond.AboveTwo (N.extend _ hG).carrier :=
  HighDiamond.transfer N _ (hasInjectionIn_trans hS aleph1In_mem aleph2In_mem
    (souslinTree_empty_and_inj hS hT).2 (hasInjectionIn_of_subset aleph1In_mem
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))) hG hd

private theorem ground :
    ∃ (N : CTM.{u}) (S : ZFSet.{u}) (hS : S ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier S),
      HighDiamond.AboveTwo N.carrier ∧
      MartinAxiomFor N.carrier (b3SouslinTreePoset S hS hT) ∧ ¬ CHIn N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, hL, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  obtain ⟨S, hS, hT, -⟩ := SouslinPair.diamondIn_exists_merging_souslin hD
  obtain ⟨P, -, hPi, h⟩ := CoherentTree.exists_martinAxiomFor_extension M hGCH hS hT
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨hSN, hTN, hMA, hCH, hc, hp⟩ := h G hG
  exact ⟨M.extend P hG, S, hSN, hTN, HighDiamond.from_constructible M hL P hPi hG, hMA, hCH, hc, hp⟩

/-- A common model for the two lower bounds, both tree principles, the
power equalities and the higher diamond instances. -/
theorem jointDiamond :
    ∃ M : CTM.{0}, Satisfies M.carrier arithmeticConsistent.sentence ∧
      Satisfies M.carrier HighDiamond.consistent.sentence := by
  obtain ⟨N, S, hS, hT, hd, hMA, hCH, hc2, hpow⟩ := ground.{0}
  let P := b3SouslinTreePoset S hS hT
  have hP : HasCCC N.carrier P := b3SouslinTreePoset_hasCCC S hS hT
  have hMAs : b3MAaleph1SigmaCentred N.carrier := fun Q hQ ↦
    hMA Q (b3_prod_hasCCC_of_sigmaCentred Q _ hQ hP)
  have hSC := b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hMAs hc2
  have ht : ¬ TowerNumberEqAleph1In N.carrier := fun h ↦
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hCH h
      (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
        (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hSC))
  obtain ⟨G, hG, -⟩ := exists_generic N P P.one_mem_P
  refine ⟨N.extend P hG, satisfies_arithmetic N hS hT hG
    (b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMAs)
    (fun h ↦ ht (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In h)) hc2 hpow, ?_⟩
  exact HighDiamond.satisfies (tree_aboveTwo N hS hT hG hd)

/-- The joint certificate through the finite support construction. -/
def arithmeticDiamondConsistent : ConsistentWithZFC (TreeArithmetic ∧ HigherDiamond) :=
  arithmeticConsistent.and HighDiamond.consistent jointDiamond

end TopologyByExample.TightReflection
