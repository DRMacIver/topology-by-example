/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MengerRecognitionProperties
public import TopologyByExample.Theorems.WildPoints
import TopologyByExample.Spaces.PeanoRecognitionPlane

/-!
# Wild points and homotopies of the Menger curve

Every point has circles in all its neighbourhoods. Thus every
homotopy equivalence of the curve with itself is a homeomorphism,
and no map to a planar space has a homotopy left inverse.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology
open scoped ContinuousMap

namespace TopologyByExample.MengerCurve

attribute [local instance] dimension

/-- Every point of the Menger curve has arbitrarily small circles. -/
theorem small_circles (x : MengerCurve) (U : Set MengerCurve) (hu : U ∈ 𝓝 x) :
    ¬NoSimpleClosedCurve U :=
  not_noSimpleClosedCurve_of_circles circles x U hu

/-- A family of based loops indexed by all binary sequences, in any
neighbourhood, detected by integer-valued maps on the ambient
abelianised fundamental group. -/
theorem small_separated_loops (x : MengerCurve) {U : Set MengerCurve} (hu : U ∈ 𝓝 x) :
    ∃ p : (ℕ → Bool) → Path x x, (∀ a t, p a t ∈ U) ∧
      ∀ a b, a ≠ b → ∃ χ : Group.Abelianization (FundamentalGroup MengerCurve x) →*
        Multiplicative ℤ, χ (Group.Abelianization.of (loopClass (p a))) ≠
          χ (Group.Abelianization.of (loopClass (p b))) := by
  have : LocallyPathConnectedSpace MengerCurve :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  exact exists_integer_separated_loops_in_of_small_circles (small_circles x) hu

/-- The compact-open homeomorphism group of the Menger curve is totally separated. -/
theorem totallySeparated_homeomorphs :
    let := compactOpenHomeoTopology MengerCurve
    TotallySeparatedSpace (MengerCurve ≃ₜ MengerCurve) :=
  totallySeparatedSpace_homeomorphs_of_small_circles small_circles

/-- Every homotopy equivalence of the Menger curve with itself is a homeomorphism. -/
def homeomorphOfHomotopyEquiv (e : MengerCurve ≃ₕ MengerCurve) :
    MengerCurve ≃ₜ MengerCurve :=
  homeomorphOfSmallCircles small_circles small_circles e

/-- The Menger curve cannot be homotopy dominated by a planar space. -/
theorem not_homotopic_id_of_planar {Y : Type*} [TopologicalSpace Y]
    (i : Y → ℝ × ℝ) (hi : Continuous i) (hinj : Injective i)
    (f : C(MengerCurve, Y)) (g : C(Y, MengerCurve)) :
    ¬ (g.comp f).Homotopic (ContinuousMap.id MengerCurve) := by
  intro h
  have hf := (leftInverse_of_homotopic_of_small_circles small_circles h).injective
  apply nonplanar isOpen_univ univ_nonempty (i ∘ f ∘ Subtype.val)
    (hi.comp (f.continuous.comp continuous_subtypeVal))
  exact hinj.comp (hf.comp Subtype.val_injective)

end TopologyByExample.MengerCurve
