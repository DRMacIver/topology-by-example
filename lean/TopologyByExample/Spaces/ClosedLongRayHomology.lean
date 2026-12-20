/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.ComponentHomology
import TopologyByExample.Theorems.CuratedPruningPass1

/-!
# Homology of the closed long ray

The last point and the ordinary long ray represent all the path components.
Linear orderability kills the higher homotopy groups, including the fundamental
group. Thus only the two generators in degree zero are needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open OnePoint

namespace TopologyByExample.ClosedLongRay

/-- The initial and final points suffice to represent all path components. -/
theorem finite_components : Finite (ZerothHomotopy (OnePoint LongRay)) := by
  let rep : Bool → OnePoint LongRay := fun b ↦ if b then ∞ else ↑(⊥ : LongRay)
  refine Finite.of_surjective (ZerothHomotopy.mk ∘ rep) ?_
  intro c
  obtain ⟨x, rfl⟩ := ZerothHomotopy.mk_surjective c
  induction x using OnePoint.rec with
  | infty => exact ⟨true, rfl⟩
  | coe x =>
    obtain ⟨p⟩ := PathPreconnectedSpace.joined (⊥ : LongRay) x
    exact ⟨false, ZerothHomotopy.sound (p.map OnePoint.continuous_coe)⟩

/-- Each based fundamental group of the closed long ray is finite. -/
theorem finite_fundamental : FiniteFundamentalGroupSpace (OnePoint LongRay) := by
  refine ⟨fun x ↦ ?_⟩
  have := linearlyOrderable_subsingleton_homotopyGroup linearlyOrderable x 1
  exact Finite.of_injective _ (HomotopyGroup.pi1EquivFundamentalGroup
    (X := OnePoint LongRay) (x := x)).symm.injective

/-- The closed long ray is aspherical. -/
theorem aspherical : AsphericalSpace (OnePoint LongRay) :=
  linearlyOrderable_aspherical linearlyOrderable

/-- The closed long ray has finitely generated total integral homology. -/
theorem fg_homology : FinitelyGeneratedHomologySpace (OnePoint LongRay) := by
  have := aspherical
  have := finite_fundamental
  have := linearlyOrderable_torsionFreeFundamentalGroup linearlyOrderable
  exact (ComponentHomology.fg_iff (X := OnePoint LongRay)).mpr finite_components

end TopologyByExample.ClosedLongRay
