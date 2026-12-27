/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.FiberCore
public import Mathlib.Topology.Maps.Proper.Basic

/-!
# The core projection is proper

Restrict a compact-fiber quotient to the closure of the singleton fibers.
The resulting map is proper, and is onto if the singleton-fiber images
are dense.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace SmallFibers

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [ZeroDimensionalSpace X]
  [T2Space Y] [FrechetUrysohnSpace Y] {q : X → Y}

theorem core_proper (hq : IsQuotientMap q) (hf : ∀ y, IsCompact (q ⁻¹' {y})) :
    IsProperMap (fun x : core q ↦ q x.val) := by
  have hc : IsClosed (core q) := isClosed_closure
  refine isProperMap_iff_isClosedMap_and_compact_fibers.mpr
    ⟨hq.continuous.comp continuous_subtypeVal, ?_, ?_⟩
  · intro D hD
    have h := core_image_closed hq hf (hc.isClosedMap_subtypeVal _ hD)
    have he : Subtype.val '' D ⊆ core q := by
      rintro _ ⟨x, _, rfl⟩
      exact x.property
    rwa [inter_eq_self_of_subset_right he, Set.image_image] at h
  · intro y
    exact (isProperMap_of_isClosedMap_of_inj continuous_subtypeVal Subtype.val_injective
      hc.isClosedMap_subtypeVal).isCompact_preimage (hf y)

theorem core_surjective (hq : IsQuotientMap q) (hf : ∀ y, IsCompact (q ⁻¹' {y}))
    (hs : Dense (simple q)) : Surjective (fun x : core q ↦ q x.val) := by
  intro y
  obtain ⟨x, hx, he⟩ := (show y ∈ q '' core q from (core_onto hq hf hs).symm ▸ mem_univ y)
  exact ⟨⟨x, hx⟩, he⟩

end SmallFibers

end TopologyByExample.ConnectedCuts
