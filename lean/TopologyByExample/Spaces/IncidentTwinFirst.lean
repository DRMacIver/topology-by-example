/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinActive

/-!
# First countability from a closed set of active anchors

The complementary old open set is open even in the full space,
while at the active anchors the tails suffice.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Filter Topology TopologicalSpace Space

variable (G : Graph)

theorem old_basis (h : IsClosed G.active) (x : G.base.Space) (hx : x ∉ G.active) :
    (𝓝 (old (G := G) x)).HasBasis (fun _ : ℕ ↦ True)
      (fun n ↦ old '' (G.base.cut x n ∩ G.activeᶜ)) := by
  refine ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
  · obtain ⟨k, _, hk⟩ := (G.base.cut_basis x).mem_iff.mp
      (G.continuous_old.continuousAt.preimage_mem_nhds hu)
    exact ⟨k, trivial, image_subset_iff.mpr (inter_subset_left.trans hk)⟩
  rintro ⟨k, _, hk⟩
  have ho := G.inactive_open ((G.base.cut_clopen x k).2.inter h.isOpen_compl)
    inter_subset_right
  exact mem_of_superset (ho.mem_nhds (mem_image_of_mem _ ⟨G.base.cut_mem x k, hx⟩)) hk

theorem first_countable (h : IsClosed G.active) : FirstCountableTopology G.Space := by
  constructor
  intro x
  cases x with
  | node e i =>
    rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (G.node_open e i)]
    infer_instance
  | old x =>
    by_cases hx : x ∈ G.active
    · obtain ⟨a, i, rfl, _⟩ := hx
      exact (G.tail_basis a i).isCountablyGenerated
    exact (G.old_basis h x hx).isCountablyGenerated

end TopologyByExample.IncidentTwins.Graph
