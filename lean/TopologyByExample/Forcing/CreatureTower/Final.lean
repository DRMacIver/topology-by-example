/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureTower.Model
import TopologyByExample.Forcing.CreatureTower.Facts

/-!
# Borel's conjecture with an uncountable `Q`-set

There are models with an uncountable `Q`-set, Borel's conjecture, `cov(ℳ) = ℵ₁` and large `𝔰` and
`𝔟`, with and without Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel CreatureTower CreatureQSet

private theorem exists_splittingAlong (M : CTM.{u}) (hGCH : GCHIn M.carrier) :
    ∃ D : Params M.carrier, Nonempty (SplittingAlong D) := by
  obtain ⟨D⟩ := exists_params (gchIn_implies_chIn hGCH)
  exact ⟨D, (treeFacts D).nonempty_splittingAlong⟩

/-- It is consistent that `cov(ℳ) = ℵ₁ < 𝔰, 𝔟, non(ℳ)` with `2^ℵ₁ = 𝔠` and Borel's conjecture, and
that there are an uncountable `Q`-set and a Souslin tree. -/
theorem realised_qSet_borel :
    (withQSet false true true false true true false false).Realised.{u} :=
  realised_qSet_borel_of exists_splittingAlong

/-- It is consistent that `cov(ℳ) = ℵ₁ < 𝔰, 𝔟, non(ℳ)` with `2^ℵ₁ = 𝔠` and Borel's conjecture, and
that there is an uncountable `Q`-set and there are no Souslin trees. -/
theorem realised_qSet_borel_noSouslin :
    (withQSet false true true false true true false true).Realised.{u} :=
  realised_qSet_borel_noSouslin_of exists_splittingAlong

end TopologyByExample.Forcing.UniverseProfile
