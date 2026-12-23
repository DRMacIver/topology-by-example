/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingCompacta.RandomModels
public import TopologyByExample.Forcing.SplittingCompacta.CohenModels
public import TopologyByExample.Forcing.Universe.Realised
import all TopologyByExample.Forcing.Universe.Realised
import all TopologyByExample.Forcing.Universe.RealisedRandom
import all TopologyByExample.Forcing.Universe.RealisedRandomMartin
import all TopologyByExample.Forcing.RandomSouslin.Bounding.Realised
import all TopologyByExample.Forcing.RandomExtension.Model
import TopologyByExample.Forcing.Examples.CohenAndRandomTheory
import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals
import TopologyByExample.Forcing.LargePower.Models
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition

/-!
# Universe profiles with splitting reals with supports

Several of the known profiles of set-theoretic universes come from models obtained by adding
Cohen or random reals in the last step. This file shows that these models also have `𝔠` splitting
reals with countable supports.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel TopologyByExample.Forcing.SplittingCompacta

variable {s b d c n B P : Bool}

/-- A model with a Souslin tree and `2^ℵ₁ > 𝔠` has the profile of its cell. -/
private theorem holds_of_power {M : CTM.{u}} (h : (withTree true s b d c n B P).Cell M.carrier)
    (hT : ExistsBinarySouslinTreeIn M.carrier) : (withTree true s b d c n B P).Holds M.carrier :=
  have hQ : ¬ ExistsQSetIn M.carrier := fun hQ ↦
    h.largePower.mp rfl hQ.powerAleph1EqContinuumIn
  h.holds hT hQ (tower hQ) rfl rfl rfl rfl

/-- A model with neither a Souslin tree nor an uncountable `Q`-set has the profile of its cell. -/
private theorem holds_withoutTree {power : Bool} {M : CTM.{u}}
    (h : (withoutTree power s b d c n B P).Cell M.carrier)
    (hT : ¬ ExistsBinarySouslinTreeIn M.carrier) (hQ : ¬ ExistsQSetIn M.carrier) :
    (withoutTree power s b d c n B P).Holds M.carrier :=
  holds_of_cell h (by simp [withoutTree, hT]) (by simp [withoutTree, withTree, hQ]) (tower hQ)
    rfl rfl

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and Borel's conjecture fails, with `2^ℵ₁ > 𝔠`. -/
theorem realised_random_bounding_power_splitting :
    ∃ M : CTM.{u}, (withTree true true true true false true false false).Holds M.carrier ∧
      SupportedSplittingIn M.carrier := by
  obtain ⟨N, hR, hb, hd, hp, hB, hL⟩ :=
      exists_ctm_random_over_large_bounding_large_power_not_borelIn_splitting.{u}
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  have h0 := continuumEqAleph2In_implies_not_chIn hR.continuum
  have h1 := hR.splitting
  have h2 := hR.covering
  have h3 := hR.uniformity
  refine ⟨N, holds_of_power ?_ hR.souslin, hL⟩
  constructor <;> simp [withTree, *]

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with `2^ℵ₁ > 𝔠`. -/
theorem realised_random_cohen_power_splitting :
    ∃ M : CTM.{u}, (withTree true true false true false true false false).Holds M.carrier ∧
      SupportedSplittingIn M.carrier := by
  obtain ⟨N, hR, hb, hd, hp, hL⟩ := exists_ctm_random_over_cohen_large_power_splitting.{u}
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  have h0 := continuumEqAleph2In_implies_not_chIn hR.continuum
  have h1 := hR.splitting
  have h2 := hR.covering
  have h3 := hR.uniformity
  refine ⟨N, holds_of_power ?_ hR.souslin, hL⟩
  constructor <;> simp [withTree, *]

/-- `𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `𝔡, cov(ℳ) > ℵ₁`, with `2^ℵ₁ > 𝔠`. -/
theorem realised_cohen_power_splitting :
    ∃ M : CTM.{u}, (withTree true true false true true false false false).Holds M.carrier ∧
      SupportedSplittingIn M.carrier := by
  obtain ⟨M, hCH, ⟨T, hT, hTS⟩, hp⟩ := exists_ctm_ch_large_power.{u}
  let P := cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  have hc := cohenPoset_aleph2_continuumEqAleph2_of_ch M hCH hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hp' := not_powerAleph1EqContinuumIn_of_extension M _ hG
    (ccc_alephNatIn_eq M P (cohenPoset_hasCCC aleph2In_mem) hG) hc.2 hp
  have hs := cohenPoset_preserves_splitting_aleph1 M hCH aleph2In_mem hG
  have hb := cohenPoset_preserves_boundingNumberEqAleph1 M hCH aleph2In_mem hG
  have hd := cohenPoset_aleph2_not_dominatingNumberEqAleph1In M hG
  have hcov := cohenPoset_not_meagreCoveringEqAleph1In M aleph2In_mem
    not_hasInjectionIn_aleph2In_aleph1In hG
  have hn := cohenPoset_meagreUniformityEqAleph1In M aleph2In_mem
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In) hG
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨_, holds_of_power ?_ ⟨T, subset_genericExtension P hG.one_mem hT,
    cohenPoset_preserves_binarySouslinTree M aleph2In_mem hG hT hTS⟩,
    cohenPoset_aleph2_supportedSplittingIn M hCH hG⟩
  constructor <;> simp [withTree, P, *]

/-- `𝔡 = ℵ₁ < non(ℳ)`, with a partition of Cantor space into `ℵ₁` closed sets and
`2^ℵ₁ > 𝔠`. -/
theorem realised_random_power_splitting :
    ∃ M : CTM.{u}, (withTree true true false false false true false true).Holds M.carrier ∧
      SupportedSplittingIn M.carrier := by
  obtain ⟨M, hCH, hS, hp⟩ := exists_ctm_ch_large_power.{u}
  have hc := continuum_le_of_ch hCH
  obtain ⟨G, hG, -⟩ := exists_generic M (randomAleph2 M) (randomAleph2 M).one_mem_P
  have hR := randomAleph2_profile M hG hc hS
  exact ⟨_, holds_of_power (random_cell M hCH hG hR true
    (by simp [randomAleph2_power_iff M hG hc, hp])) hR.souslin,
    randomPoset_aleph2_supportedSplittingIn M hG (randomAleph2_continuum M hG hc)⟩

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟, non(ℳ)`, with `2^ℵ₁ = 𝔠`, no Souslin trees, no uncountable `Q`-sets
and an uncountable set of strong measure zero. -/
theorem realised_random_martin_splitting :
    ∃ M : CTM.{u}, (withoutTree false true true true false true false false).Holds M.carrier ∧
      SupportedSplittingIn M.carrier := by
  obtain ⟨N, -, hp, hs, hb, hn, hc, hB, hQ, hT, hL⟩ :=
    exists_ctm_random_over_martin_splitting.{u}
  exact ⟨N, holds_withoutTree (random_martin_cell hs hb hn hc hB false (by simp [hp])) hT hQ, hL⟩

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟, non(ℳ)`, with `2^ℵ₁ > 𝔠`, no Souslin trees and an uncountable set
of strong measure zero. -/
theorem realised_random_martin_power_splitting :
    ∃ M : CTM.{u}, (withoutTree true true true true false true false false).Holds M.carrier ∧
      SupportedSplittingIn M.carrier := by
  obtain ⟨N, hp, hs, hb, hn, hc, hB, hQ, hT, hL⟩ :=
    exists_ctm_random_over_martin_large_power_splitting.{u}
  exact ⟨N, holds_withoutTree (random_martin_cell hs hb hn hc hB true (by simp [hp])) hT hQ, hL⟩

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡, non(ℳ)`, with `2^ℵ₁ = 𝔠`, no Souslin trees and no uncountable
`Q`-sets. -/
theorem realised_random_keeping_splitting :
    ∃ M : CTM.{u}, (withoutTree false true false true false true false false).Holds M.carrier ∧
      SupportedSplittingIn M.carrier := by
  obtain ⟨N, -, hp, h, hL⟩ := exists_ctm_random_over_keeping_splitting.{u}
  exact ⟨N, holds_withoutTree (random_keeping_cell h false (by simp [hp])) h.souslin
    h.qSet, hL⟩

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡, non(ℳ)`, with `2^ℵ₁ > 𝔠` and no Souslin trees. -/
theorem realised_random_keeping_power_splitting :
    ∃ M : CTM.{u}, (withoutTree true true false true false true false false).Holds M.carrier ∧
      SupportedSplittingIn M.carrier := by
  obtain ⟨N, hp, h, hL⟩ := exists_ctm_random_over_keeping_large_power_splitting.{u}
  exact ⟨N, holds_withoutTree (random_keeping_cell h true (by simp [hp])) h.souslin
    h.qSet, hL⟩

end TopologyByExample.Forcing.UniverseProfile
