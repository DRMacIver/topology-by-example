/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.Bounding.Models
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.SplittingCompacta.RandomModels
import TopologyByExample.Forcing.Universe.Partition

/-!
# Small splitting, bounding and covering numbers without Souslin trees

Random reals added to a model of a restricted Martin's axiom with `𝔟 = ℵ₁ < 𝔡` give the two
profiles with `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡, non(ℳ)` and Souslin's hypothesis, one for each value of
`2^ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel

theorem random_keeping_cell {N : CTM.{u}} (h : RandomKeepingProfile N)
    (p : Bool) (hp : p ↔ ¬ PowerAleph1EqContinuumIn N.carrier) :
    (withoutTree p true false true false true false false).Cell N.carrier := by
  obtain ⟨hs, hb, hd, hn, hc, -, -⟩ := h
  have h0 := mt chIn_implies_dominatingNumberEqAleph1In hd
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  constructor <;> simp [withoutTree, withTree, *]

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡, non(ℳ)`, with `2^ℵ₁ = 𝔠`, no Souslin trees and no uncountable
`Q`-sets. -/
theorem realised_random_keeping :
    (withoutTree false true false true false true false false).Realised.{u} := by
  obtain ⟨N, -, hp, h⟩ := exists_ctm_random_over_keeping.{u}
  exact realised_withoutTree N (random_keeping_cell h false (by simp [hp])) h.souslin h.qSet

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡, non(ℳ)`, with `2^ℵ₁ > 𝔠` and no Souslin trees. -/
theorem realised_random_keeping_power :
    (withoutTree true true false true false true false false).Realised.{u} := by
  obtain ⟨N, hp, h, -⟩ :=
    SplittingCompacta.exists_ctm_random_over_keeping_large_power_splitting.{u}
  exact realised_withoutTree N (random_keeping_cell h true (by simp [hp])) h.souslin h.qSet

end TopologyByExample.Forcing.UniverseProfile
