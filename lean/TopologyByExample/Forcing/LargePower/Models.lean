/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FSRandom.Model
public import TopologyByExample.Forcing.LargePower.Ground
public import TopologyByExample.Forcing.Laver.Souslin
public import TopologyByExample.Forcing.Laver.SparseAgreement
public import TopologyByExample.Forcing.LaverHitting.Model
public import TopologyByExample.Forcing.Miller.Model
public import TopologyByExample.Forcing.Miller.Souslin
public import TopologyByExample.Forcing.Sacks.Model
import TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds

/-!
# Iterated models with 2^ℵ₁ > 𝔠

The usual iterations of random, Sacks, Laver and Miller forcing need only CH in the ground
model. Start with a model in which CH holds and `2^ℵ₁ > ℵ₂`. The cardinal invariants take
their usual values, and `𝔠 = ℵ₂ < 2^ℵ₁`. A Souslin tree of the ground model survives.

The last two theorems use a constructible ground model. There `2^ℵ₁ = 𝔠` and the Souslin tree
also survives.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The finite-support iteration of random forcing, with `2^ℵ₁ > 𝔠`. -/
theorem exists_ctm_fsRandom_large_power :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
      ¬ MeagreCoveringEqAleph1In N.carrier ∧ ¬ MeagreUniformityEqAleph1In N.carrier ∧
      ¬ DominatingNumberEqAleph1In N.carrier ∧ BoundingNumberEqAleph1In N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ TowerNumberEqAleph1In N.carrier ∧
      ExistsBinarySouslinTreeIn N.carrier := by
  obtain ⟨M, hCH, ⟨T, hT, hTS⟩, hp⟩ := exists_ctm_ch_large_power.{u}
  obtain ⟨b, hb, hbf, hst, hgd⟩ := exists_fsRandomBook_of_ch M hCH
  obtain ⟨e, he, hef, hw⟩ := exists_fsRandomEnumBook hb hbf hst
  obtain ⟨i, hi, hif, his⟩ := exists_fsRndBitIdx he hef hw
  let hκ : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let N := (M.extend P hG).carrier
  have hs : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  have e2 : aleph2In N = aleph2In M.carrier := ccc_aleph2In_eq M P hccc hG
  have hle : HasInjectionIn N (powersetIn N ZFSet.omega) (aleph2In N) := e2.symm ▸
    b3_ch_ccc_powerset_omega_bound M P hccc aleph2In_mem (omega_subset_alephNatIn 2)
      (b3_hasInjectionIn_funsIn_omega_aleph2_of_ch hCH) hasInjectionIn_fsDomain_aleph2 hG
  have hge : HasInjectionIn N (aleph2In N) (powersetIn N ZFSet.omega) :=
    hasInjectionIn_trans aleph2In_mem cantorRealsIn_mem (powersetIn_mem omega_mem)
      (e2.symm ▸ fsRndReal_inj_aleph2 M hb hbf hef hw hgd hi hif his hG)
      hasInjectionIn_cantorRealsIn_powerset_omega
  exact ⟨M.extend P hG, ⟨hge, hle⟩,
    not_powerAleph1EqContinuumIn_of_extension M P hG (ccc_alephNatIn_eq M P hccc hG) hle hp,
    fsRandom_not_meagreCoveringEqAleph1In M hb hbf hef hw hgd hi hif his hG,
    fsRandom_not_meagreUniformityEqAleph1In M hb hbf hef hw hgd hi hif his hG,
    fsRandom_not_dominatingNumberEqAleph1In M hb hbf hef hw hgd hi hif his hG,
    fsRandom_boundingNumberEqAleph1In M hCH hb hbf he hw hG,
    fsRandom_splittingNumberEqAleph1In M hCH hb hbf he hw hG,
    fsRandom_towerNumberEqAleph1In M hCH hb hbf he hw hG,
    ⟨T, hs hT, fsRandom_preserves_binarySouslinTree M hb hbf hst hκ hG hT hTS⟩⟩

/-- The countable-support iteration of Sacks forcing, with `2^ℵ₁ > 𝔠`. -/
theorem exists_ctm_sacks_large_power :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
      DominatingNumberEqAleph1In N.carrier ∧ MeagreUniformityEqAleph1In N.carrier ∧
      BoundingNumberEqAleph1In N.carrier ∧ SplittingNumberEqAleph1In N.carrier ∧
      TowerNumberEqAleph1In N.carrier ∧ MeagreCoveringEqAleph1In N.carrier ∧
      ExistsLuzinSetIn N.carrier ∧ ExistsSierpinskiSetIn N.carrier ∧
      ExistsBinarySouslinTreeIn N.carrier := by
  obtain ⟨M, hCH, ⟨T, hT, hTS⟩, hp⟩ := exists_ctm_ch_large_power.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (sacksIterPoset M) (sacksIterPoset M).one_mem_P
  have hle := csIter_continuum_le _ hCH (sacksIterSpec_allProper M) (sacksIterSpec_isoFixed M) hG
  exact ⟨M.extend _ hG, ⟨sacksIter_aleph2_injects_powerset_omega M hCH hG, hle⟩,
    not_powerAleph1EqContinuumIn_of_extension M _ hG (csIter_alephNatIn_eq _ hCH
      (sacksIterSpec_allProper M) (sacksIterSpec_isoFixed M) hG) hle hp,
    sacksIter_dominatingNumberEqAleph1In M hCH hG,
    sacksIter_meagreUniformityEqAleph1In M hCH hG,
    sacksIter_boundingNumberEqAleph1In M hCH hG,
    sacksIter_splittingNumberEqAleph1In M hCH hG,
    sacksIter_towerNumberEqAleph1In M hCH hG,
    sacksIter_meagreCoveringEqAleph1In M hCH hG,
    sacksIter_existsLuzinSetIn M hCH hG, sacksIter_existsSierpinskiSetIn M hCH hG,
    ⟨T, subset_genericExtension _ hG.one_mem hT, sacksIter_preserves_binarySouslinTree M hT hTS hG⟩⟩

/-- The countable-support iteration of Laver forcing, with `2^ℵ₁ > 𝔠`. -/
theorem exists_ctm_laver_large_power :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
      ¬ BoundingNumberEqAleph1In N.carrier ∧ SmallHittingIn N.carrier ∧
      SparseAgreementIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier := by
  obtain ⟨M, hCH, ⟨T, hT, hTS⟩, hp⟩ := exists_ctm_ch_large_power.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (laverIterPoset M) (laverIterPoset M).one_mem_P
  have hle := csIter_continuum_le _ hCH (laverIterSpec_allProper M) (laverIterSpec_isoFixed M) hG
  exact ⟨M.extend _ hG, ⟨laverIter_aleph2_injects_powerset_omega M hCH hG, hle⟩,
    not_powerAleph1EqContinuumIn_of_extension M _ hG (csIter_alephNatIn_eq _ hCH
      (laverIterSpec_allProper M) (laverIterSpec_isoFixed M) hG) hle hp,
    not_boundingNumberEqAleph1In_laver M hCH hG, smallHittingIn_laver M hCH hG,
    sparseAgreementIn_laver M hCH hG,
    ⟨T, subset_genericExtension _ hG.one_mem hT, laverIter_preserves_binarySouslinTree M hT hTS hG⟩⟩

/-- The countable-support iteration of Miller forcing, with `2^ℵ₁ > 𝔠`. -/
theorem exists_ctm_miller_large_power :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
      MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier := by
  obtain ⟨M, hCH, ⟨T, hT, hTS⟩, hp⟩ := exists_ctm_ch_large_power.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (millerIterPoset M) (millerIterPoset M).one_mem_P
  have hle := csIter_continuum_le _ hCH (millerIterSpec_allProper M) (millerIterSpec_isoFixed M) hG
  have h := millerPrinciplesIn_miller M hCH hG
  exact ⟨M.extend _ hG, ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
      aleph1In_mem h.2.2.not_chIn, hle⟩,
    not_powerAleph1EqContinuumIn_of_extension M _ hG (csIter_alephNatIn_eq _ hCH
      (millerIterSpec_allProper M) (millerIterSpec_isoFixed M) hG) hle hp, h.1, h.2.1, h.2.2,
    ⟨T, subset_genericExtension _ hG.one_mem hT,
      millerIter_preserves_binarySouslinTree M hT hTS hG⟩⟩

/-- The Laver model over a constructible model, with a Souslin tree. -/
theorem exists_ctm_laver_souslin :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      ¬ BoundingNumberEqAleph1In N.carrier ∧ SmallHittingIn N.carrier ∧
      SparseAgreementIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier := by
  obtain ⟨M, -, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨T, hT, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  obtain ⟨G, hG, -⟩ := exists_generic M (laverIterPoset M) (laverIterPoset M).one_mem_P
  obtain ⟨h1, h0, -⟩ := laverIter_cardinal_upper_bounds M hGCH hG
  have h2 := laverIter_aleph2_injects_powerset_omega M hCH hG
  exact ⟨M.extend _ hG, ⟨h2, h0⟩,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      h1 h2,
    not_boundingNumberEqAleph1In_laver M hCH hG, smallHittingIn_laver M hCH hG,
    sparseAgreementIn_laver M hCH hG, ⟨T, subset_genericExtension _ hG.one_mem hT,
      laverIter_preserves_binarySouslinTree M hT hTS hG⟩⟩

/-- The Miller model over a constructible model, with a Souslin tree. -/
theorem exists_ctm_miller_souslin :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier := by
  obtain ⟨M, -, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨T, hT, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  obtain ⟨G, hG, -⟩ := exists_generic M (millerIterPoset M) (millerIterPoset M).one_mem_P
  obtain ⟨h1, h0, -⟩ := csIter_cardinal_upper_bounds _ (millerIterPoset_hasAleph2CC M hCH)
    (fun _ _ _ ↦ rfl) (millerIterPoset_isProper M) hGCH hG
  have h := millerPrinciplesIn_miller M hCH hG
  have h2 := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
    aleph1In_mem h.2.2.not_chIn
  exact ⟨M.extend _ hG, ⟨h2, h0⟩,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      h1 h2,
    h.1, h.2.1, h.2.2, ⟨T, subset_genericExtension _ hG.one_mem hT,
      millerIter_preserves_binarySouslinTree M hT hTS hG⟩⟩

end TopologyByExample.Forcing
