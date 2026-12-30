/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UltrafilterRows.Supports
public import TopologyByExample.Theorems.LocalProperties
public import Mathlib.Topology.InductiveDimension.Classes

/-!
# Countable clopen neighbourhoods with compact coordinate images

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterRows

noncomputable section

variable {X Y : Type*} [MetricSpace Y] (f : X → ℕ × ℕ → X) (e : X → Y)

/-- A countable clopen neighbourhood can be chosen with compact
coordinate image. -/
theorem clopen (hw : Earlier f) (hi : Function.Injective e) (ht : Approaches f e)
    (x : Space f) {U : Set (Space f)} (hu : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set (Space f), IsClopen V ∧ x ∈ V ∧ V ⊆ U ∧
      V.Countable ∧ IsCompact ((e ∘ coord f) '' V) := by
  obtain ⟨V, ho, hx', hs, hn, hk⟩ := support f e hw hi ht (coord f x) hu hx
  have hc := hk.isClosed.preimage (continuous f e ht)
  rw [preimage_image_eq _ (hi.comp (coord f).injective)] at hc
  exact ⟨V, ⟨hc, ho⟩, hx', hs, hn, hk⟩

theorem zero (hw : Earlier f) (hi : Function.Injective e) (ht : Approaches f e) :
    ZeroDimensionalSpace (Space f) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ IsClopen.isOpen hs) ?_
  intro x U hx hu
  obtain ⟨V, hv, hVx, hs, _⟩ := clopen f e hw hi ht x hu hx
  exact ⟨V, hv, hVx, hs⟩

theorem locally_countable (hw : Earlier f) (hi : Function.Injective e) (ht : Approaches f e) :
    LocallyCountableSpace (Space f) := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨V, hv, hx, _, hn, _⟩ := clopen f e hw hi ht x isOpen_univ (mem_univ x)
  exact ⟨V, hv.isOpen.mem_nhds hx, hn⟩

end

end TopologyByExample.UltrafilterRows
