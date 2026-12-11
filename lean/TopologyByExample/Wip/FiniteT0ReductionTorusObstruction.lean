/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Aspherical.TorusCover
public import TopologyByExample.Wip.FiniteT0FullAsphericalTorsionCover
public import TopologyByExample.Wip.FiniteT0FullAsphericalTorsionVanishing

/-!
# The free abelian subgroup obstruction to asphericity

A finite aspherical space of specialization dimension less than `r` cannot have a
fundamental group containing a free abelian subgroup of rank `r`. The corresponding
intermediate cover has the rational homology of an `r`-torus, while local injectivity
bounds its specialization dimension by that of the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.Limits Topology

namespace TopologyByExample.FinitePoset

/-- A free abelian subgroup of rank `r` obstructs asphericity in specialization dimension
strictly less than `r`. -/
theorem not_asphericalSpace_of_freeAbelianSubgroup
    {X : Type} [TopologicalSpace X] [Finite X] [T0Space X] [PathConnectedSpace X]
    {r : ℕ} (hsmall : FiniteT0.NoSpecializationChain X r) (x : X)
    {H : Subgroup (FundamentalGroup X x)} (e : H ≃* Multiplicative (Fin r → ℤ)) :
    ¬ AsphericalSpace X := by
  intro hA
  let _ := hA
  let D := regularUniversalCoverOfFiniteT0 x
  let _ := D.simplyConnectedSpace
  let Y := Quotient (MulAction.orbitRel H D.TotalSpace)
  have hc := continuous_subgroupQuotientProj D.isQuotientCoveringMap H
  have hl := subgroupQuotientProj_locallyInjective D.isQuotientCoveringMap H
  let _ : T0Space Y := t0Space_of_locallyInjective hc hl
  have hzero : Subsingleton (SingularHomology ℚ Y r) :=
    FiniteT0.singularHomology_subsingleton_of_finite_nhds
      (exists_finite_open_of_locallyInjective hl) ℚ (hsmall.of_locallyInjective hc hl) le_rfl
  let et : H ≃* ULift.{0} (Multiplicative (Fin r → ℤ)) × Unit :=
    { toFun := fun h ↦ (ULift.up (e h), ())
      invFun := fun p ↦ e.symm p.1.down
      left_inv := fun h ↦ e.symm_apply_apply h
      right_inv := fun ⟨p, _⟩ ↦
        Prod.ext (ULift.ext (e.apply_symm_apply p.down)) (Subsingleton.elim _ _)
      map_mul' := fun a b ↦ Prod.ext (ULift.ext (map_mul e a b)) (Subsingleton.elim _ _) }
  let eH := FiniteT0.singularHomologyIsoProductOfCirclesOfFiniteDeckFactor
    (isQuotientCoveringMap_subgroup D.isQuotientCoveringMap H)
    (singularHomology_isZero_succ_of_simplyConnected_aspherical D.asphericalSpace ℚ) r et r
  let eT := eH.toLinearEquiv.trans
    (singularHomologyULiftEquiv ℚ (FiniteT0.ProductOfCircles r) r).symm
  have hrank := eT.finrank_eq
  rw [Module.finrank_zero_of_subsingleton] at hrank
  change 0 = FiniteT0.rationalBetti (FiniteT0.ProductOfCircles r) r at hrank
  simp [FiniteT0.rationalBetti_productOfCircles] at hrank

assert_standard_axioms not_asphericalSpace_of_freeAbelianSubgroup

end TopologyByExample.FinitePoset
