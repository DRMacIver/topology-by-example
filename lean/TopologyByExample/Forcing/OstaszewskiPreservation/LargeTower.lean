/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SubOstaszewski.Internal
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.MixedIteration.Base
import TopologyByExample.Forcing.MixedIteration.Souslin
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.SubOstaszewski.Construct
import TopologyByExample.Forcing.OstaszewskiPreservation.Antichain
import TopologyByExample.Forcing.OstaszewskiPreservation.Discrete
import TopologyByExample.Forcing.OstaszewskiPreservation.KeepBook
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a

/-!
# A dense system of neighbourhoods with a large tower number and without Souslin trees

Start from the constructible universe of a countable model with a dense system of neighbourhoods and
iterate all posets of size `ℵ₁` which keep the system. The σ-centred posets and the posets of finite
antichains of Souslin trees are among them. So in the last model `𝔱 > ℵ₁`, there is no Souslin
tree, and the system is dense. As `MA(ℵ₁)` refutes dense systems, it fails.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel SubOstaszewski

/-- There is a model of Martin's axiom for `σ`-centred posets with a dense system of neighbourhoods
and continuum `ℵ₂`, without Souslin trees, in which Martin's axiom fails at `ℵ₁`. -/
theorem exists_ctm_denseSystem_noSouslin :
    ∃ N : CTM.{u}, ExistsDenseSystemIn N.carrier ∧ MartinAxiomSigmaCentredIn N.carrier ∧
      ¬ ExistsBinarySouslinTreeIn N.carrier ∧ ¬ MartinAxiomAleph1In N.carrier ∧
      ¬ CHIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, -, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  obtain ⟨T, hT, hTd⟩ := existsDenseSystemIn_of_diamondIn hD
  obtain ⟨B, hB⟩ := exists_keep_book M hGCH hT hTd
  let P := B.poset B.index_top
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ B.index_top
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  obtain ⟨hTN, hMA⟩ := hB G hG
  have hTN' : T ∈ N.carrier := subset_genericExtension P hG.one_mem hT
  have hdN : ExistsDenseSystemIn N.carrier := ⟨T, hTN', hTN⟩
  have hsc : b3MAaleph1SigmaCentred N.carrier := fun Q hQs hQ 𝒟 h𝒟 h𝒟i h𝒟d ↦
    hMA Q hQ (keeps_of_isSigmaCentredIn hTN.2.2.2 hQs) 𝒟 h𝒟 h𝒟i h𝒟d
  have hST : ¬ ExistsBinarySouslinTreeIn N.carrier := by
    rintro ⟨S, hS, hSS⟩
    obtain ⟨Q, hQ, hQk, -, 𝒟, h𝒟, h𝒟i, h𝒟d, hno⟩ := Runs.exists_antichain_poset hS hSS
    obtain ⟨H, hH, hHQ, -, -, hHd, hHm⟩ := hMA Q hQ (hQk T hTN.2.2.2) 𝒟 h𝒟 h𝒟i h𝒟d
    exact hno H hH hHQ hHd hHm
  have hCH : ¬ CHIn N.carrier := fun h ↦
    b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hsc
      (chIn_implies_boundingNumberEqAleph1In h)
  have h2 : HasInjectionIn N.carrier (aleph2In N.carrier) (powersetIn N.carrier ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hCH
  obtain ⟨h3, h4, -⟩ := ccc_aleph2_poset_cardinal_bounds M P hccc hasInjectionIn_fsDomain_aleph2
    hGCH hG
  have hc : ContinuumEqAleph2In N.carrier := ⟨h2, h3⟩
  exact ⟨N, hdN, b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hsc hc, hST,
    fun h ↦ not_existsDenseSystemIn_of_martinAxiomAleph1In h hdN, hCH, hc,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      h4 h2⟩

/-- **A dense system of neighbourhoods in the row with `𝔱 > ℵ₁`, no Souslin tree and no
`MA(ℵ₁)`.** -/
theorem exists_ctm_denseSystem_largeTowerNumber :
    ∃ N : CTM.{u}, ExistsDenseSystemIn N.carrier ∧ ¬ TowerNumberEqAleph1In N.carrier ∧
      MartinAxiomSigmaCentredIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      (UniverseProfile.largeTowerNumber true).Holds N.carrier := by
  obtain ⟨N, hD, hsc, hST, hMA, hCH, hc, -⟩ := exists_ctm_denseSystem_noSouslin.{u}
  have ht : ¬ TowerNumberEqAleph1In N.carrier := fun h ↦
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hCH h
      (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
        (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hsc))
  exact ⟨N, hD, ht, hsc, hc, UniverseProfile.holds_largeTowerNumber ht
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hsc hCH) hMA true
      (by simp [hST])⟩

end TopologyByExample.Forcing
