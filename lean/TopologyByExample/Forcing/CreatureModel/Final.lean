/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.CreatureQSets

/-!
# A large dominating number with an uncountable `Q`-set

There are models with an uncountable `Q`-set in which `𝔰`, `𝔟` and `cov(ℳ)` are `ℵ₁` and `𝔡` and
`non(ℳ)` are larger, with and without Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- There is a model with an uncountable `Q`-set and a Souslin tree in which `𝔰 = 𝔟 = cov(ℳ) = ℵ₁`
and `𝔡 = non(ℳ) = 𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem CreatureModel.exists_ctm_splitting_souslin :
    ∃ N : CTM.{u}, ExistsBinarySouslinTreeIn N.carrier ∧ ¬DominatingNumberEqAleph1In N.carrier ∧
      ExistsQSetIn N.carrier ∧ MeagreCoveringEqAleph1In N.carrier ∧
      ¬MeagreUniformityEqAleph1In N.carrier ∧ BoundingNumberEqAleph1In N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, -, -, -, -, -, hc, h⟩ := exists_qSet_splitting.{u} false
  have hf {p : Prop} (h : false = true ↔ ¬p) : p := not_not.mp fun hp ↦ Bool.noConfusion (h.mpr hp)
  exact ⟨_, hf h.souslinHypothesis, h.largeDominating.mp rfl, hf h.noQSet, hf h.largeCovering,
    h.largeUniformity.mp rfl, hf h.largeBounding, h.smallSplitting.mp rfl, hc, hf h.largePower⟩

namespace UniverseProfile

/-- It is consistent that `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)` with `2^ℵ₁ = 𝔠`, and that there are an
uncountable `Q`-set and a Souslin tree. -/
theorem realised_qSet_splitting :
    (withQSet true false true false true false false false).Realised.{u} :=
  let ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, h⟩ := exists_qSet_splitting false
  ⟨_, h⟩

/-- It is consistent that `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)` with `2^ℵ₁ = 𝔠`, and that there is an
uncountable `Q`-set and there are no Souslin trees. -/
theorem realised_qSet_splitting_noSouslin :
    (withQSet true false true false true false false true).Realised.{u} :=
  let ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, h⟩ := exists_qSet_splitting true
  ⟨_, h⟩

end UniverseProfile

end TopologyByExample.Forcing
