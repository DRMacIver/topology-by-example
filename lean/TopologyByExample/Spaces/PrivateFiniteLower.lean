/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateLimits
public import TopologyByExample.Theorems.FiniteLower
public import TopologyByExample.Spaces.NoetherianMAD
public import TopologyByExample.Spaces.BranchMAD

/-!
# Private leaves on the lower Vietoris space of two Noetherian spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrivateFiniteLower

variable {X : Type*} [TopologicalSpace X]

/-- The common generalisation criterion gives coherence of the private extension. -/
theorem coherent : CoherentSpace (PrivateExtension (FiniteLower X)) := by
  refine ⟨fun K L hk sk hl sl ↦ isCompact_iff_ultrafilter_le_nhds.mpr fun f hf ↦ ?_⟩
  obtain ⟨x, hx, hfx⟩ := hk.ultrafilter_le_nhds f (hf.trans (principal_mono.mpr inter_subset_left))
  obtain ⟨y, hy, hfy⟩ := hl.ultrafilter_le_nhds f (hf.trans (principal_mono.mpr inter_subset_right))
  obtain ⟨z, hz, hzx, hzy⟩ :=
    PrivateExtension.directed_limits FiniteLower.common_ultra f x y hfx hfy
  exact ⟨z, ⟨isSaturated_iff_forall_specLE.mp sk _ hx _ (specLE_iff_specializes.mpr hzx),
    isSaturated_iff_forall_specLE.mp sl _ hy _ (specLE_iff_specializes.mpr hzy)⟩, hz⟩

/-- Coherence persists after taking a product with the binary tree. -/
theorem coherent_binary : CoherentSpace (PrivateExtension (FiniteLower X) × BinaryPrefix) :=
  coherentSpace_prod_of_directed_limits (PrivateExtension.directed_limits FiniteLower.common_ultra)

/-- The natural numbers give distinct singleton sets. -/
theorem nontrivial : Nontrivial (FiniteLower NoetherianMAD.Space) := by
  have : Nontrivial NoetherianMAD.Space :=
    ⟨NoetherianMAD.point, NoetherianMAD.nat 0, (Option.some_ne_none 0).symm⟩
  infer_instance

instance : Nontrivial BranchMAD.Space :=
  ⟨BranchMAD.tip, BranchMAD.nat 0, (Option.some_ne_none _).symm⟩

end TopologyByExample.PrivateFiniteLower
