/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureCovers
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Compactness.SigmaCompact

/-!
# Covering by compact closures

In a locally relatively compact space, apply a closure selection to
an open cover whose members have compact closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [LocallyRelativelyCompactSpace X]

/-- Choose compact sets with the same size bound as the closure selection. -/
theorem ClosureCover.compact_cover {b : ClosureCoverSize} (h : ClosureCover b X) :
    ∃ s : Set (Set X), b.Small s ∧ (∀ K ∈ s, IsCompact K) ∧ ⋃₀ s = univ := by
  choose U ho hx hc using LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure (X := X)
  obtain ⟨t, ht, hcov⟩ := h.elim U ho fun x ↦ ⟨x, hx x⟩
  refine ⟨_, ht.image (fun x ↦ closure (U x)), forall_mem_image.mpr (fun x _ ↦ hc x),
    eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := hcov x
  exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hy, hxy⟩

/-- Local relative compactness makes a quasi-H-closed space compact. -/
theorem QuasiHClosedSpace.compact_of_local (h : QuasiHClosedSpace X) : CompactSpace X := by
  obtain ⟨s, hs, hc, he⟩ := ClosureCover.compact_cover (b := .finite) h
  exact ⟨he ▸ (show s.Finite from hs).isCompact_sUnion hc⟩

/-- Local relative compactness makes an almost Lindelöf space σ-compact. -/
theorem AlmostLindelofSpace.sigmaCompact_of_local (h : AlmostLindelofSpace X) :
    SigmaCompactSpace X := by
  obtain ⟨s, hs, hc, he⟩ := ClosureCover.compact_cover (b := .countable) h
  exact ⟨he ▸ isSigmaCompact_sUnion s hs fun K ↦ (hc _ K.property).isSigmaCompact⟩

end TopologyByExample
