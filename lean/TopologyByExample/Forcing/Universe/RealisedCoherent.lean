/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.CoherentTree.Models
import TopologyByExample.Forcing.Universe.Partition

/-!
# Forcing with a coherent Souslin tree

Let `S` be a coherent Souslin tree such that `MA(ℵ₁)` holds for the posets whose product with `S`
is ccc. Forcing with `S` leaves no Souslin trees and no uncountable `Q`-sets, and all the cardinals
considered here stay above `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel

/-- `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `2^ℵ₁ = 𝔠`, no Souslin trees and no uncountable
`Q`-sets. -/
theorem realised_all_large_noTree :
    (withoutTree false false true true true true false false).Realised.{u} := by
  obtain ⟨N, h, hp, hs, hb, hc, hQ, hT⟩ := CoherentTree.exists_ctm_noSouslin_noQSet.{u}
  refine realised_withoutTree N ?_ hT hQ
  have h0 := continuumEqAleph2In_implies_not_chIn h
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  constructor <;> simp [withoutTree, withTree, *]

end TopologyByExample.Forcing.UniverseProfile
