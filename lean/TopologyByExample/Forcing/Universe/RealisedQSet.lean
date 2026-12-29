/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalQ.Model
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# An uncountable `Q`-set with a small nonmeagre set

A finite support iteration makes the reals of a ground model of size `ℵ₁` into a `Q`-set, and
keeps `ℵ₁` Cohen reals nonmeagre. This gives two profiles, with and without a Souslin tree.
For the case with a tree, `DiagonalQ.exists_joint` also gives a nontrivial automorphism of
`𝒫(ω)/Fin` in the same profile.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel

private theorem qset_realised {N : CTM.{u}} (h : ContinuumEqAleph2In N.carrier)
    (hp : PowerAleph1EqContinuumIn N.carrier) (hQ : ExistsQSetIn N.carrier)
    (hc : ¬ MeagreCoveringEqAleph1In N.carrier) (hn : MeagreUniformityEqAleph1In N.carrier)
    (sh : Bool) (hT : sh ↔ ¬ ExistsBinarySouslinTreeIn N.carrier) :
    (withQSet true false true true false false false sh).Realised.{u} := by
  have hs := meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn
  refine realised_withQSet N ?_ hT hQ (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs)
  have h0 := continuumEqAleph2In_implies_not_chIn h
  have hb := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hc
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  constructor <;> simp [withQSet, withTree, *]

/-- `𝔰 = 𝔟 = non(ℳ) = ℵ₁ < cov(ℳ)`, with an uncountable `Q`-set and a Souslin tree. -/
theorem realised_qset_tree :
    (withQSet true false true true false false false false).Realised.{u} := by
  obtain ⟨N, h, hp, hQ, hc, hn, hT⟩ := exists_ctm_qset_souslinTree.{u}
  exact qset_realised h hp hQ hc hn false (by simp [hT])

/-- `𝔰 = 𝔟 = non(ℳ) = ℵ₁ < cov(ℳ)`, with an uncountable `Q`-set and no Souslin trees. -/
theorem realised_qset_noTree :
    (withQSet true false true true false false false true).Realised.{u} := by
  obtain ⟨N, h, hp, hQ, hc, hn, hT⟩ := exists_ctm_qset_not_souslinTree.{u}
  exact qset_realised h hp hQ hc hn true (by simp [hT])

end TopologyByExample.Forcing.UniverseProfile
