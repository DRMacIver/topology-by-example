/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Simply connected neighbourhoods in a private extension

Adjoining both leaves over every point of a subspace preserves its homotopy
type. In particular, a simply connected neighbourhood expands to a simply
connected neighbourhood of every point above it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Topology

namespace TopologyByExample.PrivateExtension

variable {X : Type*} [TopologicalSpace X]

private def expandEquiv (U : Set X) : ContinuousMap.HomotopyEquiv (expand U) U where
  toFun := ⟨fun z ↦ ⟨proj z.val, z.property⟩,
    (continuous_proj.comp continuous_subtypeVal).subtype_mk _⟩
  invFun := ⟨fun x ↦ ⟨base x.val, x.property⟩,
    (embedding.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  left_inv := by
    apply ContinuousMap.Homotopic.symm
    apply SpecializationContractions.homotopic_of_specializes
    intro z
    exact (subtype_specializes_iff _ _).mpr
      (specializes_iff_forall_open.mpr fun _ ho h ↦ expand_subset ho h)
  right_inv := ⟨ContinuousMap.Homotopy.refl _⟩

/-- A simply connected neighbourhood of the projection lifts to one
at each point of the private extension. -/
theorem weakLocalSimple (h : LocalHomotopy.WeakLocalSimple X) :
    LocalHomotopy.WeakLocalSimple (PrivateExtension X) := by
  intro z
  obtain ⟨U, hu, hs⟩ := h (proj z)
  exact ⟨expand U, continuous_proj.continuousAt.preimage_mem_nhds hu,
    (expandEquiv U).simplyConnectedSpace_iff.mpr hs⟩

end TopologyByExample.PrivateExtension
