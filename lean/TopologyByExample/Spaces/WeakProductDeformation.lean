/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductComponents
public import TopologyByExample.Spaces.WeakProductContraction

/-!
# The homotopy type of a mixed weak power

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

open ContinuousMap

variable {I G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] {L : Set I}

omit [IsTopologicalGroup G] in
theorem member_iff [PreconnectedSpace G] (x y : Mixed G L) :
    y ∈ connectedComponent x ↔ status y = status x := by
  rw [component_iff]
  exact ⟨fun h ↦ Subtype.ext (funext h), fun h i ↦ congrFun (congrArg Subtype.val h) i⟩

variable [ContractibleSpace G]

theorem strong_deformation (x : Mixed G L) :
    (ContinuousMap.id (Mixed G L)).HomotopicRel
      ⟨represent x ∘ status, (continuous_represent x).comp continuous_status⟩
      (range (represent x)) := by
  obtain ⟨p, ⟨H⟩⟩ := id_nullhomotopic G
  refine ⟨{ toFun := deform H x
            continuous_toFun := continuous_deform H x
            map_zero_left := deform_initial H x
            map_one_left := deform_final H x
            prop' := ?_ }⟩
  rintro t _ ⟨m, rfl⟩
  exact deform_fixed H x m t

theorem homotopy_type : Nonempty (Mixed G L ≃ₕ Status L) := by
  let x := centre G L
  refine ⟨⟨⟨status, continuous_status⟩, ⟨represent x, continuous_represent x⟩,
    (strong_deformation x).homotopic.symm, ?_⟩⟩
  have h : (⟨status, continuous_status⟩ : C(Mixed G L, Status L)).comp
      ⟨represent x, continuous_represent x⟩ = ContinuousMap.id (Status L) :=
    ContinuousMap.ext (status_represent x)
  rw [h]

theorem component_contractible (x : Mixed G L) : ContractibleSpace (connectedComponent x) := by
  obtain ⟨p, ⟨H⟩⟩ := id_nullhomotopic G
  apply (contractible_iff_id_nullhomotopic _).mpr
  let f : unitInterval × connectedComponent x → connectedComponent x := fun z ↦
    ⟨deform H x (z.1, z.2.val), (member_iff x _).mpr
      ((status_deform H x _).trans ((member_iff x _).mp z.2.property))⟩
  refine ⟨⟨x, mem_connectedComponent⟩, ⟨{
    toFun := f
    continuous_toFun := ?_
    map_zero_left := fun y ↦ Subtype.ext (deform_initial H x y.val)
    map_one_left := ?_ }⟩⟩
  · exact ((continuous_deform H x).comp (continuous_fst.prodMk
      (continuous_subtypeVal.comp continuous_snd))).subtype_mk _
  intro y
  exact Subtype.ext ((deform_final H x y.val).trans
    ((congrArg (represent x) ((member_iff x _).mp y.property)).trans (represent_self x)))

theorem path_component_contractible (x : Mixed G L) : ContractibleSpace (pathComponent x) := by
  have := component_contractible x
  have hp : IsPathConnected (connectedComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mpr inferInstance
  rw [Subset.antisymm (pathComponent_subset_component x)
    (hp.subset_pathComponent mem_connectedComponent)]
  exact component_contractible x

end Switch

end TopologyByExample.WeakProduct
