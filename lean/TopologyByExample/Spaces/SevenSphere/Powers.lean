/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SevenSphere.Sphere
public import TopologyByExample.Spaces.CWGMVLow
import TopologyByExample.Theorems.SparseTwin033

/-!
# The square and fourth power of the seven-sphere

The integral homology is torsion-free. Neither product changes low-dimensional
homology when adjoined as a factor to a path connected space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SevenSphere

open CWComplexes CWGMV

/-- Two copies of the seven-sphere. -/
abbrev Square := EuclSphere 7 × EuclSphere 7

/-- Four copies of the seven-sphere. -/
abbrev FourthPower := Square × Square

attribute [local instance] simplyConnectedSpace cwComplexSpace torsionFreeHomologySpace

theorem square_simply : SimplyConnectedSpace Square :=
  prod_simplyConnected_iff.mpr ⟨simplyConnectedSpace, simplyConnectedSpace⟩

theorem fourth_simply : SimplyConnectedSpace FourthPower :=
  prod_simplyConnected_iff.mpr ⟨square_simply, square_simply⟩

theorem square_cw : CWComplexSpace Square := prod_cwComplex_of_locallyCompact_left

theorem fourth_cw : CWComplexSpace FourthPower := by
  have := square_cw
  exact prod_cwComplex_of_locallyCompact_left

theorem square_torsion_free : TorsionFreeHomologySpace Square :=
  SphereProd.torsionFree _ 7

theorem fourth_torsion_free : TorsionFreeHomologySpace FourthPower := by
  have := square_torsion_free
  have : TorsionFreeHomologySpace (EuclSphere 7 × Square) := SphereProd.torsionFree _ 7
  exact (Homeomorph.torsionFreeHomologySpace_iff (Homeomorph.prodAssoc _ _ _)).mpr
    (SphereProd.torsionFree _ 7)

variable (X : Type) [TopologicalSpace X] [PathConnectedSpace X] {n : ℕ} (hn : n < 7)

/-- One seven-sphere factor has no effect in degrees below seven. -/
def low : H (EuclSphere 7 × X) n ≃ₗ[ℤ] H X n :=
  LinearEquiv.ofBijective (push ContinuousMap.snd n)
    (snd_bijective_low (Homeomorph.refl _) hn)

/-- The same for a pair of seven-spheres. -/
def squareLow : H (Square × X) n ≃ₗ[ℤ] H X n :=
  (Homeomorph.singularHomologyEquiv ℤ (Homeomorph.prodAssoc _ _ _) n).trans
    ((low _ hn).trans (low X hn))

/-- Removing four seven-sphere factors in low homological degrees. -/
def fourthLow : H (X × FourthPower) n ≃ₗ[ℤ] H X n :=
  (Homeomorph.singularHomologyEquiv ℤ ((Homeomorph.prodComm _ _).trans
    (Homeomorph.prodAssoc _ _ _)) n).trans ((squareLow _ hn).trans (squareLow X hn))

theorem square_third : Subsingleton (H Square 3) := by
  have : Subsingleton (H (EuclSphere 7) 3) :=
    singularHomology_euclSphere_subsingleton ℤ 7 (by decide) 3 (by decide) (by decide)
  exact (low _ (show 3 < 7 by decide)).toEquiv.subsingleton

theorem fourth_third : Subsingleton (H FourthPower 3) := by
  have := square_third
  exact (squareLow _ (show 3 < 7 by decide)).toEquiv.subsingleton

end TopologyByExample.SevenSphere
