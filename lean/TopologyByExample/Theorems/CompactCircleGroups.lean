/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionCosets
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.BinaryCW
import TopologyByExample.Theorems.BinaryHomology
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Spaces.CWCircleBase

/-!
# Compact groups that are finite sums of circles

The CW structure and vanishing Euler characteristic of the circle pass to every
nonempty finite disjoint sum of circles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.DispersionCosets

private theorem finite_circles (n : ℕ) :
    CWComplexSpace (Circle × Fin (n + 1)) ∧
      EulerCharacteristicZeroSpace (Circle × Fin (n + 1)) := by
  have hc := CWManifolds.circle_cwComplexSpace
  have he := CWManifolds.circle_eulerCharacteristicZero
  let e₁ := Homeomorph.prodUnique Circle (Fin 1)
  induction n with
  | zero =>
    exact ⟨(Homeomorph.cwComplexSpace_iff e₁).mpr hc,
      (Homeomorph.eulerCharacteristicZeroSpace_iff e₁).mpr he⟩
  | succ n ih =>
    let d : Fin (n + 1 + 1) ≃ₜ Fin (n + 1) ⊕ Fin 1 :=
      finSumFinEquiv.symm.toHomeomorphOfDiscrete
    let e := ((Homeomorph.refl Circle).prodCongr d).trans
      (Homeomorph.prodSumDistrib.trans ((Homeomorph.refl _).sumCongr e₁))
    exact ⟨(Homeomorph.cwComplexSpace_iff e).mpr
        (CWComplexes.sum_cwComplexSpace_iff.mpr ⟨ih.1, hc⟩),
      (Homeomorph.eulerCharacteristicZeroSpace_iff e).mpr (CWComplexes.sum_eulerZero ih.2 he)⟩

variable {X : Type*} [TopologicalSpace X] [T2Space X] [AdmitsTopologicalGroupStructure X]
  [HasCountableDispersionSet X] [CompactSpace X]

/-- A compact Hausdorff group with countable dispersion and an infinite fundamental group
is a CW-complex. -/
theorem compact_cw (h : ¬FiniteFundamentalGroupSpace X) : CWComplexSpace X := by
  obtain ⟨n, ⟨e⟩⟩ := compact h
  exact (Homeomorph.cwComplexSpace_iff e).mpr (finite_circles n).1

/-- A compact Hausdorff group with countable dispersion and an infinite fundamental group
has vanishing Euler characteristic. -/
theorem compact_euler (h : ¬FiniteFundamentalGroupSpace X) : EulerCharacteristicZeroSpace X := by
  obtain ⟨n, ⟨e⟩⟩ := compact h
  exact (Homeomorph.eulerCharacteristicZeroSpace_iff e).mpr (finite_circles n).2

/-- Two disjoint circles form a topological group. -/
theorem twoCircles_group : AdmitsTopologicalGroupStructure (Circle ⊕ Circle) := by
  have : AdmitsTopologicalGroupStructure Circle := ⟨inferInstance, inferInstance⟩
  exact PolishSpaces.sum_admitsTopologicalGroupStructure_self

end TopologyByExample.DispersionCosets
