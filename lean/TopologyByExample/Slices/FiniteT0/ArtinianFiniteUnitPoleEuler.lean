/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitPoleAcyclic
import all TopologyByExample.Operators.TwoPoleTransfers
import all TopologyByExample.Theorems.BinaryHomology

/-!
# Finite equators of specified Euler characteristic

A point and a finite projective plane have Euler characteristic one,
with opposite torsion behaviour. Adjoin isolated points and suspend to
obtain each nonpositive integer. A further suspension, with at most one
extra isolated point, gives every positive integer. The resulting
equators are connected with nonzero reduced rational homology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.FinitePoset.Extended.Poles

open IndependentProjection TwoPoleExtension
open CWComplexes hiding HasEuler

/-- A connected finite T₀ space with nonzero reduced rational homology
and prescribed Euler characteristic and integral torsion. -/
def Equator (z : ℤ) (t : Bool) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (_ : Finite X) (_ : T0Space X)
    (_ : PathConnectedSpace X), HasEuler X z ∧ ¬ RationallyAcyclicSpace X ∧
    (TorsionFreeHomologySpace X ↔ t = true)

variable {X : Type} [TopologicalSpace X] [Finite X] [T0Space X] {z : ℤ} {t : Bool}

/-- A suspension retains integral torsion and nonvanishing reduced rational homology. -/
theorem equatorStep [Nonempty X] (he : HasEuler X z) (hq : ¬ RationallyAcyclicSpace X)
    (ht : TorsionFreeHomologySpace X ↔ t = true) : Equator (2 - z) t :=
  ⟨TwoPoleExtension X, inferInstance, finite_iff.mpr inferInstance, t0Space_iff.mpr inferInstance,
    paths X, hasEuler he, fun h ↦ hq (rationallyAcyclicSpace_iff.mp h),
    torsionFreeHomologySpace_iff.trans ht⟩

omit [Finite X] [T0Space X] in
theorem sumFree (ht : TorsionFreeHomologySpace X ↔ t = true) (n : ℕ) :
    TorsionFreeHomologySpace (X ⊕ Fin n) ↔ t = true := by
  rw [sum_torsionFreeHomology_iff, and_iff_left (finFree n), ht]

/-- Adding isolated points before suspension decreases the resulting Euler number. -/
theorem equatorAdd [Nonempty X] (he : HasEuler X z)
    (ht : TorsionFreeHomologySpace X ↔ t = true) (n : ℕ) :
    Equator (2 - (z + ↑(n + 1 : ℕ))) t :=
  equatorStep (he.sum (finEuler (n + 1)))
    (fun _ ↦ not_preconnectedSpace_sum (rationallyAcyclic_connected (X := X ⊕ Fin (n + 1))))
    (sumFree ht _)

theorem nonpositive (hz : z ≤ 0) (t : Bool) : Equator z t := by
  let n := (-z).toNat
  rw [show z = 2 - (1 + ↑(n + 1 : ℕ)) by omega]
  cases t with
  | true =>
    exact equatorAdd (X := Fin 1) (by simpa using finEuler 1) (iff_of_true (finFree _) rfl) n
  | false =>
    have := plane_rational
    have := plane_rational.pathConnected
    exact equatorAdd (hasEuler_iff_over_rat.mpr HasEulerOver.of_acyclic)
      (iff_of_false plane_torsion Bool.false_ne_true) n

/-- Euler characteristic and integral torsion can be prescribed independently. -/
theorem equator (z : ℤ) (t : Bool) : Equator z t := by
  by_cases h : z ≤ 0
  · exact nonpositive h t
  by_cases h' : z = 1
  · obtain ⟨X, _, _, _, _, he, -, ht⟩ := nonpositive (z := 0) le_rfl t
    rw [show z = 2 - (0 + ↑(0 + 1 : ℕ)) by omega]
    exact equatorAdd he ht 0
  obtain ⟨X, _, _, _, _, he, hq, ht⟩ := nonpositive (z := 2 - z) (by omega) t
  convert equatorStep he hq ht using 1
  omega

end TopologyByExample.FinitePoset.Extended.Poles
