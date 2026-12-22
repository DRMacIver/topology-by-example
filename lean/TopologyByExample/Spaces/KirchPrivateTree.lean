/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin034
public import TopologyByExample.Theorems.PrivateLimits

/-!
# A product with the private extension of the Kirch space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Topology TopologicalSpace

namespace TopologyByExample

/-- A Hausdorff base suffices for a coherent product with any coherent Alexandrov space. -/
theorem coherent_private_prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space X] [AlexandrovDiscrete Y] [CoherentSpace Y] :
    CoherentSpace (PrivateExtension X × Y) := by
  refine coherentSpace_prod_of_directed_limits (PrivateExtension.directed_limits ?_)
  intro f x y hx hy
  have he : x = y := tendsto_nhds_unique (show Tendsto id f.toFilter (𝓝 x) from
    tendsto_id.mono_right hx) (tendsto_id.mono_right hy)
  subst y
  exact ⟨x, hx, specializes_refl _, specializes_refl _⟩

/-- The private Kirch extension times the binary prefix tree is coherent. -/
theorem coherent_kirch_private_tree :
    CoherentSpace (PrivateExtension KirchSpace × BinaryPrefix) :=
  coherent_private_prod

end TopologyByExample
