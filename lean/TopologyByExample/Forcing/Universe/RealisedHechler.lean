/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.HechlerIteration.Model
import TopologyByExample.Forcing.Universe.Partition

/-!
# Iterated Hechler forcing

A finite support iteration of Hechler forcing gives models with `𝔰 = ℵ₁` in which `𝔟`, `cov(ℳ)`
and `non(ℳ)` are larger. This gives two profiles with a Souslin tree, one for each value of
`2^ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel

theorem hechler_cell {N : CTM.{u}} (h : ContinuumEqAleph2In N.carrier)
    (h1 : SplittingNumberEqAleph1In N.carrier) (hb : ¬ BoundingNumberEqAleph1In N.carrier)
    (hc : ¬ MeagreCoveringEqAleph1In N.carrier) (hn : ¬ MeagreUniformityEqAleph1In N.carrier)
    (p : Bool) (hp : p ↔ ¬ PowerAleph1EqContinuumIn N.carrier) :
    (withTree p true true true true true false false).Cell N.carrier := by
  have h0 := continuumEqAleph2In_implies_not_chIn h
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  constructor <;> simp [withTree, *]

/-- `𝔰 = ℵ₁ < 𝔟, cov(ℳ), non(ℳ)`, with `2^ℵ₁ = 𝔠`. -/
theorem realised_hechler :
    (withTree false true true true true true false false).Realised.{u} := by
  obtain ⟨N, hT, h, hp, h1, hb, hc, hn⟩ := exists_ctm_hechler_souslinPair.{u}
  exact realised_of_pair _ (hechler_cell h h1 hb hc hn false (by simp [hp])) hT (by simp) (by simp)

/-- `𝔰 = ℵ₁ < 𝔟, cov(ℳ), non(ℳ)`, with `2^ℵ₁ > 𝔠`. -/
theorem realised_hechler_power :
    (withTree true true true true true true false false).Realised.{u} := by
  obtain ⟨N, h, hp, h1, hb, hc, hn, hT⟩ := exists_ctm_hechler_large_power.{u}
  exact realised_of_power _ (hechler_cell h h1 hb hc hn true (by simp [hp])) hT

end TopologyByExample.Forcing.UniverseProfile
