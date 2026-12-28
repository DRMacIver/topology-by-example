/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.CanjarIteration.Model
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Universes with a small bounding number and a large splitting number

This file realises the two profiles with a Souslin tree and no uncountable `Q`-set in which
`𝔟 = ℵ₁` and `𝔰`, `𝔡`, `cov(ℳ)` and `non(ℳ)` are greater than `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarIteration

open TransitiveModel UniverseProfile

/-- `𝔟 = ℵ₁` and `𝔰, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `2^ℵ₁ = 𝔠`. -/
theorem realised_canjar :
    (withTree false false false true true true false false).Realised.{u} := by
  obtain ⟨M, hT, hc, hp, hb, hs, hcov⟩ := exists_ctm_canjar_souslinPair.{u}
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine realised_of_pair M ?_ hT (by simp) (by simp)
  constructor <;> simp [withTree, *]

/-- `𝔟 = ℵ₁` and `𝔰, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `2^ℵ₁ > 𝔠`. -/
theorem realised_canjar_power :
    (withTree true false false true true true false false).Realised.{u} := by
  obtain ⟨M, hc, hp, hb, hs, hcov, hT⟩ := exists_ctm_canjar_large_power.{u}
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine realised_of_power M ?_ hT
  constructor <;> simp [withTree, *]

end TopologyByExample.Forcing.CanjarIteration
