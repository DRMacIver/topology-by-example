/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Square
public import TopologyByExample.Theorems.BoundaryGerms.Subspaces
public import TopologyByExample.Theorems.BoundaryGerms.Extent
public import TopologyByExample.Theorems.BoundaryGerms.Reflection
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.Connectedness

/-!
# Embedded arcs cannot contain both copies of a point

Even if two copies are endpoints of an injective path, no
embedding of the interval contains them both.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

open scoped unitInterval

theorem totally_disconnected : IsTotallyDisconnected (range square.place) := by
  rw [locus,
    (continuous_edge.isClosedEmbedding edge_injective).isEmbedding.isTotallyDisconnected_range]
  infer_instance

theorem injective_projection {p : I → Square} (hp : IsEmbedding p) :
    Injective (square.project ∘ p) := by
  have : LocallyConnectedSpace I := locallyConnectedSpace_of_orderTopology
  intro x y he
  by_contra hn
  exact not_isOpen_singleton x (isolated_collision square.continuous_project
    square.local_homeomorph.isOpenMap square.local_injection totally_disconnected
    square.simple hp hn he)

theorem not_arc_connected : ¬ ArcConnectedSpace Square := by
  intro h
  obtain ⟨p⟩ : Nonempty chosen.Layer := inferInstance
  obtain ⟨q, hq⟩ := h.exists_arc _ _ (square.different (square.place p) p)
  apply zero_ne_one (α := I)
  apply injective_projection hq
  rw [comp_apply, comp_apply, q.source, q.target]
  rfl

end TopologyByExample.BoundaryGerms
