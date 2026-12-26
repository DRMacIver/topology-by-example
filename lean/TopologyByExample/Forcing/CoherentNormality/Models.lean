/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.CoherentNormality.Internal
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.CoherentTree.Models
import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.SouslinExtension.QSet
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.CoherentNormality.Colouring
import TopologyByExample.Forcing.CoherentNormality.SeparationModel

/-!
# A model of the colouring principle and the separation principle

Let `S` be a coherent Souslin tree such that Martin's axiom at `ℵ₁` holds for the posets whose
product with `S` is ccc. In the extension by a branch of `S` the colouring principle and the
separation principle both hold. There is no Souslin tree and no uncountable `Q`-set in this model,
and all the cardinal invariants considered here other than the tower number stay above `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentNormality

open TransitiveModel CoherentTree UniverseProfile

/-- **A model of both principles.** Some countable transitive model satisfies the colouring
principle and the separation principle together with `𝔠 = 2^ℵ₁ = ℵ₂`, has neither a Souslin tree nor
an uncountable `Q`-set, and in it `𝔱 = ℵ₁` while `𝔰`, `𝔟`, `𝔡`, `cov(ℳ)` and `non(ℳ)` are greater
than `ℵ₁`. -/
theorem exists_ctm_colouring_separation :
    ∃ N : CTM.{u}, (withoutTree false false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ColouringPrincipleIn N.carrier ∧
      SeparationPrincipleIn N.carrier := by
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
  have hpK : PowerAleph1EqContinuumIn (N.extend P hG).carrier :=
    (souslinTree_powerAleph1EqContinuumIn_iff N hS hT hG).mpr hp
  have hs : ¬ SplittingNumberEqAleph1In (N.extend P hG).carrier := fun h ↦
    ht (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In
      ((souslinTree_splittingNumberEqAleph1In_iff N hS hT hG).mp h))
  have hb : ¬ BoundingNumberEqAleph1In (N.extend P hG).carrier := fun h ↦
    b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMAs
      ((souslinTree_boundingNumberEqAleph1In_iff N hS hT hG).mp h)
  have hcov : ¬ MeagreCoveringEqAleph1In (N.extend P hG).carrier := fun h ↦
    martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hSC hCH
      ((souslinTree_meagreCoveringEqAleph1In_iff N hS hT hG).mp h)
  have hQ : ¬ ExistsQSetIn (N.extend P hG).carrier := souslinTree_not_existsQSetIn N hS hT hG
  have hsou : ¬ ExistsBinarySouslinTreeIn (N.extend P hG).carrier :=
    not_existsBinarySouslinTreeIn N hS hT hc hMA hG
  have hcK : ContinuumEqAleph2In (N.extend P hG).carrier := by
    have hcc := hc2
    unfold ContinuumEqAleph2In at hcc ⊢
    rw [souslinTree_powersetIn_omega_eq N hS hT hG, ccc_aleph2In_eq N P hP hG]
    exact ⟨(souslinTree_hasInjectionIn_iff N hS hT hG aleph2In_mem (powersetIn_mem omega_mem)).mpr
      hcc.1, (souslinTree_hasInjectionIn_iff N hS hT hG (powersetIn_mem omega_mem)
        aleph2In_mem).mpr hcc.2⟩
  have h0 := continuumEqAleph2In_implies_not_chIn hcK
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hcov
  have hpart := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨N.extend P hG, holds_of_cell ?_ (by simp [withoutTree, hsou])
    (by simp [withoutTree, withTree, hQ]) (tower hQ) rfl rfl, hcK,
    colouringPrincipleIn_extend hc hMA hG, separationPrincipleIn_extend hS hT hG⟩
  constructor <;> simp [withoutTree, withTree, *]

end TopologyByExample.Forcing.CoherentNormality
