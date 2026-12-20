/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyBase
import TopologyByExample.Spaces.CWManifoldBase

/-!
# Change of coefficients in degree two

The inclusion of the integers in the rationals induces a natural map on
second homology. Clearing denominators shows that it preserves a nonzero
class whenever the integral group is infinite cyclic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.CWFrame

open CWComplexes

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private def ratCycle (X : Type) [TopologicalSpace X] :
    concreteZSucc ℤ X 1 →ₗ[ℤ] concreteZSucc ℚ X 1 where
  toFun z := ⟨castChainIntToRat 2 z.val, by
    rw [LinearMap.mem_ker, concreteBoundary_castChainIntToRat, LinearMap.mem_ker.mp z.property,
      map_zero]⟩
  map_add' x y := Subtype.ext (map_add _ x.val y.val)
  map_smul' r x := Subtype.ext (map_zsmul _ r x.val)

private def ratHom (X : Type) [TopologicalSpace X] :
    ConcreteHSucc ℤ X 1 →ₗ[ℤ] ConcreteHSucc ℚ X 1 :=
  (concreteBSucc ℤ X 1).liftQ
    (((concreteBSucc ℚ X 1).mkQ.restrictScalars ℤ).comp (ratCycle X)) (by
      rintro _ ⟨c, rfl⟩
      apply LinearMap.mem_ker.mpr
      apply (Submodule.Quotient.mk_eq_zero _).mpr
      refine ⟨castChainIntToRat 3 c, Subtype.ext ?_⟩
      exact concreteBoundary_castChainIntToRat 2 c)

/-- Change the coefficients of a second homology class from integers to rationals. -/
public def toRat (X : Type) [TopologicalSpace X] :
    SingularHomology ℤ X 2 →ₗ[ℤ] SingularHomology ℚ X 2 :=
  ((singularHomologySuccEquivConcrete ℚ X 1).symm.toLinearMap.restrictScalars ℤ).comp
    ((ratHom X).comp (singularHomologySuccEquivConcrete ℤ X 1).toLinearMap)

private theorem cast_map (f : C(X, Y)) (z : ConcreteChain ℤ X 2) :
    castChainIntToRat 2 (concreteMapChain ℤ f 2 z) =
      concreteMapChain ℚ f 2 (castChainIntToRat 2 z) := by
  induction z using Finsupp.induction_linear with
  | zero => simp only [map_zero]
  | add x y hx hy => rw [map_add, map_add, map_add, map_add, hx, hy]
  | single s r =>
    rw [concreteMapChain_single, castChainIntToRat_single, castChainIntToRat_single,
      concreteMapChain_single]

/-- Change of coefficients commutes with the map induced by any continuous map. -/
public theorem toRat_map (f : C(X, Y)) (x : SingularHomology ℤ X 2) :
    toRat Y (singularHomologyMap ℤ f 2 x) = singularHomologyMap ℚ f 2 (toRat X x) := by
  obtain ⟨c, rfl⟩ := (singularHomologySuccEquivConcrete ℤ X 1).symm.surjective x
  obtain ⟨z, rfl⟩ := Submodule.Quotient.mk_surjective _ c
  apply (singularHomologySuccEquivConcrete ℚ Y 1).injective
  simp only [toRat, LinearMap.comp_apply, LinearMap.restrictScalars_apply,
    LinearEquiv.coe_toLinearMap, LinearEquiv.apply_symm_apply,
    CWManifolds.singularHomologySuccEquivConcrete_map, ratHom, Submodule.liftQ_apply,
    Submodule.mkQ_apply]
  exact congrArg Submodule.Quotient.mk (Subtype.ext (cast_map f z.val))

/-- An integral class that becomes zero over the rationals has finite order. -/
public theorem toRat_torsion {x : SingularHomology ℤ X 2} (hx : toRat X x = 0) :
    ∃ k : ℕ, k ≠ 0 ∧ k • x = 0 := by
  let e := singularHomologySuccEquivConcrete ℤ X 1
  obtain ⟨z, hz⟩ := Submodule.Quotient.mk_surjective _ (e x)
  have hb : (Submodule.Quotient.mk (ratCycle X z) : ConcreteHSucc ℚ X 1) =
      Submodule.Quotient.mk 0 := by
    change ratHom X (Submodule.Quotient.mk z) = 0
    rw [hz]
    apply (singularHomologySuccEquivConcrete ℚ X 1).symm.injective
    rw [map_zero]
    exact hx
  rw [concreteHSucc_mk_eq_iff, Submodule.coe_zero, sub_zero] at hb
  obtain ⟨k, hk, h⟩ := exists_pos_nsmul_mem_range_boundary_of_rat 1 z.val hb
  refine ⟨k, hk, e.injective ?_⟩
  rw [map_nsmul, map_zero, ← hz]
  change k • (concreteBSucc ℤ X 1).mkQ z = (concreteBSucc ℤ X 1).mkQ 0
  rw [← map_nsmul, Submodule.mkQ_apply, Submodule.mkQ_apply, concreteHSucc_mk_eq_iff,
    Submodule.coe_zero, sub_zero]
  exact h

/-- A nonzero class in infinite cyclic second homology stays nonzero over the rationals. -/
public theorem toRat_ne_zero (e : SingularHomology ℤ X 2 ≃ₗ[ℤ] ℤ)
    {x : SingularHomology ℤ X 2} (hx : x ≠ 0) : toRat X x ≠ 0 := by
  intro h
  obtain ⟨k, hk, he⟩ := toRat_torsion h
  have h' := congrArg e he
  rw [map_nsmul, map_zero, nsmul_eq_mul] at h'
  exact hx (e.map_eq_zero_iff.mp ((mul_eq_zero.mp h').resolve_left (by exact_mod_cast hk)))

end TopologyByExample.CWFrame
