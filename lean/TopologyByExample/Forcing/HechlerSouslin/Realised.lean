/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.HechlerSouslin.Model
import TopologyByExample.Forcing.Universe.Partition

/-!
# A profile with `𝔰 = ℵ₁ < 𝔟` and Souslin's hypothesis

Iterate Hechler forcing together with posets which specialise trees named by a coherent Souslin tree
`S`, and then force with `S`. The result has `𝔰 = ℵ₁`, while `𝔟`, `cov(ℳ)` and `non(ℳ)` are larger,
and it has neither a Souslin tree nor an uncountable `Q`-set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel

/-- `𝔰 = ℵ₁ < 𝔟, cov(ℳ), non(ℳ)`, with `2^ℵ₁ = 𝔠`, no Souslin trees and no uncountable
`Q`-sets. -/
theorem realised_hechler_noTree :
    (withoutTree false true true true true true false false).Realised.{u} := by
  obtain ⟨N, h, hp, hs, hb, hc, hQ, hT⟩ := HechlerSouslin.exists_ctm_noSouslin_noQSet.{u}
  refine realised_withoutTree N ?_ hT hQ
  have h0 := continuumEqAleph2In_implies_not_chIn h
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  constructor <;> simp [withoutTree, withTree, *]

end TopologyByExample.Forcing.UniverseProfile
