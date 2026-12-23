/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.Bridge.BorelIn
import TopologyByExample.Forcing.Mathias.Model
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition

/-!
# Universes given by the Mathias model

The Mathias model has `𝔰 = 𝔟 = ℵ₂` and Borel's conjecture holds in it, so `cov(ℳ) = ℵ₁`. It
realises two profiles with a Souslin tree and no uncountable `Q`-set, one for each value of
`2^ℵ₁ = 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

/-- `cov(ℳ) = ℵ₁ < 𝔰, 𝔟` and Borel's conjecture holds, with `2^ℵ₁ = 𝔠`. -/
theorem realised_mathias :
    (withTree false false true true false true true false).Realised.{u} := by
  obtain ⟨M, hT, hc, hp, hs, hb, hB⟩ := exists_ctm_mathias_souslinPair.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hcov : MeagreCoveringEqAleph1In M.carrier := by
    by_contra h
    exact not_borelIn_of_not_meagreCoveringEqAleph1In h hB
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine realised_of_pair M ?_ hT (by simp) (by simp)
  constructor <;> simp [withTree, *]

/-- `cov(ℳ) = ℵ₁ < 𝔰, 𝔟` and Borel's conjecture holds, with `2^ℵ₁ > 𝔠`. -/
theorem realised_mathias_power :
    (withTree true false true true false true true false).Realised.{u} := by
  obtain ⟨M, hc, hp, hs, hb, hB, hT⟩ := exists_ctm_mathias_large_power.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hcov : MeagreCoveringEqAleph1In M.carrier := by
    by_contra h
    exact not_borelIn_of_not_meagreCoveringEqAleph1In h hB
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine realised_of_power M ?_ hT
  constructor <;> simp [withTree, *]

end TopologyByExample.Forcing.UniverseProfile
