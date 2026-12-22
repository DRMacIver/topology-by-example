/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Realised
import TopologyByExample.Forcing.ProperModels.LaverPropertyModels
import TopologyByExample.Forcing.ProperModels.MathiasCohenModel

/-!
# Profiles without Souslin trees from countable support iterations

Countable support iterations which alternate a poset destroying all Souslin trees with Mathias,
Cohen or Miller forcing, or with the forcing with big families of finite sets, give profiles with
no Souslin trees and no uncountable `Q`-sets. Each occurs with `2^ℵ₁ > 𝔠` and with `2^ℵ₁ = 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

/-- All five cardinals are greater than `ℵ₁`, with `2^ℵ₁ > 𝔠` and no Souslin trees. -/
theorem realised_mathias_cohen_noTree_power :
    (withoutTree true false true true true true false false).Realised.{u} :=
  realised_noSouslin_mathias_cohen true

/-- `𝔰, 𝔟, 𝔡, non(ℳ) > ℵ₁ = cov(ℳ)`, with Borel's conjecture, `2^ℵ₁ > 𝔠` and no Souslin
trees. -/
theorem realised_mathias_noTree_power :
    (withoutTree true false true true false true true false).Realised.{u} :=
  realised_noSouslin_mathias true

/-- `𝔰, 𝔟, 𝔡, non(ℳ) > ℵ₁ = cov(ℳ)`, with Borel's conjecture, `2^ℵ₁ = 𝔠` and no Souslin
trees. -/
theorem realised_mathias_noTree :
    (withoutTree false false true true false true true false).Realised.{u} :=
  realised_noSouslin_mathias false

/-- Only `𝔡` is greater than `ℵ₁`, with `2^ℵ₁ > 𝔠` and no Souslin trees. -/
theorem realised_miller_noTree_power :
    (withoutTree true true false true false false false false).Realised.{u} :=
  realised_noSouslin_miller true

/-- Only `𝔡` is greater than `ℵ₁`, with `2^ℵ₁ = 𝔠` and no Souslin trees. -/
theorem realised_miller_noTree :
    (withoutTree false true false true false false false false).Realised.{u} :=
  realised_noSouslin_miller false

/-- `𝔰, 𝔡, non(ℳ) > ℵ₁ = 𝔟 = cov(ℳ)`, with `2^ℵ₁ > 𝔠` and no Souslin trees. -/
theorem realised_filterMiller_noTree_power :
    (withoutTree true false false true false true false false).Realised.{u} :=
  realised_noSouslin_filterMiller true

/-- `𝔰, 𝔡, non(ℳ) > ℵ₁ = 𝔟 = cov(ℳ)`, with `2^ℵ₁ = 𝔠` and no Souslin trees. -/
theorem realised_filterMiller_noTree :
    (withoutTree false false false true false true false false).Realised.{u} :=
  realised_noSouslin_filterMiller false

end TopologyByExample.Forcing.UniverseProfile
