/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.CreatureModel.Instance
import TopologyByExample.Forcing.CreatureTower.Facts

/-!
# A large dominating number with an uncountable `Q`-set

There are models with an uncountable `Q`-set in which `𝔰`, `𝔟` and `cov(ℳ)` are `ℵ₁` and `𝔡` and
`non(ℳ)` are larger, with and without Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel CreatureModel CreatureTower CreatureQSet

private theorem exists_splittingPoset (M : CTM.{u}) (hGCH : GCHIn M.carrier) :
    Nonempty (SplittingPoset M) := by
  obtain ⟨D⟩ := exists_params (gchIn_implies_chIn hGCH)
  exact nonempty_splittingPoset (treeFacts D)

/-- It is consistent that `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)` with `2^ℵ₁ = 𝔠`, and that there are an
uncountable `Q`-set and a Souslin tree. -/
theorem realised_qSet_splitting :
    (withQSet true false true false true false false false).Realised.{u} :=
  realised_qSet_splitting_of exists_splittingPoset

/-- It is consistent that `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)` with `2^ℵ₁ = 𝔠`, and that there is an
uncountable `Q`-set and there are no Souslin trees. -/
theorem realised_qSet_splitting_noSouslin :
    (withQSet true false true false true false false true).Realised.{u} :=
  realised_qSet_splitting_noSouslin_of exists_splittingPoset

end TopologyByExample.Forcing.UniverseProfile
