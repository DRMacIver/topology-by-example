/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSquareTraceProduct
public import TopologyByExample.Spaces.CWSquareMV
import TopologyByExample.Spaces.CWManifoldBase

/-!
# Fixed points for the aspherical square and its products

Both axes induce the same isomorphism in degree two. The square calculation therefore
gives Lefschetz number `1 + d + d²` for every self-map, including after taking a
product with any rationally acyclic compact CW complex. The identity has Lefschetz
number three.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open scoped unitInterval

namespace TopologyByExample.CWSquare

open CWComplexes CWManifolds ComplexPlane SquareTrace FinitePoset.DoubleCylinder

attribute [local instance] cw compact pathConnected CWHigmanDouble.pathConnected
  unitInterval_cwComplexSpace PolishSpaces.unitInterval_contractible

section

variable (A : Type) [TopologicalSpace A] [ha : RationallyAcyclicSpace A]

private theorem second_rank :
    Module.finrank ℚ (SingularHomology ℚ (Space × A) 2) = 1 :=
  ((prodHomology A 2).trans (secondD ℚ)).finrank_eq.trans (Module.finrank_self ℚ)

/-- Each self-map of the product has Lefschetz number determined by its trace in degree two. -/
theorem number_prod (u : C(Space × A, Space × A)) :
    Lefschetz.number u = 1 + tr u 2 + (tr u 2) ^ 2 := by
  have := ha.pathConnected
  have h₁ : Subsingleton (SingularHomology ℚ CWHigmanDouble.Space 1) := by
    have := vanish ℚ 1 le_rfl (by decide)
    exact (toModel_bijective (P := B) 1).1.subsingleton
  have h₄ : Module.finrank ℚ (SingularHomology ℚ (Space × A) 4) = 1 :=
    ((prodHomology A 4).trans (fourthD ℚ)).finrank_eq.trans (Module.finrank_self ℚ)
  have hv (n : ℕ) (h₀ : n ≠ 0) (h₂ : n ≠ 2) (h₄ : n ≠ 4) :
      Subsingleton (SingularHomology ℚ (Space × A) n) := by
    have := vanishD ℚ n (Nat.pos_of_ne_zero h₀) h₂ h₄
    exact (prodHomology A n).toEquiv.subsingleton
  obtain ⟨μ, hi, he⟩ := lift_axes (A := A) (continuousMap incl) b
    (axis_second ℚ).2 (axes_equal ℚ)
  exact number_of_axes h₁ (second_rank A) h₄ hv μ b' hi he u

/-- The Lefschetz number of the identity on this product is three. -/
theorem number_prod_id : Lefschetz.number (ContinuousMap.id (Space × A)) = 3 := by
  have h := second_rank A
  have := Module.finite_of_finrank_pos (show 0 < Module.finrank ℚ
    (SingularHomology ℚ (Space × A) 2) by omega)
  have ht : tr (ContinuousMap.id (Space × A)) 2 =
      (Module.finrank ℚ (SingularHomology ℚ (Space × A) 2) : ℚ) := by
    rw [tr, singularHomologyMap_id]
    exact LinearMap.trace_id _ _
  rw [number_prod, ht, h]
  norm_num

/-- The Euler characteristic stays nonzero under a rationally acyclic factor. -/
theorem nonzero_prod : ¬ EulerCharacteristicZeroSpace (Space × A) := by
  intro h
  have he := number_id_of_euler_zero h
  rw [number_prod_id] at he
  norm_num at he

variable [CWComplexSpace A] [CompactSpace A]

/-- The nonvanishing Lefschetz number forces a fixed point. -/
theorem fixed_prod : FixedPointProperty (Space × A) := by
  have : T2Space Space := cw.t2
  have : CWComplexSpace (Space × A) := prod_cwComplex_of_locallyCompact_left
  refine ⟨fun u hu ↦ Lefschetz.lefschetz ⟨u, hu⟩ ?_⟩
  rw [number_prod]
  exact ne_of_gt (by nlinarith [sq_nonneg (2 * tr (X := Space × A) ⟨u, hu⟩ 2 + 1)])

/-- The fixed-point calculation also applies to the prism over the product. -/
theorem fixed_prod_prism : FixedPointProperty ((Space × A) × I) := by
  have : RationallyAcyclicSpace (A × I) := prod_rationallyAcyclic_iff_of_contractible_right.mpr ha
  have : CWComplexSpace (A × I) := prod_cwComplex_of_locallyCompact_right
  exact (Homeomorph.fixedPointProperty_iff (Homeomorph.prodAssoc Space A I)).mpr
    (fixed_prod (A × I))

end

/-- The prism of the order complex has the fixed-point property. -/
theorem fixed_prism : FixedPointProperty (Space × I) := by
  have : RationallyAcyclicSpace I := contractible_rationallyAcyclic
  exact fixed_prod I

/-- The order complex has nonzero Euler characteristic. -/
theorem nonzero : ¬ EulerCharacteristicZeroSpace Space := by
  have : RationallyAcyclicSpace I := contractible_rationallyAcyclic
  exact fun h ↦ nonzero_prod I (prod_eulerCharacteristicZero_iff_of_contractible_right.mpr h)

end TopologyByExample.CWSquare
