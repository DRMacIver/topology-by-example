/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.FilterMiller.Model
import TopologyByExample.Forcing.PowerCollapse.Realised
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Universes given by the forcing with big families

The iteration of the forcing with big families has `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, so Borel's conjecture
fails in it. It realises two profiles with a Souslin tree and no uncountable `Q`-set, one for each
value of `2^ℵ₁ = 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

private theorem exists_cell : ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧
    ExistsBinarySouslinTreeIn N.carrier ∧
      (withTree true false false true false true false false).Cell N.carrier := by
  obtain ⟨N, hc, hp, hs, -, hb, hcov, hT⟩ := exists_ctm_filterMiller_large_power.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨N, hc, hT, ?_⟩
  constructor <;> simp [withTree, *]

/-- `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, with a Souslin tree and `2^ℵ₁ > 𝔠`. -/
theorem realised_filterMiller_power :
    (withTree true false false true false true false false).Realised.{u} := by
  obtain ⟨N, -, hT, h⟩ := exists_cell.{u}
  exact realised_of_power N h hT

/-- `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, with a Souslin tree and `2^ℵ₁ = 𝔠`. -/
theorem realised_filterMiller :
    (withTree false false false true false true false false).Realised.{u} := by
  obtain ⟨N, hc, hT, h⟩ := exists_cell.{u}
  exact realised_withTree_of_power N h hT hc

end TopologyByExample.Forcing.UniverseProfile
