/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.TowerQSet.Model
import TopologyByExample.Forcing.Universe.Partition

/-!
# Profiles with `𝔱 = ℵ₁ < 𝔰, 𝔟` and an uncountable `Q`-set

Iterate Hechler forcing, Laver-Prikry forcing, and posets which make each subset of a fixed set of
`ℵ₁` reals a relative `F_σ` set, and keep a tower of length `ω₁`. The result has `𝔱 = ℵ₁`, while
`𝔰`, `𝔟`, `cov(ℳ)` and `non(ℳ)` are larger, and it has an uncountable `Q`-set. The Souslin trees can
be kept or destroyed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel

/-- `𝔱 = ℵ₁ < 𝔰, 𝔟, cov(ℳ), non(ℳ)`, with `2^ℵ₁ = 𝔠` and an uncountable `Q`-set, where Souslin's
hypothesis has either truth value. -/
theorem realised_tower_qset (sh : Bool) :
    (withQSet false true true true true false false sh).Realised.{u} := by
  obtain ⟨N, h, hp, ht, hs, hb, hc, hQ, hT⟩ := Tower.exists_ctm_qset.{u} (sh = true)
  refine realised_withQSet N ?_ hT hQ ht
  have h0 := continuumEqAleph2In_implies_not_chIn h
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  constructor <;> simp [withQSet, withTree, *]

/-- The profile with a Souslin tree. -/
theorem realised_tower_qset_tree :
    (withQSet false true true true true false false false).Realised.{u} :=
  realised_tower_qset false

/-- The profile with Souslin's hypothesis. -/
theorem realised_tower_qset_noTree :
    (withQSet false true true true true false false true).Realised.{u} :=
  realised_tower_qset true

end TopologyByExample.Forcing.UniverseProfile
