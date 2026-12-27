/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinTails

/-!
# The anchors attached at arbitrarily large levels

An anchor is active if its tails all meet the set of new vertices.
The inactive part of any old open set is isolated from the vertices
whenever that part is open in the old subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Filter Topology Space

variable (G : Graph)

/-- All newly attached vertices. -/
def vertices : Set G.Space := {x | ∃ e i, x = node e i}

/-- Codes receiving edges at unbounded levels. -/
def Active (a : G.base.extra) : Prop :=
  ∀ n, ∃ e : G.Edge, G.Incident e a ∧ n ≤ G.level e

/-- The active anchors, as old points. -/
def active : Set G.base.Space :=
  {x | ∃ a i, x = G.anchor a i ∧ G.Active a}

theorem tail_basis (a : G.base.extra) (i : Bool) :
    (𝓝 (old (G.anchor a i))).HasBasis (fun _ ↦ True) (G.tail a i) := by
  refine ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
  · obtain ⟨n, hn⟩ := G.incident_nhds hu
    refine ⟨n, trivial, fun x hx ↦ ?_⟩
    cases x with
    | old y => exact (G.old_tail.mp hx).symm ▸ mem_of_mem_nhds hu
    | node e j =>
      obtain ⟨he, hl, rfl⟩ := G.node_tail.mp hx
      exact hn e he hl
  rintro ⟨n, _, hn⟩
  exact mem_of_superset (G.tail_nhds a i n) hn

theorem active_closure {x : G.base.Space} (hx : x ∈ G.active) :
    old x ∈ closure G.vertices := by
  obtain ⟨a, i, rfl, h⟩ := hx
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨n, hn⟩ := G.incident_nhds hu
  obtain ⟨e, he, hl⟩ := h n
  exact ⟨_, hn e he hl, e, i, rfl⟩

theorem inactive_open {U : Set G.base.Space} (ho : IsOpen U) (hs : U ⊆ G.activeᶜ) :
    IsOpen (old (G := G) '' U) := by
  rw [G.open_iff, preimage_image_eq _ G.old_embedding.injective]
  refine ⟨ho, fun a i ha ↦ ?_⟩
  have hu := G.old_embedding.injective.mem_set_image.mp ha
  have hn : ¬G.Active a := fun h ↦ hs hu ⟨a, i, rfl, h⟩
  unfold Active at hn
  push Not at hn
  obtain ⟨n, hn⟩ := hn
  exact ⟨n, fun e he hl ↦ ((hn e he).not_ge hl).elim⟩

end TopologyByExample.IncidentTwins.Graph
