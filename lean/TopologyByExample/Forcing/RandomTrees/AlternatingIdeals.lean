/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTrees.LaverNoTree
public import TopologyByExample.Forcing.RandomTrees.NoTree
public import TopologyByExample.Forcing.RandomTrees.Supplies

/-!
# The principle for directed ideals after an alternating iteration

Over a model of CH, let the poset which adds uncountable sets inside all good ideals alternate with
another iterand which satisfies the isomorphism condition, in a countable support iteration of
length `ω₂`. The first poset is used at the even stages, among them all limit stages. So the
principle for directed ideals on `ω₁` holds in the last model, and after adding any infinite number
of random reals to it there are no Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel ProperIteration

variable {M : CTM.{u}} (hκ : aleph2In M.carrier ∈ M.carrier)
  (ho : ZFSet.IsOrdinal (aleph2In M.carrier)) {B : CSIterSpec M (aleph2In M.carrier)}
  {G : Set ZFSet.{u}}

/-- **The principle after an alternating iteration.** If the poset for all good ideals, at the even
stages, alternates with another iterand which satisfies the isomorphism condition, then the
principle for directed ideals on `ω₁` holds in the last model. -/
theorem idealPrincipleIn_alternate (hCH : CHIn M.carrier)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q)
    (hG : IsGeneric (csIterPoset M (alternate (idealSpec M hκ ho) B) (ZFSet.mem_insert _ _)) G) :
    IdealPrincipleIn (M.extend _ hG).carrier := by
  refine idealPrincipleIn_of_limits (allPic_alternate (supplies_ideal_isPicIn hκ ho) hB) hCH hG
    fun α hα hl K hK h1 ↦ ?_
  have h := mix_of_mem _ (supplies_ideal hκ ho) hα (mem_evens_of_isLimitOrdinal hα hl) hK h1
  exact h ▸ addsIdealSets_idealPoset _

/-- After the alternating iteration, adding any infinite number of random reals gives a model
without Souslin trees. -/
theorem alternate_random_not_existsBinarySouslinTreeIn (hCH : CHIn M.carrier)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q)
    (hG : IsGeneric (csIterPoset M (alternate (idealSpec M hκ ho) B) (ZFSet.mem_insert _ _)) G)
    {κ : ZFSet.{u}} (hκG : κ ∈ (M.extend _ hG).carrier) (hω : ZFSet.omega ⊆ κ) {H : Set ZFSet.{u}}
    (hH : IsGeneric (randomPoset (M.extend _ hG).carrier κ hκG hω) H) :
    ¬ ExistsBinarySouslinTreeIn
      ((M.extend _ hG).extend (randomPoset (M.extend _ hG).carrier κ hκG hω) hH).carrier :=
  randomPoset_not_existsBinarySouslinTreeIn_of_idealPrincipleIn (M.extend _ hG) hκG hω
    (idealPrincipleIn_alternate hκ ho hCH hB hG) hH

end TopologyByExample.Forcing.RandomTrees
