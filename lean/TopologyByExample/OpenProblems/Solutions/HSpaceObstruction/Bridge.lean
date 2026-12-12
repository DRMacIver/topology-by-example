/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Algebra.Module.Projective
public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Basic

/-!
# Homology classes and cycle representatives in the total singular chains

Over a field, a linear projection onto cycles extends the canonical homology class map to all
chains of a fixed degree. A section of the quotient map gives a linear choice of representatives.
On cycles, the class map agrees with the usual natural map to singular homology.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open CategoryTheory

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X Y : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]

private abbrev Chain (K X : Type) [Field K] [TopologicalSpace X] :=
  concreteSingularChainComplex K X

private abbrev Cycle (K X : Type) [Field K] [TopologicalSpace X] (n : ℕ) :=
  (Chain K X).cycles n

private def cyclePart (n : ℕ) : ConcreteChain K X n →ₗ[K] Cycle K X n :=
  ((Chain K X).iCycles n).hom.leftInverse

private theorem cyclePart_apply (n : ℕ) (z : Cycle K X n) :
    cyclePart n ((Chain K X).iCycles n z) = z :=
  LinearMap.leftInverse_apply_of_inj
    (LinearMap.ker_eq_bot.mpr ((ModuleCat.mono_iff_injective _).mp inferInstance)) z

private def cycleClass (n : ℕ) : Cycle K X n →ₗ[K] SingularHomology K X n :=
  ((Chain K X).homologyπ n ≫ (singularHomologyIsoConcrete K X n).inv).hom

private theorem cycleClass_surjective (n : ℕ) :
    Function.Surjective (cycleClass (K := K) (X := X) n) :=
  (ModuleCat.epi_iff_surjective (((Chain K X).homologyπ n) ≫
    (singularHomologyIsoConcrete K X n).inv)).mp inferInstance

private def cycleSection (n : ℕ) : SingularHomology K X n →ₗ[K] Cycle K X n :=
  ((cycleClass n).exists_rightInverse_of_surjective
    (LinearMap.range_eq_top.mpr (cycleClass_surjective (K := K) (X := X) n))).choose

private theorem cycleClass_cycleSection (n : ℕ) (x : SingularHomology K X n) :
    cycleClass n (cycleSection n x) = x :=
  LinearMap.congr_fun ((cycleClass n).exists_rightInverse_of_surjective
    (LinearMap.range_eq_top.mpr (cycleClass_surjective (K := K) (X := X) n))).choose_spec x

private theorem cycleClass_eq_zero_iff (n : ℕ) (z : Cycle K X n) :
    cycleClass n z = 0 ↔
      ∃ w : ConcreteChain K X (n + 1), (Chain K X).toCycles (n + 1) n w = z := by
  let S := ShortComplex.mk ((Chain K X).toCycles (n + 1) n) ((Chain K X).homologyπ n)
    ((Chain K X).toCycles_comp_homologyπ (n + 1) n)
  have hS : S.Exact := S.exact_of_g_is_cokernel
    ((Chain K X).homologyIsCokernel (n + 1) n (ChainComplex.prev ℕ n))
  have hexact := (ShortComplex.moduleCat_exact_iff_range_eq_ker S).mp hS
  have hπ : (Chain K X).homologyπ n z = 0 ↔
      z ∈ LinearMap.range ((Chain K X).toCycles (n + 1) n).hom := by
    change z ∈ LinearMap.ker S.g.hom ↔ z ∈ LinearMap.range S.f.hom
    rw [hexact]
  change (singularHomologyIsoConcrete K X n).symm.toLinearEquiv
      ((Chain K X).homologyπ n z) = 0 ↔ _
  rw [LinearEquiv.map_eq_zero_iff, hπ]
  rfl

private theorem d_succ_apply (n : ℕ) (x : ConcreteChain K X (n + 1)) :
    (Chain K X).d (n + 1) n x = concreteBoundary K X n x :=
  congrArg (fun f : (Chain K X).X (n + 1) ⟶ (Chain K X).X n ↦ f x)
    (concreteSingularChainComplex_d_succ K X n)

private theorem proj_lift_of_d (n j : ℕ) (hj : (ComplexShape.down ℕ).next n = j)
    (x : Total K X) (h : (Chain K X).d n j (proj n x) = 0) :
    ∃ z : Cycle K X n, (Chain K X).iCycles n z = proj n x := by
  let S := ShortComplex.mk ((Chain K X).iCycles n)
    ((Chain K X).d n j) ((Chain K X).iCycles_d n j)
  have hS : S.Exact := S.exact_of_f_is_kernel ((Chain K X).cyclesIsKernel n j hj)
  have hexact := (ShortComplex.moduleCat_exact_iff_range_eq_ker S).mp hS
  change proj n x ∈ LinearMap.range S.f.hom
  rw [hexact]
  exact h

private theorem proj_lift (n : ℕ) (x : Total K X) (h : bd x = 0) :
    ∃ z : Cycle K X n, (Chain K X).iCycles n z = proj n x := by
  cases n with
  | zero =>
    apply proj_lift_of_d 0 0 ChainComplex.next_nat_zero
    simp
  | succ n =>
    apply proj_lift_of_d (n + 1) n (ChainComplex.next_nat_succ n)
    rw [d_succ_apply, ← proj_bd, h, map_zero]

/-- Extend the homology class map in degree n from total cycles to all total chains. -/
def hc (n : ℕ) : Total K X →ₗ[K] SingularHomology K X n :=
  (cycleClass n).comp ((cyclePart n).comp (proj n))

/-- Choose a total cycle of degree n representing each homology class. -/
def rep (n : ℕ) : SingularHomology K X n →ₗ[K] Total K X :=
  (inc n).comp (((Chain K X).iCycles n).hom.comp (cycleSection n))

private theorem hc_lift (n : ℕ) (x : Total K X) (z : Cycle K X n)
    (hz : (Chain K X).iCycles n z = proj n x) : hc n x = cycleClass n z := by
  change cycleClass n (cyclePart n (proj n x)) = _
  rw [← hz, cyclePart_apply]

/-- Each chosen representative is a cycle. -/
@[simp] theorem bd_rep (n : ℕ) (x : SingularHomology K X n) : bd (rep n x) = 0 := by
  change bd (inc n ((Chain K X).iCycles n (cycleSection n x))) = 0
  cases n with
  | zero => exact bd_inc_zero _
  | succ n =>
    have hz := congrArg (fun f : Cycle K X (n + 1) ⟶ (Chain K X).X n ↦
      f (cycleSection (n + 1) x)) ((Chain K X).iCycles_d (n + 1) n)
    rw [bd_inc]
    change (Chain K X).d (n + 1) n ((Chain K X).iCycles (n + 1) (cycleSection (n + 1) x)) =
      (0 : (Chain K X).X n) at hz
    rw [d_succ_apply] at hz
    rw [hz, map_zero]

/-- Boundaries have zero class in all degrees. -/
@[simp] theorem hc_bd (n : ℕ) (x : Total K X) : hc n (bd x) = 0 := by
  let z := (Chain K X).toCycles (n + 1) n (proj (n + 1) x)
  have hz := congrArg (fun f : (Chain K X).X (n + 1) ⟶ (Chain K X).X n ↦ f (proj (n + 1) x))
    ((Chain K X).toCycles_i (n + 1) n)
  rw [hc_lift n (bd x) z, cycleClass_eq_zero_iff]
  · exact ⟨proj (n + 1) x, rfl⟩
  · change (Chain K X).iCycles n z = (Chain K X).d (n + 1) n (proj (n + 1) x) at hz
    rwa [d_succ_apply, ← proj_bd] at hz

/-- The chosen representative has the specified homology class. -/
@[simp] theorem hc_rep (n : ℕ) (x : SingularHomology K X n) : hc n (rep n x) = x := by
  rw [hc_lift n (rep n x) (cycleSection n x), cycleClass_cycleSection]
  change (Chain K X).iCycles n (cycleSection n x) =
    proj n (inc n ((Chain K X).iCycles n (cycleSection n x)))
  rw [proj_inc]

/-- A homogeneous cycle differs from its chosen representative by a boundary. -/
theorem rep_hc (n : ℕ) (x : Total K X) (h : bd x = 0) (hx : inc n (proj n x) = x) :
    ∃ y, x - rep n (hc n x) = bd y := by
  obtain ⟨z, hz⟩ := proj_lift n x h
  obtain ⟨w, hw⟩ := (cycleClass_eq_zero_iff n (z - cycleSection n (hc n x))).mp (by
    rw [map_sub, ← hc_lift n x z hz, cycleClass_cycleSection, sub_self])
  have hval := congrArg ((Chain K X).iCycles n) hw
  have hd := congrArg (fun f : (Chain K X).X (n + 1) ⟶ (Chain K X).X n ↦ f w)
    ((Chain K X).toCycles_i (n + 1) n)
  have he := hd.symm.trans hval
  change (Chain K X).d (n + 1) n w =
    (Chain K X).iCycles n (z - cycleSection n (hc n x)) at he
  rw [d_succ_apply, map_sub, hz] at he
  refine ⟨inc (n + 1) w, ?_⟩
  change x - inc n ((Chain K X).iCycles n (cycleSection n (hc n x))) = bd (inc (n + 1) w)
  rw [bd_inc, he, map_sub, hx]

/-- Taking degree n before computing the class has no effect. -/
theorem hc_inc_proj (n : ℕ) (x : Total K X) : hc n (inc n (proj n x)) = hc n x := by
  change cycleClass n (cyclePart n (proj n (inc n (proj n x)))) =
    cycleClass n (cyclePart n (proj n x))
  rw [proj_inc]

/-- Chosen representatives are supported in their own degree. -/
theorem inc_proj_rep (n : ℕ) (x : SingularHomology K X n) :
    inc n (proj n (rep n x)) = rep n x := by
  change inc n (proj n (inc n ((Chain K X).iCycles n (cycleSection n x)))) =
    inc n ((Chain K X).iCycles n (cycleSection n x))
  rw [proj_inc]

private theorem homologyIso_naturality (n : ℕ) (f : C(X, Y)) :
    (singularHomologyIsoConcrete K X n).inv ≫ singularHomologyMap K f n =
      HomologicalComplex.homologyMap (concreteSingularChainMap K f) n ≫
        (singularHomologyIsoConcrete K Y n).inv := by
  have he := congrArg (fun φ ↦ HomologicalComplex.homologyMap φ n)
    (singularChainComplexIsoConcrete_naturality K f)
  rw [HomologicalComplex.homologyMap_comp, HomologicalComplex.homologyMap_comp] at he
  have hh : singularHomologyMap K f n ≫ (singularHomologyIsoConcrete K Y n).hom =
      (singularHomologyIsoConcrete K X n).hom ≫
        HomologicalComplex.homologyMap (concreteSingularChainMap K f) n := he
  apply (cancel_epi (singularHomologyIsoConcrete K X n).hom).mp
  simp only [Iso.hom_inv_id_assoc]
  rw [← Category.assoc, ← hh, Category.assoc, Iso.hom_inv_id, Category.comp_id]

/-- The homology class of a total cycle is natural under continuous maps. -/
theorem hc_push (n : ℕ) (f : C(X, Y)) (x : Total K X) (h : bd x = 0) :
    hc n (push f x) = singularHomologyMap K f n (hc n x) := by
  obtain ⟨z, hz⟩ := proj_lift n x h
  let z' := HomologicalComplex.cyclesMap (concreteSingularChainMap K f) n z
  have hz' : (Chain K Y).iCycles n z' = proj n (push f x) := by
    have he := congrArg (fun m : Cycle K X n ⟶ (Chain K Y).X n ↦ m z)
      (HomologicalComplex.cyclesMap_i (concreteSingularChainMap K f) n)
    change (Chain K Y).iCycles n z' = concreteMapChain K f n ((Chain K X).iCycles n z) at he
    rw [he, hz, proj_push]
  rw [hc_lift n x z hz, hc_lift n (push f x) z' hz']
  have he :
      (Chain K X).homologyπ n ≫ (singularHomologyIsoConcrete K X n).inv ≫
        singularHomologyMap K f n =
      HomologicalComplex.cyclesMap (concreteSingularChainMap K f) n ≫
        (Chain K Y).homologyπ n ≫ (singularHomologyIsoConcrete K Y n).inv := by
    rw [homologyIso_naturality, HomologicalComplex.homologyπ_naturality_assoc]
  exact congrArg (fun m : Cycle K X n ⟶ SingularHomology K Y n ↦ m z) he.symm

private theorem aug_rep_hc_zero (x : Total K X) : aug (rep 0 (hc 0 x)) = aug x := by
  have hclass : hc 0 (part 0 x) = hc 0 x := hc_inc_proj 0 x
  have hcycle : bd (part 0 x) = 0 := bd_inc_zero _
  have hdegree : inc 0 (proj 0 (part 0 x)) = part 0 x := by simp [part]
  obtain ⟨y, hy⟩ := rep_hc 0 (part 0 x) hcycle hdegree
  have he := congrArg (aug : Total K X →ₗ[K] K) hy
  rw [map_sub, aug_bd, sub_eq_zero, aug_part_zero, hclass] at he
  exact he.symm

/-- In a path-connected space, the degree zero class vanishes exactly when augmentation does. -/
theorem aug_hc_zero [PathConnectedSpace X] (x : Total K X) : aug x = 0 ↔ hc 0 x = 0 := by
  let φ := (aug : Total K X →ₗ[K] K).comp (rep 0)
  let e := pathConnectedSingularHomologyZeroEquiv K (X := X)
  have hφ (z : SingularHomology K X 0) : φ z = e z • φ (e.symm 1) := by
    rw [← map_smul]
    congr 1
    apply e.injective
    rw [map_smul, e.apply_symm_apply, smul_eq_mul, mul_one]
  have hne : φ (e.symm 1) ≠ 0 := by
    intro h0
    obtain ⟨p⟩ := (inferInstance : PathConnectedSpace X).nonempty
    let v : Total K X := gen (ContinuousMap.const (Delta 0) p)
    have hv : φ (hc 0 v) = aug v := aug_rep_hc_zero v
    rw [hφ, h0, smul_zero] at hv
    simp [v] at hv
  have he : aug x = φ (hc 0 x) := (aug_rep_hc_zero x).symm
  rw [he, hφ, smul_eq_mul, mul_eq_zero, or_iff_left hne, LinearEquiv.map_eq_zero_iff]

/-- A cycle of augmentation zero in a contractible space bounds a chain of augmentation zero. -/
theorem fill [ContractibleSpace X] (x : Total K X) (h : bd x = 0) (ha : aug x = 0) :
    ∃ y : Total K X, bd y = x ∧ aug y = 0 := by
  classical
  have hclass (n : ℕ) : hc n (part n x) = 0 := by
    change hc n (inc n (proj n x)) = 0
    rw [hc_inc_proj]
    cases n with
    | zero => exact (aug_hc_zero x).mp ha
    | succ n =>
      have : Subsingleton (SingularHomology K X (n + 1)) :=
        contractible_singularHomology_subsingleton K (Nat.succ_pos n)
      exact Subsingleton.elim _ _
  have hpart (n : ℕ) : ∃ y : Total K X, bd y = part n x ∧ aug y = 0 := by
    have hdegree : inc n (proj n (part n x)) = part n x := by simp [part]
    have hcycle : bd (part n x) = 0 := by
      cases n with
      | zero => exact bd_inc_zero _
      | succ n => rw [← part_bd, h, map_zero]
    obtain ⟨y, hy⟩ := rep_hc n (part n x) hcycle hdegree
    rw [hclass, map_zero, sub_zero] at hy
    refine ⟨part (n + 1) y, ?_, aug_part_succ n y⟩
    rw [← part_bd, ← hy]
    exact hdegree
  choose y hy using hpart
  obtain ⟨S, hS⟩ := sum_parts x
  refine ⟨∑ n ∈ S, y n, ?_, ?_⟩
  · simp only [map_sum, fun n ↦ (hy n).1]
    exact hS S (Finset.Subset.refl S)
  · simp [fun n ↦ (hy n).2]

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction
