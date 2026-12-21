/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# Closed heredity and heredity for Japanese spaces

The trace of an open set on a dense subspace has the same ambient closure.
Consequently a closure-preserving open local base restricts to one in that subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.Japanese

open RecentProgress3Part2 Set Topology

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

private theorem trace (hf : IsInducing f) (hd : DenseRange f) {U : Set Y} (hu : IsOpen U) :
    closure (f ⁻¹' U) = f ⁻¹' closure U := by
  rw [hf.closure_eq_preimage_closure_image, image_preimage_eq_inter_range]
  congr 1
  exact Subset.antisymm (closure_mono inter_subset_left)
    (closure_minimal (hd.open_subset_closure_inter hu) isClosed_closure)

private theorem dense (hf : IsInducing f) (hd : DenseRange f) (h : IsLocalM1Space Y) :
    IsLocalM1Space X := by
  intro x
  obtain ⟨ι, B, hc, hb, hn⟩ := h (f x)
  refine ⟨ι, fun i ↦ f ⁻¹' B i, ?_, fun i ↦
    ⟨(hb i).1.preimage hf.continuous, (hb i).2⟩, ?_⟩
  · intro J
    have ho : IsOpen (⋃ i ∈ J, B i) := isOpen_biUnion fun i _ ↦ (hb i).1
    rw [show (⋃ i ∈ J, f ⁻¹' B i) = f ⁻¹' (⋃ i ∈ J, B i) by simp only [preimage_iUnion],
      trace hf hd ho, hc J]
    simp only [preimage_iUnion, trace hf hd (hb _).1]
  intro U hu hx
  obtain ⟨V, hv, rfl⟩ := hf.isOpen_iff.mp hu
  obtain ⟨i, hi⟩ := hn V hv hx
  exact ⟨i, preimage_mono hi⟩

/-- TBE-OP-3094 is equivalent to TBE-OP-2711 by factoring through the closure. -/
public theorem equivalent : BuckLocalM1Hereditary ↔ BuckLocalM1ClosedHereditary := by
  refine ⟨fun h X _ hr ht hm S _ ↦ h X hr ht hm S, ?_⟩
  intro h X _ hr ht hm S
  exact dense (IsEmbedding.inclusion (subset_closure (s := S))).isInducing
    ((denseRange_inclusion_iff _).mpr subset_rfl) (h X hr ht hm _ isClosed_closure)

end TopologyByExample.OpenProblems.Resolved.Japanese
