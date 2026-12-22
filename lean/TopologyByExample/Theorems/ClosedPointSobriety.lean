/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AbelianExceptionalPoints
public import TopologyByExample.Theorems.CollectionwisePairs
import all TopologyByExample.Theorems.CollectionwisePairs
import Mathlib.Tactic.TypeStar

/-!
# Quasi-sobriety from finitely many nonclosed points

A collectionwise Hausdorff space has at most one closed point in each irreducible
set. In an R₀ space a point is nonclosed exactly when it has an indistinguishable
partner. Finiteness of the set of such points thus forces every irreducible closed
set to be finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CollectionwiseHausdorffSpace

variable {X : Type*} [TopologicalSpace X] [CollectionwiseHausdorffSpace X]

/-- With only finitely many nonclosed points, every irreducible closed set is finite
and therefore has a generic point. -/
theorem quasiSober_of_finite_nonclosed (he : {x : X | ¬ IsClosed ({x} : Set X)}.Finite) :
    QuasiSober X := by
  classical
  constructor
  intro F hi hc
  have hs : {x ∈ F | IsClosed ({x} : Set X)}.Subsingleton := by
    rintro x ⟨hx, hx'⟩ y ⟨hy, hy'⟩
    by_contra hne
    obtain ⟨U, V, hu, hv, hxu, hyv, hd⟩ := separate hx' hy' hne
    obtain ⟨z, _, hzu, hzv⟩ := hi.2 U V hu hv ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
    exact disjoint_left.mp hd hzu hzv
  have hf : F.Finite := (he.union hs.finite).subset fun x hx ↦
    or_iff_not_imp_left.mpr fun h ↦ ⟨hx, not_not.mp h⟩
  let C := (fun x : X ↦ closure ({x} : Set X)) '' F
  have hC : C.Finite := hf.image _
  have closed : ∀ Z ∈ C, IsClosed Z := by
    rintro _ ⟨x, _, rfl⟩
    exact isClosed_closure
  have cover : F ⊆ ⋃₀ C := fun x hx ↦
    mem_sUnion.mpr ⟨_, mem_image_of_mem _ hx, subset_closure (mem_singleton x)⟩
  obtain ⟨Z, hZ, hFZ⟩ := isIrreducible_iff_sUnion_isClosed.mp hi hC.toFinset
    (by simpa only [Finite.mem_toFinset] using closed)
    (by simpa only [Finite.coe_toFinset] using cover)
  obtain ⟨x, hx, rfl⟩ := hC.mem_toFinset.mp hZ
  exact ⟨x, isGenericPoint_def.mpr
    (Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hx) hc) hFZ)⟩

variable [R0Space X]

private theorem quasiSober_of_finite_partners
    (h : {x : X | ∃ y ≠ x, Inseparable x y}.Finite) : QuasiSober X := by
  refine quasiSober_of_finite_nonclosed (h.subset fun x hx ↦ ?_)
  by_contra hn
  apply hx
  refine closure_eq_iff_isClosed.mp (Subset.antisymm (fun y hy ↦ ?_) subset_closure)
  exact Classical.byContradiction fun hne ↦
    hn ⟨y, hne, (specializes_iff_mem_closure.mpr hy).inseparable⟩

/-- Countably many homeomorphisms allow only finitely many nonclosed points. -/
theorem quasiSober_of_r0_countableHomeo [CountableHomeomorphismGroup X] : QuasiSober X :=
  quasiSober_of_finite_partners HomeoGroups.finite_inseparable_points

/-- In the abelian case every pair of distinct indistinguishable points forms an orbit. -/
theorem quasiSober_of_r0_abelian_finiteOrbits [AbelianHomeomorphismGroup X]
    [FinitelyManyOrbitsSpace X] : QuasiSober X :=
  quasiSober_of_finite_partners AbelianExceptionalPoints.finite_inseparable_points

end TopologyByExample.CollectionwiseHausdorffSpace
