/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWConnectedSumPositiveHomology
public import TopologyByExample.Spaces.CWConnectedSumHandle

/-!
# Positive homology of a connected sum with a sphere product

The two coordinate projections provide a left inverse on positive
homology for the inclusion of the axes. The direct sum formula for
the connected sum therefore holds even in dimension one less than
the dimension of the product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Function CategoryTheory

namespace TopologyByExample.CWConnectedSum

open CWComplexes CWManifolds

variable (R : Type) [CommRing R]

private theorem const_zero {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (y : Y) (i : ℕ) (x : SingularHomology R X (i + 1)) :
    singularHomologyMap R (ContinuousMap.const X y) (i + 1) x = 0 := by
  let f := ContinuousMap.const X ()
  let g := ContinuousMap.const Unit y
  rw [show ContinuousMap.const X y = g.comp f from rfl, singularHomologyMap_comp,
    ConcreteCategory.comp_apply, (contractible_singularHomology_subsingleton R i.succ_pos).elim
      (singularHomologyMap R f (i + 1) x) 0, map_zero]

variable (m n : ℕ)

/-- The inclusion of the union of the two coordinate spheres has a
left inverse in every positive degree given by the projections. -/
theorem axes_splits : SplitsPositiveHomology R (axes m n) := by
  intro i
  let a := (axesEquiv m n).toContinuousMap
  let j := mvInclUToX (axes m n)
  let f : C(EuclSphere m × EuclSphere n, EuclSphere n) := ContinuousMap.snd
  let g : C(EuclSphere m × EuclSphere n, EuclSphere m) := ContinuousMap.fst
  let e := (axesHomology m n R i).trans
    (homotopyEquivSingularHomologyEquiv R (axesEquiv m n).toHomotopyEquiv (i + 1))
  refine ⟨e.toLinearMap.comp ((singularHomologyMap R f (i + 1)).hom.prod
    (singularHomologyMap R g (i + 1)).hom), fun z ↦ ?_⟩
  obtain ⟨⟨x, y⟩, rfl⟩ := e.surjective z
  have hf : ((f.comp j).comp a).comp (vertical m n) = ContinuousMap.id _ :=
    ContinuousMap.ext fun u ↦ congrArg Prod.snd (intoAxes_inl m n u)
  have hf' : ((f.comp j).comp a).comp (horizontal m n) =
      ContinuousMap.const _ (euclSphereSouthPole n) :=
    ContinuousMap.ext fun u ↦ congrArg Prod.snd (intoAxes_inr m n u)
  have hg : ((g.comp j).comp a).comp (vertical m n) =
      ContinuousMap.const _ (euclSphereSouthPole m) :=
    ContinuousMap.ext fun u ↦ congrArg Prod.fst (intoAxes_inl m n u)
  have hg' : ((g.comp j).comp a).comp (horizontal m n) = ContinuousMap.id _ :=
    ContinuousMap.ext fun u ↦ congrArg Prod.fst (intoAxes_inr m n u)
  apply congrArg e
  refine Prod.ext ?_ ?_
  · change singularHomologyMap R f (i + 1) (singularHomologyMap R j (i + 1)
      (singularHomologyMap R a (i + 1) (axesHomology m n R i (x, y)))) = x
    rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp, ← ConcreteCategory.comp_apply,
      ← singularHomologyMap_comp, axesHomology_apply, map_add, ← ConcreteCategory.comp_apply,
      ← singularHomologyMap_comp, ← ConcreteCategory.comp_apply, ← singularHomologyMap_comp,
      hf, hf', singularHomologyMap_id, const_zero, add_zero]
    rfl
  · change singularHomologyMap R g (i + 1) (singularHomologyMap R j (i + 1)
      (singularHomologyMap R a (i + 1) (axesHomology m n R i (x, y)))) = y
    rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp, ← ConcreteCategory.comp_apply,
      ← singularHomologyMap_comp, axesHomology_apply, map_add, ← ConcreteCategory.comp_apply,
      ← singularHomologyMap_comp, ← ConcreteCategory.comp_apply, ← singularHomologyMap_comp,
      hg, hg', singularHomologyMap_id, const_zero, zero_add]
    rfl

/-- The axes are path connected when both sphere factors are. -/
theorem axes_path : PathConnectedSpace (axes (m + 1) (n + 1)) := by
  have := euclSphere_pathConnected m
  have := euclSphere_pathConnected n
  have : PathConnectedSpace (SphereWedge (m + 1) (n + 1)) := WedgeAt.pathConnectedSpace_of_summands
  exact pathConnectedSpace_of_homotopyEquiv (axesEquiv _ _).symm.toHomotopyEquiv

variable {m n} {X : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X]
  {A : Set X} (a : CellAttach X A (m + (n + 1)))

/-- The sum with a product of two positive-dimensional spheres adds
their positive homology groups, even if their dimensions coincide. -/
theorem sphere_product_homology (hm : 0 < m) (i : ℕ) (hi : 1 ≤ i) :
    Nonempty ((SingularHomology R (axes m (n + 1)) i × SingularHomology R X i) ≃ₗ[R]
      SingularHomology R (Space a (productAttach m (n + 1))) i) := by
  have : PathConnectedSpace (axes m (n + 1)) := by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hm
    exact axes_path k n
  exact positive_homology (d := m + n) a (productAttach m (n + 1)) R (axes_splits R m _) i hi

end TopologyByExample.CWConnectedSum
