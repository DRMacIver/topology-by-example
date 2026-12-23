/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingCompacta.Internal
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.LargePower.Models
import TopologyByExample.Forcing.LaverHitting.Model
import TopologyByExample.Forcing.RandomExtension.Model
import TopologyByExample.Forcing.RandomSouslin.QSet
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.SplittingCompacta.RandomOver
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.RandomBorel.RandomBorel

/-!
# Random reals over the Laver model

Add `ℵ₂` random reals to the Laver model. Then `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and Borel's conjecture holds.
There are a Souslin tree and `𝔠` splitting reals with countable supports, and no uncountable
`Q`-sets. This gives two profiles, one for each value of `2^ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel SplittingCompacta

namespace UniverseProfile

/-- The Laver model with a Souslin tree and the avoidance of sparse hit relations, for each value
of `2^ℵ₁`. -/
private theorem exists_laver_avoiding (power : Bool) :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧
      (power = true ↔ ¬ HasInjectionIn N.carrier (powersetIn N.carrier (aleph1In N.carrier))
        (aleph2In N.carrier)) ∧
      ¬ BoundingNumberEqAleph1In N.carrier ∧ LaverHits.HitAvoidanceIn N.carrier ∧
      ExistsBinarySouslinTreeIn N.carrier := by
  cases power
  · obtain ⟨M, hGCH, W, hW, hWT, -⟩ := exists_ctm_gch_souslinPair.{u}
    have hCH := gchIn_implies_chIn hGCH
    obtain ⟨G, hG, -⟩ := exists_generic M (laverIterPoset M) (laverIterPoset M).one_mem_P
    obtain ⟨h1, h0, -⟩ := laverIter_cardinal_upper_bounds M hGCH hG
    exact ⟨M.extend _ hG, ⟨laverIter_aleph2_injects_powerset_omega M hCH hG, h0⟩, by simpa using h1,
      not_boundingNumberEqAleph1In_laver M hCH hG, LaverHits.hitAvoidanceIn_laver hCH hG,
      ⟨W, subset_genericExtension _ hG.one_mem hW,
        laverIter_preserves_binarySouslinTree M hW hWT hG⟩⟩
  · obtain ⟨M, hCH, ⟨T, hT, hTS⟩, hp⟩ := exists_ctm_ch_large_power.{u}
    obtain ⟨G, hG, -⟩ := exists_generic M (laverIterPoset M) (laverIterPoset M).one_mem_P
    have hle := csIter_continuum_le _ hCH (laverIterSpec_allProper M) (laverIterSpec_isoFixed M) hG
    have h2 := laverIter_aleph2_injects_powerset_omega M hCH hG
    have hpow := not_powerAleph1EqContinuumIn_of_extension M _ hG (csIter_alephNatIn_eq _ hCH
      (laverIterSpec_allProper M) (laverIterSpec_isoFixed M) hG) hle hp
    exact ⟨M.extend _ hG, ⟨h2, hle⟩, iff_of_true rfl fun h ↦ hpow (hasInjectionIn_trans
        (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem) h h2),
      not_boundingNumberEqAleph1In_laver M hCH hG, LaverHits.hitAvoidanceIn_laver hCH hG,
      ⟨T, subset_genericExtension _ hG.one_mem hT,
        laverIter_preserves_binarySouslinTree M hT hTS hG⟩⟩

/-- **Random reals over the Laver model.** There is a model of `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and Borel's
conjecture with a Souslin tree and `𝔠 = ℵ₂` splitting reals with countable supports, and without
uncountable `Q`-sets. The parameter says whether `2^ℵ₁ > 𝔠`. -/
theorem exists_random_laver (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier := by
  obtain ⟨M, hc, hpow, hb, hP, hS⟩ := exists_laver_avoiding.{u} power
  obtain ⟨G, hG, -⟩ := exists_generic M (randomAleph2 M) (randomAleph2 M).one_mem_P
  have hR := randomAleph2_profile M hG hc.2 hS
  have hbN := mt (randomPoset_boundingNumberEqAleph1In_iff M _ _ hG).mp hb
  have hdN := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbN
  have hB := RandomTable.borelIn_randomPoset hP hb hG
  have hPart := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hdN
  have h0 := continuumEqAleph2In_implies_not_chIn hR.continuum
  have hp := hpow.trans (not_congr (randomAleph2_power_iff M hG hc.2)).symm
  have h1 := hR.splitting
  have h2 := hR.covering
  have h3 := hR.uniformity
  have hcell : (withTree power true true true false true true false).Cell
      (M.extend (randomAleph2 M) hG).carrier := by
    constructor <;> first | exact hp | simp [withTree, *]
  exact ⟨_, hcell.holds hR.souslin (randomAleph2_not_existsQSetIn M hG) hR.tower rfl rfl rfl rfl,
    hR.continuum, randomPoset_aleph2_supportedSplittingIn M hG hR.continuum⟩

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and Borel's conjecture, with a Souslin tree, `2^ℵ₁ = 𝔠 = ℵ₂` and
`𝔠` splitting reals with countable supports. -/
theorem realised_random_laver_splitting :
    ∃ N : CTM.{u}, (withTree false true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier := exists_random_laver false

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and Borel's conjecture, with a Souslin tree, `2^ℵ₁ > 𝔠 = ℵ₂` and
`𝔠` splitting reals with countable supports. -/
theorem realised_random_laver_power_splitting :
    ∃ N : CTM.{u}, (withTree true true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier := exists_random_laver true

end UniverseProfile

assert_standard_axioms RandomTable.borelIn_randomPoset
assert_standard_axioms UniverseProfile.realised_random_laver_splitting
assert_standard_axioms UniverseProfile.realised_random_laver_power_splitting

end TopologyByExample.Forcing
