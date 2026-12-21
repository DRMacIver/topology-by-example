/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PatchCone
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Simply connected neighbourhoods in the cone

The thickening of each neighbourhood in the base retains its homotopy type.
The open complement of the base contracts to the apex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologyByExample.SpecializationContractions

namespace TopologyByExample.PatchCone

variable {X E : Type} [TopologicalSpace X] [TopologicalSpace E] (f : C(E, X))

private def thickEquiv (T : Set X) : ContinuousMap.HomotopyEquiv (thick f T) T := by
  let j : C(↥(thick f T), ↥(side f)) :=
    ⟨fun z ↦ ⟨z.val, z.property.choose⟩, continuous_subtypeVal.subtype_mk _⟩
  let r : C(↥(thick f T), T) :=
    ⟨fun z ↦ ⟨proj f (j z), z.property.choose_spec⟩,
      ((proj f).continuous.comp j.continuous).subtype_mk _⟩
  let i : C(T, ↥(thick f T)) :=
    ⟨fun x ↦ ⟨base f x.val, (base_mem_thick f).mpr x.property⟩,
      ((continuous_base f).comp continuous_subtypeVal).subtype_mk _⟩
  refine ⟨r, i, ?_, ⟨ContinuousMap.Homotopy.refl _⟩⟩
  exact (homotopic_of_specializes fun z ↦
    (subtype_specializes_iff z (i (r z))).mpr (proj_specializes f (j z))).symm

private theorem contractible_compl_base : ContractibleSpace ↥(range (base f))ᶜ := by
  have ha : apex f ∉ range (base f) := by
    rintro ⟨_, h⟩
    cases h
  refine contractible_of_extremum ⟨apex f, ha⟩ (Or.inl fun z ↦
    (subtype_specializes_iff z _).mpr ?_)
  rcases z with ⟨_ | (x | e), hz⟩
  · exact specializes_refl (apex f)
  · exact (hz (mem_range_self x)).elim
  · exact bridge_apex f e

/-- If every point of the base has a simply connected neighbourhood,
then every point of the cone does too. -/
theorem weakLocalSimple (h : LocalHomotopy.WeakLocalSimple X) :
    LocalHomotopy.WeakLocalSimple (Space f) := by
  intro z
  by_cases hz : z ∈ range (base f)
  · obtain ⟨x, rfl⟩ := hz
    obtain ⟨T, ht, hs⟩ := h x
    refine ⟨thick f T, ?_, (thickEquiv f T).simplyConnectedSpace_iff.mpr hs⟩
    refine Filter.mem_of_superset ((open_thick f isOpen_interior).mem_nhds
      ((base_mem_thick f).mpr (mem_interior_iff_mem_nhds.mpr ht))) ?_
    rintro y ⟨hy, hty⟩
    exact ⟨hy, interior_subset hty⟩
  have := contractible_compl_base f
  exact ⟨_, (closed_base f).isOpen_compl.mem_nhds hz, inferInstance⟩

end TopologyByExample.PatchCone
