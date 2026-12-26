/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingCompacta.Iteration
public import TopologyByExample.Forcing.RandomEscape.Model
public import TopologyByExample.Forcing.SplittingCompacta.UniverseModels
import all TopologyByExample.Forcing.SplittingCompacta.UniverseModels
import all TopologyByExample.Forcing.Universe.Realised
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.LargePower.Models
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition

/-!
# Iterated random models with splitting reals with supports

The models given by the finite-support iteration of random forcing of length `ω₂` have `ℵ₂`
splitting reals with countable supports, together with their other known properties. The ground
model is constructible, or satisfies CH and `2^ℵ₁ > ℵ₂`.

This file was written by Claude (Anthropic's AI model), with proofs adapted from files written by
Codex (OpenAI's AI model), working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel TopologyByExample.Forcing.SplittingCompacta

/-- **Model A.** The finite-support iteration of random forcing over the constructible universe. -/
theorem exists_ctm_modelA_fsRandom_splitting :
    ∃ N : CTM.{u}, CohenEscape.EscapeIn N.carrier ∧
      ¬ CHIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ ¬ PowerContinuumGeAlephOmegaIn N.carrier ∧
      ¬ MeagreCoveringEqAleph1In N.carrier ∧ ¬ DominatingNumberEqAleph1In N.carrier ∧
      ¬ ExistsSierpinskiSetIn N.carrier ∧ ¬ MeagreUniformityEqAleph1In N.carrier ∧
      ¬ ExistsLuzinSetIn N.carrier ∧ BoundingNumberEqAleph1In N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ TowerNumberEqAleph1In N.carrier ∧
      ExistsBinarySouslinTreeIn N.carrier ∧ SupportedSplittingIn N.carrier := by
  obtain ⟨M, _, hgch, _, hd⟩ := exists_ctm_constructible.{u}
  have hch := gchIn_implies_chIn hgch
  obtain ⟨T, ht, htree⟩ := diamondIn_implies_existsBinarySouslinTreeIn hd
  obtain ⟨B, hb, hbf, hs, hgood⟩ := exists_fsRandomBook_of_ch M hch
  obtain ⟨E, he, hef, hstage⟩ := exists_fsRandomEnumBook hb hbf hs
  obtain ⟨I, hi, hif, hspec⟩ := exists_fsRndBitIdx he hef hstage
  let b : Book M := ⟨B, E, hb, hbf, he, hef, hstage, hgood⟩
  have hbits : Bits b I := ⟨hi, hif, hspec⟩
  let P := b.poset (ZFSet.mem_insert _ _)
  obtain ⟨G, hg, _⟩ := exists_generic M P P.one_mem_P
  obtain ⟨hc, hp, hn, hpow⟩ :=
    fsRandom_cardinals M hgch hb hbf hef hstage hgood hi hif hspec hg
  exact ⟨M.extend P hg, escape_extension hbits hg,
    hn, hc, hp, hpow,
    fsRandom_not_meagreCoveringEqAleph1In M hb hbf hef hstage hgood hi hif hspec hg,
    fsRandom_not_dominatingNumberEqAleph1In M hb hbf hef hstage hgood hi hif hspec hg,
    fsRandom_not_existsSierpinskiSetIn M hb hbf hef hstage hgood hi hif hspec hg,
    fsRandom_not_meagreUniformityEqAleph1In M hb hbf hef hstage hgood hi hif hspec hg,
    fsRandom_not_existsLuzinSetIn M hb hbf hef hstage hgood hi hif hspec hg,
    fsRandom_boundingNumberEqAleph1In M hch hb hbf he hstage hg,
    fsRandom_splittingNumberEqAleph1In M hch hb hbf he hstage hg,
    fsRandom_towerNumberEqAleph1In M hch hb hbf he hstage hg,
    ⟨T, subset_genericExtension P hg.one_mem ht,
      fsRandom_preserves_binarySouslinTree M hb hbf hs (ZFSet.mem_insert _ _) hg ht htree⟩,
    fsRandom_supportedSplittingIn hbits hg hc⟩

/-- **Model A1.** The finite-support iteration of random forcing, with `2^ℵ₁ > 𝔠`. -/
theorem exists_ctm_fsRandom_large_power_splitting :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
      ¬ MeagreCoveringEqAleph1In N.carrier ∧ ¬ MeagreUniformityEqAleph1In N.carrier ∧
      ¬ DominatingNumberEqAleph1In N.carrier ∧ BoundingNumberEqAleph1In N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ TowerNumberEqAleph1In N.carrier ∧
      ExistsBinarySouslinTreeIn N.carrier ∧ CohenEscape.EscapeIn N.carrier ∧
      SupportedSplittingIn N.carrier := by
  obtain ⟨M, hCH, ⟨T, hT, hTS⟩, hp⟩ := exists_ctm_ch_large_power.{u}
  obtain ⟨b, hb, hbf, hst, hgd⟩ := exists_fsRandomBook_of_ch M hCH
  obtain ⟨e, he, hef, hw⟩ := exists_fsRandomEnumBook hb hbf hst
  obtain ⟨i, hi, hif, his⟩ := exists_fsRndBitIdx he hef hw
  let b' : Book M := ⟨b, e, hb, hbf, he, hef, hw, hgd⟩
  have hbits : Bits b' i := ⟨hi, hif, his⟩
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
    ⟨T, hs hT, fsRandom_preserves_binarySouslinTree M hb hbf hst hκ hG hT hTS⟩,
    escape_extension hbits hG, fsRandom_supportedSplittingIn hbits hG ⟨hge, hle⟩⟩

/-- The finite-support iteration of random forcing, with a pair of Souslin trees. -/
theorem exists_ctm_fsRandom_souslinPair_splitting :
    ∃ N : CTM.{u}, SouslinPairIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      ¬ MeagreUniformityEqAleph1In N.carrier ∧ ¬ DominatingNumberEqAleph1In N.carrier ∧
      BoundingNumberEqAleph1In N.carrier ∧ SplittingNumberEqAleph1In N.carrier ∧
      SupportedSplittingIn N.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, hN⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨b, hb, hbf, hst, hgd⟩ := exists_fsRandomBook_of_ch M hCH
  obtain ⟨e, he, hef, hw⟩ := exists_fsRandomEnumBook hb hbf hst
  obtain ⟨i, hi, hif, his⟩ := exists_fsRndBitIdx he hef hw
  let b' : Book M := ⟨b, e, hb, hbf, he, hef, hw, hgd⟩
  have hbits : Bits b' i := ⟨hi, hif, his⟩
  let hκ : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨hc, hp, -, -⟩ := fsRandom_cardinals M hGCH hb hbf hef hw hgd hi hif his hG
  exact ⟨M.extend P hG, hN _ (subset_genericExtension _ hG.one_mem)
      (ccc_aleph1In_eq M P (fsIter_hasCCC M hb hbf _ hκ) hG)
      (fsRandom_preserves_binarySouslinTree M hb hbf hst hκ hG hW hWT), hc, hp,
    fsRandom_not_meagreCoveringEqAleph1In M hb hbf hef hw hgd hi hif his hG,
    fsRandom_not_meagreUniformityEqAleph1In M hb hbf hef hw hgd hi hif his hG,
    fsRandom_not_dominatingNumberEqAleph1In M hb hbf hef hw hgd hi hif his hG,
    fsRandom_boundingNumberEqAleph1In M hCH hb hbf he hw hG,
    fsRandom_splittingNumberEqAleph1In M hCH hb hbf he hw hG,
    fsRandom_supportedSplittingIn hbits hG hc⟩

end TopologyByExample.Forcing.RandomEscape

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel TopologyByExample.Forcing.SplittingCompacta RandomEscape

/-- `𝔰 = 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `2^ℵ₁ > 𝔠`. -/
theorem realised_fsRandom_power_splitting :
    ∃ M : CTM.{u}, (withTree true true false true true true false false).Holds M.carrier ∧
      SupportedSplittingIn M.carrier := by
  obtain ⟨M, hc, hp, hcov, hn, hd, hb, hs, -, hT, -, hS⟩ :=
    exists_ctm_fsRandom_large_power_splitting.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M, holds_of_power ?_ hT, hS⟩
  constructor <;> simp [withTree, *]

end TopologyByExample.Forcing.UniverseProfile
