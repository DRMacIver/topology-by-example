/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Rows
import TopologyByExample.Forcing.MeasuredQSet.Keeps
import TopologyByExample.Forcing.PointKept.Keeps

/-!
# Borel's conjecture with an uncountable `Q`-set and small `𝔰`

There are models of Borel's conjecture with an uncountable `Q`-set in which `𝔰` and `cov(ℳ)` are
`ℵ₁` and `𝔟`, `𝔡` and `non(ℳ)` are larger, with and without Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

private theorem splittingKeeps : MeasuredModel.SplittingKeeps.{u} :=
  ⟨fun _ _ _ h ↦ MeasuredQSet.keepsValues h, fun _ _ _ h ↦ PointKept.keepsPoints h⟩

/-- It is consistent that `𝔰 = cov(ℳ) = ℵ₁ < 𝔟, 𝔡, non(ℳ)` with `2^ℵ₁ = 𝔠`, and that there are an
uncountable `Q`-set and a Souslin tree and Borel's conjecture holds. -/
theorem realised_qSet_measured :
    (withQSet true true true false true true false false).Realised.{u} :=
  realised_measured_of splittingKeeps false

/-- It is consistent that `𝔰 = cov(ℳ) = ℵ₁ < 𝔟, 𝔡, non(ℳ)` with `2^ℵ₁ = 𝔠`, and that there is an
uncountable `Q`-set, there are no Souslin trees and Borel's conjecture holds. -/
theorem realised_qSet_measured_noSouslin :
    (withQSet true true true false true true false true).Realised.{u} :=
  realised_measured_of splittingKeeps true

end TopologyByExample.Forcing.UniverseProfile
