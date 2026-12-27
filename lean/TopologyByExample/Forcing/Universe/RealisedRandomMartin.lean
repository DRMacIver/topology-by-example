/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.SplittingCompacta.RandomModels
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition

/-!
# Random reals over a model of Martin's axiom

Random reals added to a model of `MA(ℵ₁)` add neither a Souslin tree nor an uncountable `Q`-set.
This gives two profiles with Souslin's hypothesis, one for each value of `2^ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel

theorem random_martin_cell {N : CTM.{u}} (hs : SplittingNumberEqAleph1In N.carrier)
    (hb : ¬ BoundingNumberEqAleph1In N.carrier) (hn : ¬ MeagreUniformityEqAleph1In N.carrier)
    (hc : MeagreCoveringEqAleph1In N.carrier) (hB : ¬ BorelIn N.carrier)
    (p : Bool) (hp : p ↔ ¬ PowerAleph1EqContinuumIn N.carrier) :
    (withoutTree p true true true false true false false).Cell N.carrier := by
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have h0 := mt chIn_implies_dominatingNumberEqAleph1In hd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  constructor <;> simp [withoutTree, withTree, *]

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟, non(ℳ)`, with `2^ℵ₁ = 𝔠`, no Souslin trees, no uncountable `Q`-sets
and an uncountable set of strong measure zero. -/
theorem realised_random_martin :
    (withoutTree false true true true false true false false).Realised.{u} := by
  obtain ⟨N, -, hp, hs, hb, hn, hc, hB, hQ, hT⟩ := exists_ctm_random_over_martin.{u}
  exact realised_withoutTree N (random_martin_cell hs hb hn hc hB false (by simp [hp])) hT hQ

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟, non(ℳ)`, with `2^ℵ₁ > 𝔠`, no Souslin trees and an uncountable set
of strong measure zero. -/
theorem realised_random_martin_power :
    (withoutTree true true true true false true false false).Realised.{u} := by
  obtain ⟨N, hp, hs, hb, hn, hc, hB, hQ, hT⟩ := exists_ctm_random_over_martin_large_power.{u}
  exact realised_withoutTree N (random_martin_cell hs hb hn hc hB true (by simp [hp])) hT hQ

end TopologyByExample.Forcing.UniverseProfile
