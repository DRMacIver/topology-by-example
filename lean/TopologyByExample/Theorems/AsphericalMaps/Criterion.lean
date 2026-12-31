/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AsphericalMaps.Comparison
import TopologyByExample.Theorems.ManifoldFixedPoints
import TopologyByExample.Theorems.BinaryCW
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A fixed point criterion from fundamental group endomorphisms

On a compact CW complex a map homotopic to a constant has Lefschetz
number one. A fixed-point-free map homotopic to the identity forces the
Euler characteristic to vanish. Together these facts suffice whenever
the fundamental group of an aspherical space admits only trivial or
inner endomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes

universe u

variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [CWComplexSpace X]

/-- A nullhomotopic self-map has a fixed point. -/
theorem fixedPoint_of_nullhomotopic (f : C(X, X)) (h : f.Nullhomotopic) :
    ∃ x, f x = x := by
  obtain ⟨x, hx⟩ := h
  let a := ContinuousMap.const X (PUnit.unit : PUnit.{u + 1})
  let b := ContinuousMap.const PUnit.{u + 1} x
  have : CWComplexSpace PUnit.{u + 1} := discrete_cwComplexSpace
  have : RationallyAcyclicSpace PUnit.{u + 1} := contractible_rationallyAcyclic
  have hn : Lefschetz.number f = 1 :=
    (Lefschetz.number_homotopic hx).trans
      ((Lefschetz.number_comp_comm a b).trans (Lefschetz.number_acyclic _))
  exact Lefschetz.lefschetz f (by rw [hn]; exact one_ne_zero)

/-- A compact connected aspherical CW complex of nonzero Euler characteristic
has the fixed point property if every endomorphism of its fundamental group
is trivial or inner. -/
theorem TrivialOrInner.fixedPoint {G : Type*} [Group G] [PathConnectedSpace X]
    [AsphericalSpace X] (h : TrivialOrInner G) (x : X) (e : G ≃* FundamentalGroup X x)
    (hχ : ¬EulerCharacteristicZeroSpace X) : FixedPointProperty X := by
  constructor
  intro f hf
  let g : C(X, X) := ⟨f, hf⟩
  rcases h.selfMap x e g with hg | hg
  · exact fixedPoint_of_nullhomotopic g hg
  by_contra! hfree
  exact hχ (FixedPointIndex.eulerCharacteristicZero_of_motion g hg hfree)

assert_standard_axioms lift_with_endomorphism
assert_standard_axioms TrivialOrInner.selfMap
assert_standard_axioms TrivialOrInner.fixedPoint

end TopologyByExample.CWComplexes
