/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointwiseCountableType
import all TopologyByExample.Theorems.CompactCharacterCoherence

/-!
# Compact coherence in preregular spaces of pointwise countable type

To check compact coherence one needs to shrink a neighbourhood only on
a compact set. Its part outside the neighbourhood has compact closure
under R₁, so it can be separated from the point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Preregularity suffices for the compact test in spaces of pointwise countable type. -/
theorem PointwiseCountableType.coherent_of_r1 [R1Space X] (h : PointwiseCountableType X) :
    CompactlyCoherentSpace X := by
  refine HasCountableTypeAt.coherent_aux h fun x K hk U hu hx ↦ ?_
  have hs : closure (K \ U) ⊆ Uᶜ := closure_minimal (fun _ hy ↦ hy.2) hu.isClosed_compl
  have hd : Disjoint {x} (closure (K \ U)) := disjoint_singleton_left.mpr fun h ↦ hs h hx
  obtain ⟨V, W, hv, hw, hxv, hkw, hd⟩ := SeparatedNhds.of_isCompact_isCompact_isClosed
    isCompact_singleton (hk.diff hu).closure isClosed_closure hd
  refine ⟨V, hv, hxv rfl, fun y hy ↦ ?_⟩
  by_contra hny
  exact disjoint_left.mp (hd.closure_left hw) hy.2 (hkw (subset_closure ⟨hy.1, hny⟩))

end TopologyByExample
