/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Wip.EightModels.OneRandom.Survival
import TopologyByExample.Forcing.Universe.Partition

/-!
# The profile after adding one random real

Let `cov(ℳ) = ℵ₁ < 𝔟` and `𝔠 = ℵ₂` in the ground model, let Borel's conjecture fail there, and let
there be a Souslin tree and an uncountable `Q`-set. Then the extension by a random real realises the
profile with `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, an uncountable `Q`-set, a Souslin tree and an
uncountable set of strong measure zero.

The row is the one which the notes on models with one random real in pull request 1717 of this
repository, by Codex (OpenAI's AI model) under the direction of David R. MacIver, obtain in this
way.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OneRandom

open TransitiveModel UniverseProfile

/-- The profile of the extension by one random real over a model with `𝔟 > ℵ₁`, `𝔠 = ℵ₂`, an
uncountable set of strong measure zero, a Souslin tree and an uncountable `Q`-set. -/
theorem IsRandomStep.realised {M N : CTM.{u}} (h : IsRandomStep M N)
    (hb : ¬ BoundingNumberEqAleph1In M.carrier) (hc : ContinuumEqAleph2In M.carrier)
    (hB : ¬ BorelIn M.carrier) (hT : ExistsBinarySouslinTreeIn M.carrier)
    (hQ : ExistsQSetIn M.carrier) :
    (withQSet true true true false true false false false).Realised.{u} := by
  replace hQ := h.qSet hb hQ
  obtain ⟨T, hTM, hT⟩ := hT
  have hTN : ExistsBinarySouslinTreeIn N.carrier := ⟨T, h.subset hTM, h.souslin T hTM hT⟩
  have hs := h.splitting
  have hcov := h.covering
  have hbN := mt h.bounding.mp hb
  have h0 := continuumEqAleph2In_implies_not_chIn (h.continuum hc)
  have hp := hQ.powerAleph1EqContinuumIn
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hbN
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbN
  have hBN := h.not_borel hB
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine realised_withQSet N ?_ (by simp [hTN]) hQ h.tower
  constructor <;> simp [withQSet, withTree, *]

/-- **The conditional model.** A countable transitive model with `cov(ℳ) = ℵ₁ < 𝔟` and `𝔠 = ℵ₂`,
with an uncountable set of strong measure zero, a Souslin tree and an uncountable `Q`-set gives a
model with the same properties in which the splitting number is `ℵ₁`. -/
theorem realised_of_ground (M : CTM.{u}) (hcov : MeagreCoveringEqAleph1In M.carrier)
    (hb : ¬ BoundingNumberEqAleph1In M.carrier) (hc : ContinuumEqAleph2In M.carrier)
    (hB : ¬ BorelIn M.carrier) (hT : ExistsBinarySouslinTreeIn M.carrier)
    (hQ : ExistsQSetIn M.carrier) :
    (withQSet true true true false true false false false).Realised.{u} :=
  let ⟨_, h⟩ := exists_isRandomStep M hcov
  h.realised hb hc hB hT hQ

end TopologyByExample.Forcing.OneRandom
