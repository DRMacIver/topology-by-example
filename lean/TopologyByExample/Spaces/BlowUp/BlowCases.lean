/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderRealizationProduct
public import TopologyByExample.Spaces.CWTubeTorsion
public import TopologyByExample.Spaces.CWTubePerfect
public import TopologyByExample.Spaces.CWTubeProducts
public import TopologyByExample.Spaces.KleinHigman
public import TopologyByExample.Theorems.AcyclicTransfers
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01

/-!
# Rationally acyclic order complexes for the blow-up construction

Three acyclic complexes have perfect fundamental group. A product with
a suspension introduces torsion in degree two while leaving the group
unchanged. The Klein bottle attachment and its product with an acyclic
complex give torsion in degree one with different fundamental groups.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BlowUp.Examples

open McCord CWComplexes CWTube FinitePoset

/-- A finite order with rationally acyclic realisation, recording five
invariants of the fundamental group and integral homology. -/
structure Order (a f t h u : Bool) where
  /-- The underlying set. -/
  P : Type
  /-- Its partial order. -/
  [order : PartialOrder P]
  /-- The order has finitely many points. -/
  [points : Fintype P]
  rational : RationallyAcyclicSpace (Realization P)
  abelian : AbelianFundamentalGroupSpace (Realization P) ↔ a
  finite : FiniteFundamentalGroupSpace (Realization P) ↔ f
  torsionFree : TorsionFreeFundamentalGroupSpace (Realization P) ↔ t
  first : TrivialFirstHomologySpace (Realization P) ↔ h
  homology : TorsionFreeHomologySpace (Realization P) ↔ u

attribute [local instance] Order.order Order.points Order.rational

variable {a f t h u : Bool}

/-- Torsion in the first order complex survives on the product order.
The fundamental group is the product of the two groups. -/
def Order.product {a' f' t' h' : Bool} (b : Order a' f' t' h' false) (c : Order a f t h u) :
    Order (a' && a) (f' && f) (t' && t) (h' && h) false := by
  let e := WeakComparison.ofHomeomorph (Realization.prodHomeomorph b.P c.P)
  have := b.rational.pathConnected
  have := c.rational.pathConnected
  refine {
    P := b.P × c.P
    rational := e.rationallyAcyclicSpace_iff.mpr
      (AcyclicFactor.prod_rationallyAcyclic_iff_of_rationallyAcyclic_right.mpr b.rational)
    abelian := e.abelianFundamentalGroupSpace_iff.trans ?_
    finite := e.finiteFundamentalGroupSpace_iff.trans ?_
    torsionFree := e.torsionFreeFundamentalGroupSpace_iff.trans ?_
    first := e.trivialFirstHomologySpace_iff.trans ?_
    homology := e.torsionFreeHomologySpace_iff.trans ?_ }
  · rw [prod_abelianFundamentalGroup_iff, b.abelian, c.abelian, Bool.and_eq_true]
  · rw [prod_finiteFundamentalGroup_iff, b.finite, c.finite, Bool.and_eq_true]
  · rw [prod_torsionFreeFundamentalGroup_iff, b.torsionFree, c.torsionFree, Bool.and_eq_true]
  · rw [TubeProducts.product_first, b.first, c.first, Bool.and_eq_true]
  exact iff_of_false (fun k ↦ Bool.false_ne_true (b.homology.mp
    (prod_torsionFreeHomology_reflect.1 k))) Bool.false_ne_true

/-- An acyclic complex with a nonabelian fundamental group. -/
def perfect (P : Type) [PartialOrder P] [Fintype P] [AcyclicSpace (Realization P)]
    (ha : ¬AbelianFundamentalGroupSpace (Realization P))
    (hf : FiniteFundamentalGroupSpace (Realization P) ↔ f)
    (ht : TorsionFreeFundamentalGroupSpace (Realization P) ↔ t) :
    Order false f t true true where
  P := P
  rational := acyclic_rationallyAcyclic
  abelian := iff_of_false ha Bool.false_ne_true
  finite := hf
  torsionFree := ht
  first := iff_of_true acyclic_trivialFirstHomology rfl
  homology := iff_of_true acyclic_torsionFreeHomology rfl

attribute [local instance] Small.acyclic Double.acyclic Large.acyclic Torsion.simply

/-- The binary icosahedral group. -/
def small : Order false true false true true :=
  perfect Small.P Small.nonabelian (iff_of_true Small.finite rfl)
    (iff_of_false Small.torsion Bool.false_ne_true)

/-- A free product of two copies of the binary icosahedral group. -/
def double : Order false false false true true :=
  perfect Double.P Double.nonabelian (iff_of_false Double.infinite Bool.false_ne_true)
    (iff_of_false Double.torsion Bool.false_ne_true)

/-- Higman's group. -/
def large : Order false false true true true :=
  perfect Large.P Large.nonabelian (iff_of_false Large.infinite Bool.false_ne_true)
    (iff_of_true Large.torsionFree rfl)

/-- The suspension of the projective plane. -/
def suspended : Order true true true true false where
  P := Torsion.P
  rational := Torsion.rational
  abelian := iff_of_true simplyConnected_abelianFundamentalGroup rfl
  finite := iff_of_true simplyConnected_finiteFundamentalGroup rfl
  torsionFree := iff_of_true simplyConnected_torsionFreeFundamentalGroup rfl
  first := iff_of_true simplyConnected_trivialFirstHomology rfl
  homology := iff_of_false Torsion.torsion Bool.false_ne_true

/-- The Klein bottle attachment to the four-block Higman complex. -/
def klein : Order false false true false false := by
  let P := DoubleCylinder.KleinAttachment.Model
  have : T0Space P := t0Space_of_isUpperSet (α := P)
  let _ : PartialOrder P := specializationOrder P
  let _ : Fintype P := Fintype.ofFinite P
  exact {
    P := P
    rational := KleinHigman.rational
    abelian := iff_of_false KleinHigman.nonabelian Bool.false_ne_true
    finite := iff_of_false KleinHigman.infinite Bool.false_ne_true
    torsionFree := iff_of_true KleinHigman.torsionFree rfl
    first := iff_of_false KleinHigman.first Bool.false_ne_true
    homology := iff_of_false KleinHigman.torsion Bool.false_ne_true }

end TopologyByExample.BlowUp.Examples
