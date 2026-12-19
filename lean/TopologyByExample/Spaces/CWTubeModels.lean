/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeProducts
public import TopologyByExample.Spaces.CWTubeInvariants
public import TopologyByExample.Spaces.CWTubePerfect
public import TopologyByExample.Spaces.CWTubeAbelian
public import TopologyByExample.Spaces.CWTubeTorsion

/-!
# Six orders giving closed manifolds with prescribed fundamental groups

The binary icosahedral group, its free square and Higman's group give
three perfect groups. A circle wedged with a sphere and its product with
an acyclic complex carry nonzero first homology. The suspension of the
projective plane introduces integral torsion without changing the
fundamental group in a product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ManifoldProducts

open CWComplexes CWTube McCord TubeProducts

variable {a f t h u : Bool}

/-- Thicken the prescribed order while retaining the five invariants. -/
def thicken (P : Type) [PartialOrder P] [Fintype P] [PathConnectedSpace (Realization P)]
    (he : ¬EulerCharacteristicZeroSpace (Realization P))
    (ha : AbelianFundamentalGroupSpace (Realization P) ↔ a)
    (hf : FiniteFundamentalGroupSpace (Realization P) ↔ f)
    (ht : TorsionFreeFundamentalGroupSpace (Realization P) ↔ t)
    (hh : TrivialFirstHomologySpace (Realization P) ↔ h)
    (hu : TorsionFreeHomologySpace (Realization P) ↔ u) : Base a f t h u where
  X := Around.M P
  cw := Around.cw P
  compact := Around.compact P
  path := Around.path P
  hom := Around.hom P
  euler := Around.nonzero P he
  abelian := (Around.abelian_iff P).trans ha
  finite := (Around.finite_iff P).trans hf
  torsionFree := (Around.torsionFree_iff P).trans ht
  first := (Around.first_iff P).trans hh
  homology := (Around.homology_iff P).trans hu

/-- In the acyclic case the Euler characteristic is one before thickening. -/
def perfect (P : Type) [PartialOrder P] [Fintype P] (hp : AcyclicSpace (Realization P))
    (ha : ¬AbelianFundamentalGroupSpace (Realization P))
    (hf : FiniteFundamentalGroupSpace (Realization P) ↔ f)
    (ht : TorsionFreeFundamentalGroupSpace (Realization P) ↔ t) :
    Base false f t true true := by
  have := hp.pathConnected
  have : RationallyAcyclicSpace (Realization P) := acyclic_rationallyAcyclic
  exact thicken P rationallyAcyclic_not_eulerCharacteristicZero
    (iff_of_false ha (by decide)) hf ht (iff_of_true acyclic_trivialFirstHomology rfl)
    (iff_of_true acyclic_torsionFreeHomology rfl)

/-- A finite perfect group. -/
def small : Base false true false true true :=
  perfect Small.P Small.acyclic Small.nonabelian (iff_of_true Small.finite rfl)
    (iff_of_false Small.torsion (by decide))

/-- An infinite perfect group with torsion. -/
def double : Base false false false true true :=
  perfect Double.P Double.acyclic Double.nonabelian (iff_of_false Double.infinite (by decide))
    (iff_of_false Double.torsion (by decide))

/-- An infinite torsion-free perfect group. -/
def large : Base false false true true true :=
  perfect Large.P Large.acyclic Large.nonabelian (iff_of_false Large.infinite (by decide))
    (iff_of_true Large.torsionFree rfl)

/-- A cyclic group with a finite nonabelian direct factor. -/
def mixed : Base false false false false true := by
  have := Nonabelian.pathConnected
  exact thicken Nonabelian.P Nonabelian.euler
    (iff_of_false Nonabelian.nonabelian (by decide)) (iff_of_false Nonabelian.infinite (by decide))
    (iff_of_false Nonabelian.torsion (by decide)) (iff_of_false Nonabelian.first (by decide))
    (iff_of_true Nonabelian.homology rfl)

/-- An infinite cyclic fundamental group. -/
def cyclic : Base true false true false true := by
  have := Abelian.pathConnected
  exact thicken Abelian.P Abelian.euler
    (iff_of_true Abelian.abelian rfl) (iff_of_false Abelian.infinite (by decide))
    (iff_of_true Abelian.torsionFree rfl) (iff_of_false Abelian.first (by decide))
    (iff_of_true Abelian.homology rfl)

/-- A simply connected manifold with torsion in second homology. -/
def simpleT : Base true true true true false := by
  have := Torsion.simply
  exact thicken Torsion.P Torsion.euler
    (iff_of_true simplyConnected_abelianFundamentalGroup rfl)
    (iff_of_true simplyConnected_finiteFundamentalGroup rfl)
    (iff_of_true simplyConnected_torsionFreeFundamentalGroup rfl)
    (iff_of_true simplyConnected_trivialFirstHomology rfl)
    (iff_of_false Torsion.torsion (by decide))

end TopologyByExample.ManifoldProducts
