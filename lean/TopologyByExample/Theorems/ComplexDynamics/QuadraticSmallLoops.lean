/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticFatouAccumulation
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticGroups
public import TopologyByExample.Theorems.SmallCircleLoops
import TopologyByExample.Theorems.PlaneTopology.SmallFrontierCircles

/-!
# Small essential loops at every point of a quadratic Julia set

When the Julia set is locally connected and the interior of the
filled set is disconnected, every relative neighbourhood of every
point contains a continuum of loops distinguished by homomorphisms
on the ambient abelianised fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {c : ℂ} [LocallyConnectedSpace (juliaSet c)]

attribute [local instance] dimAtMostOneSpace_juliaSet locallyPathConnectedSpace_juliaSet

/-- Each relative neighbourhood contains a circle. -/
theorem small_circles_juliaSet (hc : ¬IsPreconnected (interior (filledJuliaSet c)))
    (x : juliaSet c) (U : Set (juliaSet c)) (hu : U ∈ 𝓝 x) :
    ¬NoSimpleClosedCurve U := by
  have := (locallyConnectedSpace_filledJuliaSet_iff_juliaSet c).mpr inferInstance
  exact small_circles_of_infinite_interior_components (isCompact_filledJuliaSet c)
    isConnected_filledJuliaSet_of_locallyConnectedSpace.isPreconnected
    (isConnected_compl_filledJuliaSet c).isPreconnected
    (x := x) (fun _ h ↦ infinite_fatou_components_near hc x.property h) U hu

/-- The failure of semilocal simple connectivity is at every point. -/
theorem small_essential_loops_juliaSet (hc : ¬IsPreconnected (interior (filledJuliaSet c)))
    (x : juliaSet c) {U : Set (juliaSet c)} (hu : U ∈ 𝓝 x) :
    ∃ p : Path x x, (∀ t, p t ∈ U) ∧ ¬ p.Homotopic (Path.refl x) :=
  exists_essential_loop_of_small_circles (small_circles_juliaSet hc x) hu

/-- Even after abelianising the ambient fundamental group, a family
of loops contained in the neighbourhood and indexed by all binary
sequences can be distinguished by integer-valued homomorphisms. -/
theorem small_separated_loops_juliaSet (hc : ¬IsPreconnected (interior (filledJuliaSet c)))
    (x : juliaSet c) {U : Set (juliaSet c)} (hu : U ∈ 𝓝 x) :
    ∃ p : (ℕ → Bool) → Path x x, (∀ a t, p a t ∈ U) ∧
      ∀ a b, a ≠ b → ∃ χ : Group.Abelianization (FundamentalGroup (juliaSet c) x) →*
        Multiplicative ℤ, χ (Group.Abelianization.of (loopClass (p a))) ≠
          χ (Group.Abelianization.of (loopClass (p b))) :=
  exists_integer_separated_loops_in_of_small_circles (small_circles_juliaSet hc x) hu

end TopologyByExample
