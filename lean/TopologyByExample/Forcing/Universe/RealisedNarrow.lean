/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.RandomTreeIteration.QSet

/-!
# An uncountable `Q`-set with large category numbers

The two profiles with `𝔰 = 𝔟 = ℵ₁`, with `cov(ℳ)` and `non(ℳ)` larger, and with an uncountable
`Q`-set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

/-- `𝔰 = 𝔟 = ℵ₁ < cov(ℳ), non(ℳ)`, with an uncountable `Q`-set and a Souslin tree. -/
theorem realised_qset_narrow_tree :
    (withQSet true false true true true false false false).Realised.{u} :=
  realised_qset_narrow false

/-- `𝔰 = 𝔟 = ℵ₁ < cov(ℳ), non(ℳ)`, with an uncountable `Q`-set and no Souslin trees. -/
theorem realised_qset_narrow_noTree :
    (withQSet true false true true true false false true).Realised.{u} :=
  realised_qset_narrow true

end TopologyByExample.Forcing.UniverseProfile
