/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinCrossings
public import TopologyByExample.Spaces.IncidentTwinTails

/-!
# Clopen lifts from the old points

Give the vertices lying in the selected tails the side of their
anchor. The cutoffs prevent contradictory prescriptions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Topology Space

variable (G : Graph)

/-- Retain a prescribed old trace and all vertices forced by the cutoffs. -/
def fill (U : Set G.base.Space) (n : G.base.extra → ℕ) : Set G.Space :=
  {x | match x with
    | old y => y ∈ U
    | node e i => ∃ a, G.Incident e a ∧ n a ≤ G.level e ∧ G.anchor a i ∈ U}

theorem fill_trace (U : Set G.base.Space) (n : G.base.extra → ℕ) :
    old ⁻¹' G.fill U n = U := rfl

theorem fill_open {U : Set G.base.Space} (ho : IsOpen U) (n : G.base.extra → ℕ) :
    IsOpen (G.fill U n) :=
  G.open_iff.mpr ⟨ho, fun a _ h ↦ ⟨n a, fun _ he hl ↦ ⟨a, he, hl, h⟩⟩⟩

theorem lift_clopen {U : Set G.base.Space} (hu : IsClopen U)
    (hc : (G.common U).Countable) :
    ∃ V : Set G.Space, IsClopen V ∧ old ⁻¹' V = U := by
  obtain ⟨n, hn⟩ := G.crossing_cutoffs hc
  change G.base.extra → ℕ at n
  refine ⟨G.fill U n, ⟨?_, G.fill_open hu.2 n⟩, rfl⟩
  apply isOpen_compl_iff.mp
  rw [G.open_iff, preimage_compl]
  refine ⟨hu.1.isOpen_compl, fun a i ha ↦ ⟨n a, fun e he hl hm ↦ ?_⟩⟩
  change G.anchor a i ∉ U at ha
  change ∃ b, G.Incident e b ∧ n b ≤ G.level e ∧ G.anchor b i ∈ U at hm
  obtain ⟨b, hb, hk, hi⟩ := hm
  rcases he with rfl | rfl <;> rcases hb with rfl | rfl
  · exact ha hi
  · have hh := hn ⟨e.val, e.property.1, i, fun h ↦ ha (h.mpr hi)⟩
    exact hh.not_ge (max_le hl hk)
  · have hh := hn ⟨e.val, e.property.1, i, fun h ↦ ha (h.mp hi)⟩
    exact hh.not_ge (max_le hk hl)
  exact ha hi

end TopologyByExample.IncidentTwins.Graph
