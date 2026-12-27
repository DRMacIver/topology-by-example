/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.EntireUnicritical
public import TopologyByExample.Theorems.PlaneTopology.JordanFilling

/-!
# Filling Jordan curves on analytic parameter sections

An arbitrary collection of bounded orbit conditions on the plane,
possibly for different degrees and for different entire starting points
and parameter maps, fills every Jordan curve.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TauCeti

namespace TopologyByExample.Unicritical

variable {d : ℕ} {P A : ℂ → ℂ}

/-- A bounded-orbit locus on an entire section fills every Jordan curve. -/
theorem fillsJordanCurves_sectionLocus (hd : 1 < d) (hp : Differentiable ℂ P)
    (ha : Differentiable ℂ A) : FillsJordanCurves (sectionLocus d P A) :=
  fillsJordanCurves_of_filledHull_subset (filledHull_sectionLocus hd hp ha).le

/-- The same holds for arbitrary simultaneous boundedness conditions. -/
theorem fillsJordanCurves_iInter_sectionLocus {ι : Type*} {d : ι → ℕ} {P A : ι → ℂ → ℂ}
    (hd : ∀ i, 1 < d i) (hp : ∀ i, Differentiable ℂ (P i))
    (ha : ∀ i, Differentiable ℂ (A i)) :
    FillsJordanCurves (⋂ i, sectionLocus (d i) (P i) (A i)) :=
  fillsJordanCurves_of_filledHull_subset
    (filledHull_iInter_eq (fun i ↦ filledHull_sectionLocus (hd i) (hp i) (ha i))).le

/-- Every polynomial boundedness locus fills its Jordan curves. -/
theorem fillsJordanCurves_polynomialLocus (hd : 1 < d) (P A : Polynomial ℂ) :
    FillsJordanCurves (polynomialLocus d P A) :=
  fillsJordanCurves_of_filledHull_subset (filledHull_polynomialLocus hd P A).le

/-- In particular, every filled Julia set does so. -/
theorem fillsJordanCurves_filledSet (hd : 1 < d) (c : ℂ) : FillsJordanCurves (filledSet d c) :=
  fillsJordanCurves_of_filledHull_subset (filledHull_filledSet hd c).le

/-- Every marked parameter set does so as well. -/
theorem fillsJordanCurves_markedLocus (hd : 1 < d) (z : ℂ) :
    FillsJordanCurves (markedLocus d z) :=
  fillsJordanCurves_of_filledHull_subset (filledHull_markedLocus hd z).le

end TopologyByExample.Unicritical
