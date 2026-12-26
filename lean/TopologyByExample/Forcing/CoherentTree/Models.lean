/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Martin
public import TopologyByExample.Forcing.SouslinExtension.Profile
import TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.SouslinExtension.QSet
import TopologyByExample.Forcing.MixedIteration.Book

/-!
# Souslin's hypothesis without uncountable Q-sets and with large cardinal invariants

Over a constructible model, a finite support iteration gives a model of Martin's axiom at ℵ₁ for
the posets whose product with a fixed coherent Souslin tree is ccc. Forcing with the tree then
destroys all Souslin trees and all uncountable `Q`-sets, and keeps the values of the cardinal
invariants. No large cardinal is used.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel
open FilteredBook (exists_book)

/-- **Martin's axiom for a coherent Souslin tree.** There is a model with a coherent Souslin tree in
which `𝔠 = 2^ℵ₁ = ℵ₂` and Martin's axiom at ℵ₁ holds for the posets whose product with the tree is
ccc. -/
theorem exists_ctm_martinAxiomFor_coherent :
    ∃ (N : CTM.{u}) (S : ZFSet.{u}) (hS : S ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier S),
      Coherent S ∧ MartinAxiomFor N.carrier (b3SouslinTreePoset S hS hT) ∧ ¬ CHIn N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, -, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  obtain ⟨S, hS, hT, hm⟩ := SouslinPair.diamondIn_exists_merging_souslin hD
  let T := b3SouslinTreePoset S hS hT
  have hTc : HasCCC M.carrier T := b3SouslinTreePoset_hasCCC S hS hT
  obtain ⟨θ, Λ, f, g, hC⟩ := exists_isCode T (souslinTree_empty_and_inj hS hT).2
  obtain ⟨b, hb, hbf, hgood, hhit⟩ := exists_book hGCH (definable3_twistGood hC.mem')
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
  exact ⟨M.extend P hG, S, hs hS, hTN, coherent_of_merging hS hT hm, hMA, hCH, ⟨h2, h0⟩,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      h1 h2⟩

/-- **Souslin's hypothesis without uncountable Q-sets and with large cardinal invariants.** There
is a model of `𝔠 = 2^ℵ₁ = ℵ₂` with no Souslin tree and no uncountable `Q`-set, in which none of the
splitting number, the bounding number and the covering number of the meagre ideal is `ℵ₁`. -/
theorem exists_ctm_noSouslin_noQSet :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      ¬ SplittingNumberEqAleph1In N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ MeagreCoveringEqAleph1In N.carrier ∧ ¬ ExistsQSetIn N.carrier ∧
      ¬ ExistsBinarySouslinTreeIn N.carrier := by
  obtain ⟨N, S, hS, hT, hc, hMA, hCH, hc2, hp⟩ := exists_ctm_martinAxiomFor_coherent.{u}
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
  refine ⟨N.extend P hG, ?_, (souslinTree_powerAleph1EqContinuumIn_iff N hS hT hG).mpr hp,
    fun h ↦ ht (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In
      ((souslinTree_splittingNumberEqAleph1In_iff N hS hT hG).mp h)),
    fun h ↦ b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMAs
      ((souslinTree_boundingNumberEqAleph1In_iff N hS hT hG).mp h),
    fun h ↦ martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hSC hCH
      ((souslinTree_meagreCoveringEqAleph1In_iff N hS hT hG).mp h),
    souslinTree_not_existsQSetIn N hS hT hG, not_existsBinarySouslinTreeIn N hS hT hc hMA hG⟩
  have hcc := hc2
  unfold ContinuumEqAleph2In at hcc ⊢
  rw [souslinTree_powersetIn_omega_eq N hS hT hG, ccc_aleph2In_eq N P hP hG]
  exact ⟨(souslinTree_hasInjectionIn_iff N hS hT hG aleph2In_mem (powersetIn_mem omega_mem)).mpr
    hcc.1, (souslinTree_hasInjectionIn_iff N hS hT hG (powersetIn_mem omega_mem)
      aleph2In_mem).mpr hcc.2⟩

end TopologyByExample.Forcing.CoherentTree
