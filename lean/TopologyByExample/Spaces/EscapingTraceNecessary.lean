/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceAvoidance
public import TopologyByExample.Spaces.EscapingTraceTopology
public import TopologyByExample.Theorems.Develop

/-!
# Avoidance is necessary for developability

Project the patches through old points to a development on the old space.
A level whose star at a limit point misses all old points avoids its ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Topology Data.Space

variable {X : Type} [TopologicalSpace X]

theorem IsCompleteDevelopment.developable {G : ℕ → Set (Set X)}
    (h : IsCompleteDevelopment G) : Develop.Developable X := by
  choose V hv hp using fun n (x : X) ↦ mem_sUnion.mp
    (show x ∈ ⋃₀ G n by rw [(h.covers n).2]; exact mem_univ _)
  refine ⟨V, fun n x ↦ ⟨(h.covers n).1 _ (hv n x), hp n x⟩, fun x U hu ↦ ?_⟩
  obtain ⟨W, hs, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨n, hn⟩ := h.stars x W ho hx
  exact ⟨n, fun y hy _ h' ↦ hs (hn ⟨_, ⟨hv n y, hy⟩, h'⟩)⟩

namespace Data

variable (M : Data X)

theorem avoidance_of_developable [Develop.Developable M.Space] : M.Avoidance := by
  obtain ⟨V, hv, hs⟩ := Develop.Developable.out (X := M.Space)
  choose i k hi ht using fun n x ↦ patch_of_open (hv n (old x)).1 (hv n (old x)).2
  refine ⟨fun n x ↦ (i n x).val,
    fun n x ↦ ⟨M.core.basis.isOpen (i n x).property, hi n x⟩, fun a ↦ ?_⟩
  obtain ⟨n, hn⟩ := hs (limit a) (M.tail a 0)
    ((M.tail_open a 0).mem_nhds (limit_tail.mpr rfl))
  refine ⟨n, fun x hx ↦ ?_⟩
  exact old_tail (hn (old x) (ht n x (limit_patch.mpr hx)) (hv n (old x)).2)

end Data

end TopologyByExample.EscapingTraces
