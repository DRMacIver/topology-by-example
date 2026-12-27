/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinSize
public import TopologyByExample.Spaces.IncidentTwinBasis

/-!
# Properties inherited from the old or coded points

A preperfect set would already consist of old points. The keys
have finite fibres and take values in a compact metric space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Filter Topology Space

variable (G : Graph)

theorem hereditary_realcompact : HereditarilyRealcompactSpace G.Space := by
  have := G.tychonoff
  exact hereditaryRealcompact_of_countable_fibres G.continuous_key G.key_small

theorem not_lindelof : ¬LindelofSpace G.Space :=
  fun _ ↦ G.base.not_lindelof G.old_embedding.LindelofSpace

theorem scattered : ScatteredSpace G.Space := by
  constructor
  intro S hs
  have h (e : G.Edge) (i : Bool) : node e i ∉ S := by
    intro h
    obtain ⟨_, ⟨hx, _⟩, hn⟩ := preperfect_iff_nhds.mp hs _ h _
      ((G.node_open e i).mem_nhds (mem_singleton _))
    exact hn hx
  have ho : Preperfect (old ⁻¹' S) := by
    refine preperfect_iff_nhds.mpr fun y hy U hu ↦ ?_
    rw [G.old_embedding.isEmbedding.isInducing.nhds_eq_comap, mem_comap] at hu
    obtain ⟨V, hv, hw⟩ := hu
    obtain ⟨z, ⟨hz, hz'⟩, hn⟩ := preperfect_iff_nhds.mp hs _ hy _ hv
    cases z with
    | old z => exact ⟨z, ⟨hw hz, hz'⟩, fun e ↦ hn (congrArg old e)⟩
    | node e i => exact (h e i hz').elim
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  cases x with
  | old x =>
    have hh : x ∈ old ⁻¹' S := hx
    rw [G.base.scattered.eq_empty_of_preperfect _ ho] at hh
    exact hh
  | node e i => exact h e i hx

end TopologyByExample.IncidentTwins.Graph
