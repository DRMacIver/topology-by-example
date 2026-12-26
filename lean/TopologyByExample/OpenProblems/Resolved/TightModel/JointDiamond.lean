/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Joint
public import TopologyByExample.OpenProblems.Resolved.TightModel.Diamond
import TopologyByExample.Forcing.SouslinPair.Coherent
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.RandomExtension.Borel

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
  let T := b3SouslinTreePoset S hS hT
  have hTc : HasCCC M.carrier T := b3SouslinTreePoset_hasCCC S hS hT
  obtain ⟨θ, Λ, f, g, hC⟩ := exists_isCode T (souslinTree_empty_and_inj hS hT).2
  obtain ⟨b, hb, hbf, hgood, hhit⟩ := FilteredBook.exists_book hGCH (definable3_twistGood hC.mem')
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  have hst : StagesProdCCC hb hbf T := stagesProdCCC_of_twistGood hb hbf hC hgood
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let N := (M.extend P hG).carrier
  have hs : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hTN : IsBinarySouslinTreeIn N S :=
    b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M P hS hT
      (fsIter_prod_hasCCC hb hbf hTc hst _ hκ) hG
  have hMA : MartinAxiomFor N (b3SouslinTreePoset S (hs hS) hTN) :=
    martinAxiomFor_extension hb hbf hC hTc hst hhit hG
  have hMAs : b3MAaleph1SigmaCentred N := fun Q hQ ↦
    hMA Q (b3_prod_hasCCC_of_sigmaCentred Q _ hQ (b3SouslinTreePoset_hasCCC S (hs hS) hTN))
  have hCH : ¬ CHIn N := fun h ↦
    b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMAs
      (chIn_implies_boundingNumberEqAleph1In h)
  have h2 : HasInjectionIn N (aleph2In N) (powersetIn N ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hCH
  obtain ⟨h0, h1, -⟩ := ccc_aleph2_poset_cardinal_bounds M P hccc hasInjectionIn_fsDomain_aleph2
    hGCH hG
  exact ⟨M.extend P hG, S, hs hS, hTN, HighDiamond.from_constructible M hL P
    hasInjectionIn_fsDomain_aleph2 hG, hMA, hCH, ⟨h2, h0⟩,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      h1 h2⟩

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
