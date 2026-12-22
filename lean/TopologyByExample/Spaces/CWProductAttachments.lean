/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RationalProductGadgets

/-!
# Four modifications of a product of compact connected CW-complexes

An arc and a single oscillating mapping cylinder each mark a point intrinsically.
A prism and a pair of oscillating cylinders at opposite ends of a prism admit
fixed-point-free homeomorphisms when the product has a free motion. All four
constructions preserve the homotopy type. We keep the algebraic invariants of
the product separate from the effects of the attachment.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.CWProducts

open CWComplexes CWManifolds Wild GraphStick CWGadgetVariants SphereGadgets

/-- Parameters for the homotopy invariants of the products considered here. -/
structure Invariants where
  /-- Finiteness of the fundamental group. -/
  finite : Bool
  /-- Vanishing of the first integral homology group. -/
  first : Bool
  /-- Torsion-freeness of all integral homology groups. -/
  free : Bool
  /-- Vanishing of the Euler characteristic. -/
  zero : Bool
  /-- Acyclicity over the rationals. -/
  rational : Bool
  /-- Commutativity of the fundamental group. -/
  abelian : Bool
  /-- Torsion-freeness of the fundamental group. -/
  groupFree : Bool

/-- In the Higman and binary icosahedral examples, the fundamental group is
nonabelian and contains torsion exactly when it is finite. -/
def acyclicFactors (finite first free zero rational : Bool) : Invariants :=
  ⟨finite, first, free, zero, rational, false, !finite⟩

/-- Homotopy invariants shared by the product and all its modifications. -/
structure Algebra (i : Invariants) (X : Type) [TopologicalSpace X] : Prop where
  abelian : AbelianFundamentalGroupSpace X ↔ i.abelian
  asph : ¬AsphericalSpace X
  finite : FiniteFundamentalGroupSpace X ↔ i.finite
  torsionFree : TorsionFreeFundamentalGroupSpace X ↔ i.groupFree
  first : TrivialFirstHomologySpace X ↔ i.first
  homology : TorsionFreeHomologySpace X ↔ i.free
  euler : EulerCharacteristicZeroSpace X ↔ i.zero
  rational : RationallyAcyclicSpace X ↔ i.rational

/-- An example together with the effect of the construction on its symmetries. -/
structure Example (i : Invariants) (orbits hfpp fpp : Bool) where
  /-- The space obtained after modifying the product. -/
  X : Type
  /-- The topology of the modified product. -/
  [top : TopologicalSpace X]
  cw : CWComplexSpace X
  compact : CompactSpace X
  connected : PreconnectedSpace X
  nonempty : Nonempty X
  algebra : Algebra i X
  nonhomogeneous : ¬HomogeneousSpace X
  finiteOrbits : FinitelyManyOrbitsSpace X ↔ orbits
  homeoFixed : HomeomorphismFixedPointProperty X ↔ hfpp
  fixed : FixedPointProperty X ↔ fpp

variable {i : Invariants} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Transfer all the homotopy invariants at once. -/
theorem Algebra.transfer (h : Algebra i X) (e : ContinuousMap.HomotopyEquiv Y X) :
    Algebra i Y where
  abelian := (abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).trans h.abelian
  asph a := h.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp a)
  finite := (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).trans h.finite
  torsionFree := (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).trans h.torsionFree
  first := (trivialFirstHomologySpace_iff_of_homotopyEquiv e).trans h.first
  homology := (torsionFreeHomologySpace_iff_of_homotopyEquiv e).trans h.homology
  euler := (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).trans h.euler
  rational := (rationallyAcyclicSpace_iff_of_homotopyEquiv e).trans h.rational

/-- Express a positive fact by a true Boolean. -/
theorem yes {p : Prop} (h : p) : p ↔ (true : Bool) := iff_of_true h rfl

/-- Express a negative fact by a false Boolean. -/
theorem no {p : Prop} (h : ¬p) : p ↔ (false : Bool) := iff_of_false h Bool.false_ne_true

attribute [local instance] unitInterval_cwComplexSpace

local instance {B : Type} [TopologicalSpace B] [CWComplexSpace B] [CompactSpace B] [T2Space B] :
    CWComplexSpace (B × I) := prod_cwComplex_of_locallyCompact_left

variable [CWComplexSpace X] [CompactSpace X] [T2Space X] [PathConnectedSpace X] [Nontrivial X]

/-- The arc gives finitely many orbits and marks its attachment point. -/
def arc {f : Bool} (h : Algebra i X) (hc : ∀ x : X, IsPreconnected ({x}ᶜ : Set X))
    (hs : FiniteStabilizerOrbits (point X)) (hf : FixedPointProperty X ↔ f) :
    Example i true true f where
  X := CWStick X (point X)
  cw := point_cw _
  compact := cwStick_compactSpace
  connected := cwStick_connectedSpace.toPreconnectedSpace
  nonempty := inferInstance
  algebra := h.transfer cwStickHomotopyEquiv
  nonhomogeneous := cwStick_not_homogeneous_of_preconnected _
  finiteOrbits := yes hs.stick
  homeoFixed := yes (cwStick_hfpp hc _)
  fixed := ⟨fun a ↦ hf.mp (PolishSpaces.wedgeAt_fixedPointProperty_iff.mp a).1,
    fun a ↦ PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr
      ⟨hf.mpr a, PolishSpaces.unitInterval_fixedPointProperty⟩⟩

/-- The single cylinder marks its attachment point and contributes infinitely many orbits. -/
def single {f : Bool} (h : Algebra i X) (hc : ∀ x : X, IsPreconnected ({x}ᶜ : Set X))
    (hf : FixedPointProperty X ↔ f) : Example i false true f where
  X := Attach (point X)
  cw := attach_cw
  compact := attach_compact
  connected := attach_connected
  nonempty := inferInstance
  algebra := h.transfer (attachEquiv _)
  nonhomogeneous _ := attach_infinite (x := point X) hc
    (HomeoGroups.homogeneous_finitelyManyOrbits (X := Attach (point X)))
  finiteOrbits := no (attach_infinite hc)
  homeoFixed := yes (attach_hfpp hc)
  fixed := ⟨fun a ↦ hf.mp (PolishSpaces.wedgeAt_fixedPointProperty_iff.mp a).1,
    fun a ↦ PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr
      ⟨hf.mpr a, OscillatingCylinder.fixedPointProperty⟩⟩

/-- Reflect the interval while moving the product and interchange the two attachments. -/
def twins (h : Algebra i X) (hm : ∃ g, IsFreeMotion (point X) g) :
    Example i false false false where
  X := Paired (point X)
  cw := paired_cw
  compact := paired_compact
  connected := paired_connected
  nonempty := inferInstance
  algebra := h.transfer (pairedEquiv _)
  nonhomogeneous _ := paired_infinite (x := point X)
    (HomeoGroups.homogeneous_finitelyManyOrbits (X := Paired (point X)))
  finiteOrbits := no paired_infinite
  homeoFixed := no (paired_of_isFreeMotion hm.choose_spec)
  fixed := no fun _ ↦ paired_of_isFreeMotion hm.choose_spec HomeoGroups.fixedPointProperty_hfpp

/-- The prism of a product with finitely many orbits. -/
def prism {f : Bool} (h : Algebra i X) (ho : FinitelyManyOrbitsSpace X)
    (hf : FixedPointProperty (X × I) ↔ f) (hh : HomeomorphismFixedPointProperty (X × I) ↔ f) :
    Example i true f f where
  X := X × I
  cw := inferInstance
  compact := inferInstance
  connected := inferInstance
  nonempty := inferInstance
  algebra :=
    have := PolishSpaces.unitInterval_contractible
    h.transfer prodHomotopyEquivOfContractibleRight
  nonhomogeneous := cylinder_not_homogeneous
  finiteOrbits :=
    have := unitInterval_finitelyManyOrbits
    yes HomeoGroups.prod_finitelyManyOrbits
  homeoFixed := hh
  fixed := hf

/-- For a moving product the choice of orbit count and of the homeomorphism fixed-point
property can be made independently. -/
def moving (h : Algebra i X) (hc : ∀ x : X, IsPreconnected ({x}ᶜ : Set X))
    (hs : FiniteStabilizerOrbits (point X)) (hm : ∃ g, IsFreeMotion (point X) g)
    (o a : Bool) : Example i o a false := by
  have hf := no (not_fixedPointProperty_of_isFreeMotion hm.choose_spec)
  have hh := cylinder_not_hfpp (hm.choose 1) hm.choose_spec.2.2.2
  cases o <;> cases a
  · exact twins h hm
  · exact single h hc hf
  · exact prism h hs.finitelyManyOrbits
      (no fun _ ↦ hh HomeoGroups.fixedPointProperty_hfpp) (no hh)
  · exact arc h hc hs hf

/-- Two ways to mark a product with the fixed-point property. -/
def marked (h : Algebra i X) (hc : ∀ x : X, IsPreconnected ({x}ᶜ : Set X))
    (hs : FiniteStabilizerOrbits (point X)) (hf : FixedPointProperty X)
    (o : Bool) : Example i o true true := by
  cases o
  · exact single h hc (yes hf)
  · exact arc h hc hs (yes hf)

/-- The rationally acyclic case needs no stabilizer calculation, since its prism
also has the fixed-point property. -/
def acyclicProduct {b c : Bool} (h : Algebra (acyclicFactors b c false false true) X)
    (hc : ∀ x : X, IsPreconnected ({x}ᶜ : Set X)) (ho : FinitelyManyOrbitsSpace X)
    (o : Bool) : Example (acyclicFactors b c false false true) o true true := by
  have : RationallyAcyclicSpace X := h.rational.mpr rfl
  cases o
  · exact single h hc (yes cw_compact_rationallyAcyclic_fixedPointProperty)
  · have := PolishSpaces.unitInterval_contractible
    have : RationallyAcyclicSpace (X × I) :=
      (rationallyAcyclicSpace_iff_of_homotopyEquiv
        prodHomotopyEquivOfContractibleRight).mpr ‹RationallyAcyclicSpace X›
    have hf := cw_compact_rationallyAcyclic_fixedPointProperty (X := X × I)
    exact prism h ho (yes hf) (yes HomeoGroups.fixedPointProperty_hfpp)

end TopologyByExample.CWProducts
