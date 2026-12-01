/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Theorems.NestedSubcontinua

/-!
# Further properties of the pseudo-arc

The constructed continuum has nested intersecting subcontinua, only constant
paths, and is neither locally connected nor biconnected.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample
namespace PseudoArcConstruction

/-- Intersecting subcontinua of the constructed plane subspace are nested. -/
theorem hasNestedSubcontinua : HasNestedSubcontinua Space := by
  intro A B hAc hA hBc hB hAB
  let f : Space → ℝ × ℝ := Subtype.val
  obtain ⟨x, hxA, hxB⟩ := hAB
  have h := PseudoArcChains.nested_subcontinua_of_metricCrooked
    (fun n ↦ (stage n).chain) (fun n ↦ iInter_subset _ n) (fun _ ↦ exists_metricCrooked)
    (hAc.image continuous_subtypeVal) (hA.image f continuous_subtypeVal.continuousOn)
    (hBc.image continuous_subtypeVal) (hB.image f continuous_subtypeVal.continuousOn)
    (by rintro _ ⟨y, _, rfl⟩; exact y.property)
    (by rintro _ ⟨y, _, rfl⟩; exact y.property)
    ⟨f x, mem_image_of_mem f hxA, mem_image_of_mem f hxB⟩
  exact h.imp ((Set.image_subset_image_iff Subtype.val_injective).mp)
    ((Set.image_subset_image_iff Subtype.val_injective).mp)

/-- The pseudo-arc has only constant paths. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace Space :=
  hasNestedSubcontinua.totallyPathDisconnectedSpace

/-- The nondegenerate pseudo-arc is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace Space := by
  intro h
  have hs := hasNestedSubcontinua.subsingleton_of_locallyConnected
  exact not_subsingleton Space hs

/-- The compact nondegenerate pseudo-arc is not biconnected. -/
theorem not_biconnected : ¬BiconnectedSpace Space := not_biconnected_of_compact_metric

end PseudoArcConstruction

end TopologyByExample
