/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Countable tightness of cones over the cocountable reals

* Countable tightness passes from a space to any subspace.
* The uniform-height cone over a space is countably tight only if the base space is, since the
  base sits in the cone as a subspace.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.SatV3

/-- Countable tightness passes to any subspace (along an embedding). -/
theorem countablyTightSpace_of_isEmbedding {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    {f : A → B} (hf : IsEmbedding f) [hB : CountablyTightSpace B] : CountablyTightSpace A :=
  ⟨fun S a ha ↦ by
    have ha' : f a ∈ closure (f '' S) := by
      rw [hf.isInducing.closure_eq_preimage_closure_image] at ha
      exact ha
    obtain ⟨C, hCsub, hCc, haC⟩ := hB.out (f '' S) (f a) ha'
    refine ⟨f ⁻¹' C, fun x hx ↦ ?_, hCc.preimage hf.injective, ?_⟩
    · obtain ⟨y, hyS, hyx⟩ := hCsub hx
      exact hf.injective hyx ▸ hyS
    · rw [hf.isInducing.closure_eq_preimage_closure_image]
      have hEq : f '' (f ⁻¹' C) = C := by
        ext b
        constructor
        · rintro ⟨x, hx, rfl⟩; exact hx
        · intro hb
          obtain ⟨x, _, rfl⟩ := hCsub hb
          exact ⟨x, hb, rfl⟩
      change f a ∈ closure (f '' (f ⁻¹' C))
      rwa [hEq]⟩

/-- A uniform-height cone is countably tight only if its base is. -/
theorem countablyTightSpace_of_uniformCone {X : Type*} [TopologicalSpace X]
    [CountablyTightSpace (UniformCone X)] : CountablyTightSpace X :=
  countablyTightSpace_of_isEmbedding UniformCone.isEmbedding_base

end TopologyByExample.SatV3
