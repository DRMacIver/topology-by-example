/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.SetTheory.Cardinal.Aleph

/-!
# Spaces of cardinality aleph one

The open extension preserves this cardinality. A bound on its power set bounds the
weight of every topology on a set of this size.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal TopologicalSpace

namespace TopologyByExample.CardinalityAlephOne

universe u

/-- Adjoining one point to a set of size aleph one preserves its cardinality. -/
theorem openExtension {X : Type u} (h : #X = aleph 1) :
    #(OpenExtension X) = aleph 1 := by
  change #(Option X) = _
  rw [mk_option, h, add_one_eq (aleph0_le_aleph _)]

/-- When the power of aleph one equals the continuum, even the basis of all open
sets has cardinality at most the continuum. -/
theorem weight_of_power (h : (2 : Cardinal.{0}) ^ aleph 1 = 𝔠)
    {X : Type u} [TopologicalSpace X] (hx : #X = aleph 1) :
    WeightAtMostContinuum X := by
  have hpow : (2 : Cardinal.{u}) ^ aleph 1 = 𝔠 := by
    simpa only [lift_power, lift_ofNat, lift_aleph, Ordinal.lift_one, lift_continuum]
      using congrArg lift.{u, 0} h
  refine ⟨⟨{U : Set X | IsOpen U}, isTopologicalBasis_opens, ?_⟩⟩
  exact (mk_set_le _).trans (by rw [mk_set, hx, hpow])

end TopologyByExample.CardinalityAlephOne
