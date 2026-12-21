/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.SemilocalProducts
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Semilocal contractibility of private extensions

Pull a contracting neighbourhood back by projection. Each leaf specialises
to its original point, so the inclusion deforms to a map through the original
neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology

namespace TopologyByExample.PrivateExtension

/-- A private extension is semilocally contractible precisely when its
original space is. -/
theorem semiContractible_iff {X : Type*} [TopologicalSpace X] :
    LocalHomotopy.SemiContractible (PrivateExtension X) ↔ LocalHomotopy.SemiContractible X := by
  refine ⟨fun h ↦ h.retract embedding.continuous continuous_proj (fun _ ↦ rfl), ?_⟩
  intro h z
  obtain ⟨U, hu, hc⟩ := h (proj z)
  let j : C(expand U, U) := ⟨fun w ↦ ⟨proj w.val, w.property⟩,
    (continuous_proj.comp continuous_subtypeVal).subtype_mk _⟩
  let i : C(X, PrivateExtension X) := ⟨base, embedding.continuous⟩
  obtain ⟨a, ha⟩ := (hc.comp_left j).comp_right i
  refine ⟨expand U, continuous_proj.continuousAt.preimage_mem_nhds hu, a,
    ContinuousMap.Homotopic.trans ?_ ha⟩
  apply SpecializationContractions.homotopic_of_specializes
  exact fun w ↦ specializes_iff_forall_open.mpr fun _ ho hw ↦ expand_subset ho hw

end TopologyByExample.PrivateExtension
