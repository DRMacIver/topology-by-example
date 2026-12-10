/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Homology
public import TopologyByExample.Slices.FiniteT0.VanKampenGraph

/-!
# Free fundamental groups for a double-overlap cover

The graph of overlaps computes the freeness of each vertex group, after restricting
to the path component of the basepoint if necessary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.FinitePoset

universe u

namespace DoubleOverlapCover

variable {X ι : Type u} [TopologicalSpace X] (C : DoubleOverlapCover X ι)

/-- The index set of charts contained in a given path component. -/
abbrev ComponentIndices (x : X) := {i : ι // C.chart i ⊆ pathComponent x}

theorem chart_subset_pathComponent_of_mem {x y : X} {i : ι} (hi : y ∈ C.chart i)
    (hy : y ∈ pathComponent x) : C.chart i ⊆ pathComponent x := by
  let _ := C.simplyConnected_chart i
  intro z hz
  exact hy.trans ((PathConnectedSpace.joined (⟨y, hi⟩ : C.chart i) ⟨z, hz⟩).map
    continuous_subtypeVal)

/-- Restrict the cover to the charts lying inside the path component of the basepoint. -/
def restrictPathComponent (x : X) :
    DoubleOverlapCover (pathComponent x) (C.ComponentIndices x) where
  chart i := Subtype.val ⁻¹' C.chart i.val
  open_chart i := (C.open_chart i.val).preimage continuous_subtypeVal
  simplyConnected_chart i := by
    let _ := C.simplyConnected_chart i.val
    let e : (Subtype.val ⁻¹' C.chart i.val : Set (pathComponent x)) ≃ₜ C.chart i.val :=
      { toFun := fun z ↦ ⟨z.val.val, z.property⟩
        invFun := fun z ↦ ⟨⟨z.val, i.property z.property⟩, z.property⟩
        left_inv := fun _ ↦ rfl
        right_inv := fun _ ↦ rfl
        continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
        continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _ }
    exact e.toHomotopyEquiv.simplyConnectedSpace
  index y :=
    ⟨C.index y.val, C.chart_subset_pathComponent_of_mem (C.mem_chart_index y.val) y.property⟩
  mem_chart_index y := C.mem_chart_index y.val
  not_mem_three {i j k y} hij hik hjk hi hj :=
    C.not_mem_three (fun h ↦ hij (Subtype.ext h)) (fun h ↦ hik (Subtype.ext h))
      (fun h ↦ hjk (Subtype.ext h)) hi hj

include C in
/-- Each vertex group of a locally path-connected space with this cover is free. -/
theorem isFreeGroup_fundamentalGroup_at [LocallyPathConnectedSpace X] [LinearOrder ι] (x : X) :
    IsFreeGroup (FundamentalGroup X x) := by
  let _ : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent
  let _ : LocallyPathConnectedSpace (pathComponent x) :=
    (IsClopen.pathComponent x).isOpen.locallyPathConnectedSpace
  let _ : IsFreeGroup (FundamentalGroup (pathComponent x) ⟨x, mem_pathComponent_self x⟩) :=
    (C.restrictPathComponent x).isFreeGroup_fundamentalGroup ⟨x, mem_pathComponent_self x⟩
  exact IsFreeGroup.ofMulEquiv (FiniteT0.pathComponentFundamentalGroupEquiv x)

/-- A finite open cover of multiplicity at most two by contractible sets gives a free
fundamental group at every point of a locally path-connected space. -/
theorem of_finite_contractible_cover {X ι : Type u} [TopologicalSpace X]
    [LocallyPathConnectedSpace X] [Finite ι] (U : ι → Set X)
    (ho : ∀ i, IsOpen (U i)) (hU : (⋃ i, U i) = univ) (hc : ∀ i, ContractibleSpace (U i))
    (hm : ∀ x : X, {i | x ∈ U i}.ncard ≤ 2) (x : X) :
    IsFreeGroup (FundamentalGroup X x) := by
  classical
  let _ := Fintype.ofFinite ι
  let e := Fintype.equivFin ι
  let _ : LinearOrder ι := LinearOrder.lift' e e.injective
  have existsIndex (y : X) : ∃ i, y ∈ U i :=
    mem_iUnion.mp (hU ▸ mem_univ y)
  let D : DoubleOverlapCover X ι :=
    { chart := U
      open_chart := ho
      simplyConnected_chart := fun i ↦ by
        let _ := hc i
        infer_instance
      index := fun y ↦ (existsIndex y).choose
      mem_chart_index := fun y ↦ (existsIndex y).choose_spec
      not_mem_three := fun {i j k y} hij hik hjk hi hj hk ↦ by
        have hs : ({i, j, k} : Set ι) ⊆ {l | y ∈ U l} := by
          intro l hl
          simp only [mem_insert_iff, mem_singleton_iff] at hl
          rcases hl with rfl | rfl | rfl
          exacts [hi, hj, hk]
        have hcard := (ncard_le_ncard hs).trans (hm y)
        rw [ncard_insert_of_notMem (by simp [hij, hik]), ncard_pair hjk] at hcard
        omega }
  exact D.isFreeGroup_fundamentalGroup_at x

end DoubleOverlapCover

/-- The double-overlap cover theorem for locally path-connected spaces. -/
theorem doubleOverlapCoverFreeFundamentalGroup : DoubleOverlapCoverFreeFundamentalGroup.{u} := by
  intro X _ _ ι _ U ho hU hc hm x
  exact DoubleOverlapCover.of_finite_contractible_cover U ho hU hc hm x

end TopologyByExample.FinitePoset
