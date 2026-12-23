/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.PolishSpacesKeller
import TopologyByExample.Theorems.Consolidated.GeneralLayer025

/-!
# Symmetries and fixed points of large Tychonoff cubes

A cube with infinitely many coordinates is a power of the Hilbert cube, so any two of its points
are interchanged by a homeomorphism.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample

/-- Every cube with infinitely many coordinates is bihomogeneous. -/
theorem bihomogeneousSpace_pi_unitInterval (J : Type*) [Infinite J] :
    BihomogeneousSpace (J → unitInterval) := by
  have he : #(J × ℕ) = #J := by
    rw [mk_prod, mk_nat, lift_aleph0, lift_uzero, mul_aleph0_eq (aleph0_le_mk J)]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  let d : (J → ℕ → unitInterval) ≃ₜ (J → unitInterval) :=
    Homeomorph.piCurry.symm.trans
      (Homeomorph.piCongrLeft (Y := fun _ : J ↦ unitInterval) e)
  refine ⟨fun x y ↦ ?_⟩
  choose g hg hg' using fun i ↦
    PolishSpaces.hilbertCube_bihomogeneous.out (d.symm x i) (d.symm y i)
  refine ⟨(d.symm.trans (Homeomorph.piCongrRight g)).trans d, ?_, ?_⟩
  · exact (congrArg d (funext hg)).trans (d.apply_symm_apply y)
  · exact (congrArg d (funext hg')).trans (d.apply_symm_apply x)

/-- A cube with infinitely many coordinates has a homeomorphism of infinite order. -/
theorem not_torsionHomeomorphismGroup_pi_unitInterval (J : Type*) [Infinite J] :
    ¬ TorsionHomeomorphismGroup (J → unitInterval) := by
  have he : #(ℕ × J) = #J := by
    rw [mk_prod, mk_nat, lift_aleph0, lift_uzero, aleph0_mul_eq (aleph0_le_mk J)]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  obtain ⟨j⟩ := (inferInstance : Nonempty J)
  have : Nontrivial (J → unitInterval) := ⟨fun _ ↦ 0, fun _ ↦ 1, fun h ↦ zero_ne_one (congrFun h j)⟩
  let d : (ℕ → J → unitInterval) ≃ₜ (J → unitInterval) :=
    Homeomorph.piCurry.symm.trans
      (Homeomorph.piCongrLeft (Y := fun _ : J ↦ unitInterval) e)
  exact fun h ↦ HomeoGroups.countablePower_not_torsion
    ((Homeomorph.torsionHomeomorphismGroup_iff d).mpr h)

namespace TychonoffCubeTwoToC

/-- Any two points of `[0, 1]^{2^𝔠}` are interchanged by a homeomorphism. -/
theorem bihomogeneousSpace : BihomogeneousSpace Space :=
  bihomogeneousSpace_pi_unitInterval (Set ℝ)

/-- Permuting coordinates gives a homeomorphism of `[0, 1]^{2^𝔠}` of infinite order. -/
theorem not_torsionHomeomorphismGroup : ¬ TorsionHomeomorphismGroup Space :=
  not_torsionHomeomorphismGroup_pi_unitInterval (Set ℝ)

/-- Every continuous self-map of `[0, 1]^{2^𝔠}` has a fixed point. -/
theorem fixedPointProperty : FixedPointProperty Space :=
  CompleteInvariance.fixedPointProperty_pi_unitInterval (Set ℝ)

end TychonoffCubeTwoToC

end TopologyByExample
