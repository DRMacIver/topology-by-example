/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.ShortIteration.Model
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Iterated Sacks forcing over a model of diamond

The countable support iteration of Sacks forcing over a model of diamond keeps `𝔡` and `non(ℳ)`
at `ℵ₁` and leaves Cantor space a union of `ℵ₁` disjoint nonempty closed sets. This gives two
profiles with a Souslin tree, one for each value of `2^ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel

private theorem sacks_cell {N : CTM.{u}} (hc : ContinuumEqAleph2In N.carrier)
    (hd : DominatingNumberEqAleph1In N.carrier) (hM : MeagreUniformityEqAleph1In N.carrier)
    (hP : ClosedPartitionIn N.carrier) (p : Bool)
    (hp : p ↔ ¬ PowerAleph1EqContinuumIn N.carrier) :
    (withTree p true false false false false false true).Cell N.carrier := by
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have h1 := meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hM
  have h2 := dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd
  constructor <;> simp [withTree, *]

/-- `𝔡 = non(ℳ) = ℵ₁ < 𝔠`, with a partition of Cantor space into `ℵ₁` closed sets and
`2^ℵ₁ = 𝔠`. -/
theorem realised_sacks :
    (withTree false true false false false false false true).Realised.{u} := by
  obtain ⟨N, hT, hc, hp, hd, hM, hP⟩ := exists_ctm_closedPartition_souslinPair.{u}
  exact realised_of_pair _ (sacks_cell hc hd hM hP false (by simp [hp])) hT (by simp) (by simp)

/-- `𝔡 = non(ℳ) = ℵ₁ < 𝔠`, with a partition of Cantor space into `ℵ₁` closed sets and
`2^ℵ₁ > 𝔠`. -/
theorem realised_sacks_power :
    (withTree true true false false false false false true).Realised.{u} := by
  obtain ⟨N, -, hT, hc, hp, hd, hM, hP⟩ := exists_ctm_closedPartition_large_power.{u}
  exact realised_of_power _ (sacks_cell hc hd hM hP true (by simp [hp])) hT

end TopologyByExample.Forcing.UniverseProfile
