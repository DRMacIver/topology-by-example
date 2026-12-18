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
theorem coherent : CoherentSpace (PrivateExtension (FiniteLower X)) :=
  coherentSpace_of_directed_limits (PrivateExtension.directed_limits FiniteLower.common_ultra)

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
