/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Realised
import TopologyByExample.Forcing.PartitionPromise.SouslinFree
import TopologyByExample.Forcing.PartitionPromise.Uniformity
import TopologyByExample.Forcing.PartitionTight.SouslinFree
import TopologyByExample.Forcing.PartitionTight.SouslinFreeWide
import TopologyByExample.Forcing.ProperModels.BigFamilyModel
import TopologyByExample.Forcing.ProperModels.LaverPropertyModels
import TopologyByExample.Forcing.ProperModels.MathiasCohenModel
import TopologyByExample.Forcing.ProperModels.SplittingModels

/-!
# Profiles without Souslin trees from countable support iterations

Countable support iterations which alternate a poset destroying all Souslin trees with a poset
adding reals give profiles with no Souslin trees and no uncountable `Q`-sets. The second poset is
Mathias, Cohen, Miller, Laver or Hechler forcing, or the forcing with big families of finite sets,
with narrow sets, with perfect or wide trees, or with perfect trees and promises to avoid closed
sets. Each profile occurs with `2^ℵ₁ > 𝔠` and with `2^ℵ₁ = 𝔠`.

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

/-- `𝔟, 𝔡, non(ℳ) > ℵ₁ = 𝔰 = cov(ℳ)`, with Borel's conjecture, `2^ℵ₁ > 𝔠` and no Souslin
trees. -/
theorem realised_laver_noTree_power :
    (withoutTree true true true true false true true false).Realised.{u} :=
  realised_noSouslin_laver true

/-- `𝔟, 𝔡, non(ℳ) > ℵ₁ = 𝔰 = cov(ℳ)`, with Borel's conjecture, `2^ℵ₁ = 𝔠` and no Souslin
trees. -/
theorem realised_laver_noTree :
    (withoutTree false true true true false true true false).Realised.{u} :=
  realised_noSouslin_laver false

/-- `𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁ = 𝔰`, with `2^ℵ₁ > 𝔠` and no Souslin trees. -/
theorem realised_hechler_noTree_power :
    (withoutTree true true true true true true false false).Realised.{u} :=
  realised_noSouslin_hechler true

/-- `𝔡, cov(ℳ), non(ℳ) > ℵ₁ = 𝔰 = 𝔟`, with `2^ℵ₁ > 𝔠` and no Souslin trees. -/
theorem realised_narrow_noTree_power :
    (withoutTree true true false true true true false false).Realised.{u} :=
  realised_noSouslin_narrowSets true

/-- All five cardinals are `ℵ₁`, there is no partition of Cantor space into `ℵ₁` closed sets, and
there are no Souslin trees, with `2^ℵ₁ > 𝔠`. -/
theorem realised_noPartition_noTree_power :
    (withoutTree true true false false false false false false).Realised.{u} :=
  realised_noSouslin_noPartition true

/-- All five cardinals are `ℵ₁`, there is no partition of Cantor space into `ℵ₁` closed sets, and
there are no Souslin trees, with `2^ℵ₁ = 𝔠`. -/
theorem realised_noPartition_noTree :
    (withoutTree false true false false false false false false).Realised.{u} :=
  realised_noSouslin_noPartition false

/-- `non(ℳ) > ℵ₁ = 𝔡`, there is no partition of Cantor space into `ℵ₁` closed sets, and there are no
Souslin trees, with `2^ℵ₁ > 𝔠`. -/
theorem realised_noPartition_uniformity_noTree_power :
    (withoutTree true true false false false true false false).Realised.{u} :=
  realised_noSouslin_noPartition_uniformity true

/-- `non(ℳ) > ℵ₁ = 𝔡`, there is no partition of Cantor space into `ℵ₁` closed sets, and there are no
Souslin trees, with `2^ℵ₁ = 𝔠`. -/
theorem realised_noPartition_uniformity_noTree :
    (withoutTree false true false false false true false false).Realised.{u} :=
  realised_noSouslin_noPartition_uniformity false

/-- `𝔰, 𝔡, cov(ℳ), non(ℳ) > ℵ₁ = 𝔟`, with `2^ℵ₁ > 𝔠` and no Souslin trees. -/
theorem realised_bigFamilies_cohen_noTree_power :
    (withoutTree true false false true true true false false).Realised.{u} :=
  realised_noSouslin_bigFamilies_cohen true

/-- `𝔰, 𝔡, cov(ℳ), non(ℳ) > ℵ₁ = 𝔟`, with `2^ℵ₁ = 𝔠` and no Souslin trees. -/
theorem realised_bigFamilies_cohen_noTree :
    (withoutTree false false false true true true false false).Realised.{u} :=
  realised_noSouslin_bigFamilies_cohen false

/-- All five cardinals are `ℵ₁` and Cantor space has a partition into `ℵ₁` closed sets, with
`2^ℵ₁ > 𝔠` and no Souslin trees. -/
theorem realised_sacks_noTree_power :
    (withoutTree true true false false false false false true).Realised.{u} :=
  realised_noSouslin_sacks true

/-- All five cardinals are `ℵ₁` and Cantor space has a partition into `ℵ₁` closed sets, with
`2^ℵ₁ = 𝔠` and no Souslin trees. -/
theorem realised_sacks_noTree :
    (withoutTree false true false false false false false true).Realised.{u} :=
  realised_noSouslin_sacks false

/-- Only `non(ℳ)` is greater than `ℵ₁` and Cantor space has a partition into `ℵ₁` closed sets, with
`2^ℵ₁ > 𝔠` and no Souslin trees. -/
theorem realised_partition_uniformity_noTree_power :
    (withoutTree true true false false false true false true).Realised.{u} :=
  realised_noSouslin_partition_uniformity true

/-- Only `non(ℳ)` is greater than `ℵ₁` and Cantor space has a partition into `ℵ₁` closed sets, with
`2^ℵ₁ = 𝔠` and no Souslin trees. -/
theorem realised_partition_uniformity_noTree :
    (withoutTree false true false false false true false true).Realised.{u} :=
  realised_noSouslin_partition_uniformity false

end TopologyByExample.Forcing.UniverseProfile
