/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlmostPSpaces.Unit
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Lindelöf subsets of homogeneous almost P-spaces

Transport the obstruction at a unit to every point. In particular,
local Lindelöfness makes all Gδ sets open in this setting.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.AlmostPSpace

variable {X : Type*} [TopologicalSpace X] [T2Space X] [TotallyPathDisconnectedSpace X]
  [AdmitsHSpaceStructure X] [HomogeneousSpace X]

/-- In a homogeneous totally path disconnected Hausdorff almost P-space
admitting an H-space structure, every Lindelöf subspace is closed. -/
theorem closed_lindelof_of_unit (h : AlmostPSpace X) {A : Set X} (ha : IsLindelof A) :
    IsClosed A := by
  obtain ⟨e,he⟩ := h.exists_unit
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  obtain ⟨f,hf⟩ := HomogeneousSpace.out x e
  have hm : f x ∈ closure (f '' A) := image_closure_subset_closure_image f.continuous
    (mem_image_of_mem _ hx)
  have hh := he _ (ha.image f.continuous) (hf ▸ hm)
  obtain ⟨a,ha,he'⟩ := hh
  exact f.injective (he'.trans hf.symm) ▸ ha

/-- In particular all countable sets are closed. -/
theorem closed_countable_of_unit (h : AlmostPSpace X) : CountableSetsClosed X :=
  ⟨fun _ ha ↦ h.closed_lindelof_of_unit ha.isLindelof⟩

/-- A Lindelöf neighbourhood at every point makes the space a P-space. -/
theorem pSpace_of_local_unit [hl : LocallyLindelofSpace X] (h : AlmostPSpace X) :
    PSpace X := by
  constructor
  intro A ha
  obtain ⟨U,ho,rfl⟩ := ha.eq_iInter_nat
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨K,hk,hl'⟩ := hl.out x
  let B := ⋃ n, K ∩ (U n)ᶜ
  have hb : IsClosed B := h.closed_lindelof_of_unit
    (isLindelof_iUnion fun n ↦ hl'.inter_right (ho n).isClosed_compl)
  have hn : x ∈ Bᶜ := fun hh ↦ by
    obtain ⟨n,-,hn⟩ := mem_iUnion.mp hh
    exact hn (mem_iInter.mp hx n)
  filter_upwards [hk,hb.isOpen_compl.mem_nhds hn] with y hy h'
  exact mem_iInter.mpr fun n ↦ by_contra fun hh ↦ h' (mem_iUnion.mpr ⟨n,hy,hh⟩)

end TopologyByExample.AlmostPSpace
