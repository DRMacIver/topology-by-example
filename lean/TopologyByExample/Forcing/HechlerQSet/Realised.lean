/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.HechlerQSet.Model
import TopologyByExample.Forcing.Universe.Partition

/-!
# Profiles with `𝔰 = ℵ₁ < 𝔟` and an uncountable `Q`-set

Iterate Hechler forcing together with posets which make each subset of a fixed set of `ℵ₁` reals a
relative `F_σ` set. The result has `𝔰 = ℵ₁`, while `𝔟`, `cov(ℳ)` and `non(ℳ)` are larger, and it has
an uncountable `Q`-set. The Souslin trees can be kept or destroyed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel

/-- `𝔰 = ℵ₁ < 𝔟, cov(ℳ), non(ℳ)`, with `2^ℵ₁ = 𝔠` and an uncountable `Q`-set, where Souslin's
hypothesis has either truth value. -/
theorem realised_hechler_qset (sh : Bool) :
    (withQSet true true true true true false false sh).Realised.{u} := by
  obtain ⟨N, h, hp, hs, hb, hc, hQ, hT⟩ := Avoid.exists_ctm_qset.{u} (sh = true)
  refine realised_withQSet N ?_ hT hQ (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs)
  have h0 := continuumEqAleph2In_implies_not_chIn h
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  constructor <;> simp [withQSet, withTree, *]

/-- The profile with a Souslin tree. -/
theorem realised_hechler_qset_tree :
    (withQSet true true true true true false false false).Realised.{u} :=
  realised_hechler_qset false

/-- The profile with Souslin's hypothesis. -/
theorem realised_hechler_qset_noTree :
    (withQSet true true true true true false false true).Realised.{u} :=
  realised_hechler_qset true

end TopologyByExample.Forcing.UniverseProfile
