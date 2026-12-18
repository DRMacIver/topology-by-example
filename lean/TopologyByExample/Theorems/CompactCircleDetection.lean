/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteDetection
public import TopologyByExample.Theorems.SingularHomologyBase
public import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.CompactHomologySupport
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Circle detection by compact homology supports

If a class from a circle bounds, its bounding chain and the circle lie
together in a closed compact Hausdorff subspace. In dimension at most one
the circle retracts from that subspace, so the class must already vanish
on the circle. No separation beyond weak Hausdorffness is required of
the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Topology Set CategoryTheory

namespace TopologyByExample.PolishSpaces

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Every copy of the circle induces injections on singular homology with arbitrary
commutative coefficients, in every degree. -/
theorem injective_circle_homology {A : Type u} [TopologicalSpace A] (b : A ≃ₜ Circle)
    (R : Type) [CommRing R] [WeakHausdorffSpace X] [DimAtMostOneSpace X]
    (f : C(A, X)) (hf : Injective f) (n : ℕ) : Injective (singularHomologyMap R f n) := by
  have : CompactSpace A := b.symm.compactSpace
  have : T2Space A := b.isEmbedding.t2Space
  intro v w h
  have hz : singularHomologyMap R f n (v - w) = 0 := by rw [map_sub, h, sub_self]
  obtain ⟨K, hK, hc, hT, g, hg, hzero⟩ := compact_homology_support f n _ hz
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have : DimAtMostOneSpace K := ⟨coveringDimLe_of_isClosedEmbedding
    hc.isClosedEmbedding_subtypeVal DimAtMostOneSpace.out⟩
  have hi : Injective g := fun a a' he ↦
    hf ((hg a).symm.trans ((congrArg Subtype.val he).trans (hg a')))
  obtain ⟨r, hr⟩ := circle_extension (g.continuous.isClosedEmbedding hi) b.toContinuousMap
  let s := b.symm.toContinuousMap.comp r
  have hsg : s.comp g = ContinuousMap.id A := ContinuousMap.ext fun a ↦
    (congrArg b.symm (hr a)).trans (b.symm_apply_apply a)
  apply sub_eq_zero.mp
  calc
    v - w = singularHomologyMap R (s.comp g) n (v - w) := by
      rw [hsg, singularHomologyMap_id, ModuleCat.id_apply]
    _ = 0 := by rw [singularHomologyMap_comp, ConcreteCategory.comp_apply, hzero, map_zero]

/-- Vanishing of first homology with any nontrivial commutative coefficients excludes circles. -/
theorem weak_no_circle_of_vanishing (R : Type) [CommRing R] [Nontrivial R]
    [WeakHausdorffSpace X] [DimAtMostOneSpace X]
    (h : Subsingleton (SingularHomology R X 1)) : NoSimpleClosedCurve X := by
  intro e he
  let b : ULift.{u} Circle ≃ₜ Circle := Homeomorph.ulift
  have := (injective_circle_homology b R (e.comp b.toContinuousMap)
    (he.comp b.injective) 1).subsingleton
  let a := (Homeomorph.singularHomologyEquiv R b 1).trans (singularHomologyCircleEquiv R).2.1
  exact zero_ne_one (a.surjective.subsingleton.elim 0 1)

end TopologyByExample.PolishSpaces
