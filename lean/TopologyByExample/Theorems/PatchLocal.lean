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
# Local sections give semilocal contractions in the cone

Over an open set with a section, project onto the base, move to the section
and then specialise to the apex. Every point outside the base already lies
in the open set contracting directly to the apex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologyByExample.SpecializationContractions

namespace TopologyByExample.PatchCone

variable {X E : Type} [TopologicalSpace X] [TopologicalSpace E] (f : C(E, X))

private theorem section_null {T : Set X} (s : C(T, E)) (hs : ∀ t, f (s t) = t.val) :
    (ContinuousMap.subtypeVal (thick f T)).Nullhomotopic := by
  have mem (z : thick f T) : z.val ∈ side f := z.property.choose
  let j : C(↥(thick f T), ↥(side f)) :=
    ⟨fun z ↦ ⟨z.val, mem z⟩, continuous_subtypeVal.subtype_mk _⟩
  let r : C(↥(thick f T), T) :=
    ⟨fun z ↦ ⟨proj f (j z), z.property.choose_spec⟩,
      ((proj f).continuous.comp j.continuous).subtype_mk _⟩
  let b : C(↥(thick f T), Space f) :=
    ⟨fun z ↦ base f (r z).val, (continuous_base f).comp (continuous_subtypeVal.comp r.continuous)⟩
  let a : C(↥(thick f T), Space f) := ⟨fun z ↦ bridge f (s (r z)),
    (bridge_embedding f).continuous.comp (s.continuous.comp r.continuous)⟩
  have hb : (ContinuousMap.subtypeVal (thick f T)).Homotopic b :=
    homotopic_of_specializes fun z ↦ proj_specializes f (j z)
  have ha : a.Homotopic b := by
    apply homotopic_of_specializes
    intro z
    have h := bridge_base f (s (r z))
    rw [hs] at h
    exact h
  exact ⟨apex f, (hb.trans ha.symm).trans (homotopic_of_specializes
    fun z ↦ bridge_apex f (s (r z)))⟩

/-- When the map has local sections, every point has a neighbourhood
whose inclusion into the cone is nullhomotopic. -/
theorem semiContractible (h : Sections f) : LocalHomotopy.SemiContractible (Space f) := by
  intro z
  by_cases hz : z ∈ range (base f)
  · obtain ⟨x, rfl⟩ := hz
    obtain ⟨T, ht, hx, s, hs⟩ := h x
    exact ⟨_, (open_thick f ht).mem_nhds ((base_mem_thick f).mpr hx), section_null f s hs⟩
  refine ⟨_, (closed_base f).isOpen_compl.mem_nhds hz, apex f, homotopic_of_specializes ?_⟩
  rintro ⟨_ | (x | e), hy⟩
  · exact specializes_refl (x := apex f)
  · exact (hy (mem_range_self x)).elim
  · exact bridge_apex f e

end TopologyByExample.PatchCone
