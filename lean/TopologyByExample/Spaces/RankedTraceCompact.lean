/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceSemiregular
public import TopologyByExample.Spaces.RankedTraceSamples

/-!
# Semiregularity requires compactness of the trace

The ordinary topology arises exactly when all the transported closed sets are compact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem trace_compact_iff (hr : Continuous r) (g : Motion) :
    IsCompact (out (r := r) ⁻¹' g.copy) ↔ CompactSpace X := by
  rw [show out (r := r) ⁻¹' g.copy = embed r g '' univ by
    rw [image_univ]; exact Set.ext fun _ ↦ mem_copy]
  rw [← (closed_embedding hr g).isEmbedding.isCompact_iff, isCompact_univ_iff]

theorem no_semi (hr : Continuous r) (h : ¬ CompactSpace X) :
    ¬SemiregularSpace (Space r) := by
  intro hs
  apply h
  rw [← trace_compact_iff hr Motion.unit, ← Equiv.image_symm_eq_preimage]
  exact Motion.unit.compact.image continuous_inv

theorem Deleted.originally_closed [CompactSpace X] (hr : Continuous r) {E : Set ℝ}
    (he : Deleted r E) : IsClosed E := by
  induction he with
  | empty => exact isClosed_empty
  | image g F h =>
    have hp : Continuous (place r g) := g.val.continuous.comp (code_continuous.comp hr)
    exact (h.isCompact.image hp).isClosed
  | union _ _ ha hb => exact ha.union hb

theorem ordinary [CompactSpace X] (hr : Continuous r) :
    Continuous (out.symm : ℝ → Space r) := by
  refine continuous_def.mpr fun W hw ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨U, hu, h, E, he, h', hs⟩ := open_iff.mp hw _ hx
  exact ⟨U \ E, fun y hy ↦ hs (a := out.symm y) hy, hu.sdiff (he.originally_closed hr), h, h'⟩

end TopologyByExample.RankedTrace
