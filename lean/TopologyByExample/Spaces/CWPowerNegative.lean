/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWPowerTrace
public import TopologyByExample.Spaces.CWPowerShuffle
public import TopologyByExample.Spaces.CWPowerSuspension
public import TopologyByExample.Spaces.CWPowerPlaneBased
public import TopologyByExample.Spaces.CWPowerObstruction
public import TopologyByExample.Spaces.CWSuspendedPlane

/-!
# A simply connected polyhedron with negative Euler characteristic and fixed points

The symmetric product of the projective line detects the square of a
degree-two class on the projective plane. The suspended square identifies
the parities of the two positive-degree multipliers. Thus the Lefschetz
number is odd for every continuous self-map, even though it is negative
for the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWPower

open ComplexPlane

attribute [local instance] plane_t2 plane_compact plane_path plane_homogeneous

/-- Every nonzero class in degree two on the projective plane has nonzero square. -/
theorem plane_square (a : Co Plane 2) (ha : δ a = 0) (hn : ¬Exact a) :
    ¬Exact (square a) := by
  obtain ⟨μ, o, hμ, he⟩ := plane_product
  let i := μ.comp (⟨fun x ↦ (x, o), by fun_prop⟩ : C(Line, Line × Line))
  have hp : δ (pull i a) = 0 := by simp [ha]
  have ne : ¬Exact (pull i a) := by
    rw [← cls_zero_iff _ hp, cls_pull _ _ ha]
    intro hz
    apply hn
    rw [← cls_zero_iff _ ha]
    refine LinearMap.ext fun x ↦ ?_
    obtain ⟨y, rfl⟩ := he x
    exact LinearMap.congr_fun hz y
  obtain ⟨z, hz, hv, hb⟩ := based_cycle (o := o) (pull i a) hp ne
  exact square_nonzero μ hμ o a ha (line_h1 F) z hz hv hb

/-- Suspending the cells gives a CW structure. -/
theorem negative_cw : CWComplexSpace Negative := by
  obtain ⟨c⟩ := plane_cw.cw
  let := c
  exact CWSuspension.cw

/-- The quotient of the compact cylinder is compact. -/
theorem negative_compact : CompactSpace Negative := inferInstance

/-- The intersection of the two contractible charts is path connected. -/
theorem negative_simply : SimplyConnectedSpace Negative := CWSuspension.simplyConnected

/-- There are only finitely many orbits, by homogeneity of the plane. -/
theorem negative_orbits : FinitelyManyOrbitsSpace Negative := CWSuspension.orbits

/-- The identity has Lefschetz number minus one. -/
theorem negative_nonzero : ¬EulerCharacteristicZeroSpace Negative := by
  intro h
  have he := number_id_of_euler_zero h
  rw [negative_id] at he
  norm_num at he

/-- Every self-map has nonzero Lefschetz number. -/
theorem negative_number (f : C(Negative, Negative)) : Lefschetz.number f ≠ 0 := by
  obtain ⟨r, s, hr, hs, he⟩ := negative_trace f
  rw [he]
  exact obstruction (negativeThird F) sq sq_closed (suspension_iff plane_square) f
    (pull_sq f) r s hr hs

/-- The suspension of the complex projective plane has the fixed-point property. -/
theorem negative_fixed : FixedPointProperty Negative := by
  have := negative_cw
  exact ⟨fun f hf ↦ Lefschetz.lefschetz ⟨f, hf⟩ (negative_number _)⟩

/-- The suspension contains a pole. -/
theorem negative_nonempty : Nonempty Negative := inferInstance

/-- Simple connectivity implies connectedness. -/
theorem negative_connected : PreconnectedSpace Negative := by
  have := negative_simply
  infer_instance

/-- Third rational homology is nonzero. -/
theorem negative_not_rational : ¬RationallyAcyclicSpace Negative := by
  intro h
  have := h.vanish 3 (by decide)
  have : Subsingleton ℚ := (negativeThird ℚ).toEquiv.symm.subsingleton
  exact (zero_ne_one : (0 : ℚ) ≠ 1) (Subsingleton.elim _ _)

end TopologyByExample.CWPower
