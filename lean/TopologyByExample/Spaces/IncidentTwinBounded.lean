/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinTopology

/-!
# Closed discrete sets of bounded levels

A common threshold excludes any prescribed subset of the
vertices below that level.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Topology Space

variable (G : Graph)

/-- Vertices on the first finitely many levels. -/
def low (n : ℕ) : Set G.Space :=
  {x | ∃ e i, x = node e i ∧ G.level e < n}

theorem old_not_low (x : G.base.Space) (n : ℕ) : old x ∉ G.low n := by
  rintro ⟨_, _, h, _⟩
  cases h

theorem low_closed {n : ℕ} {S : Set G.Space} (h : S ⊆ G.low n) : IsClosed S := by
  apply isOpen_compl_iff.mp
  rw [G.open_iff, preimage_compl]
  have he : old ⁻¹' S = ∅ :=
    eq_empty_of_forall_notMem fun x hx ↦ G.old_not_low x n (h hx)
  rw [he, compl_empty]
  refine ⟨isOpen_univ, fun _ _ _ ↦ ⟨n, fun e _ he hs ↦ ?_⟩⟩
  obtain ⟨f, _, hh, hf⟩ := h hs
  exact hf.not_ge ((node.inj hh).1 ▸ he)

theorem nodes_discrete {S : Set G.Space} (h : ∀ x ∈ S, ∃ e i, x = node e i) :
    IsDiscrete S := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  intro x hx
  obtain ⟨e, i, rfl⟩ := h x hx
  exact ⟨_, G.node_open e i, singleton_inter_of_mem hx⟩

end TopologyByExample.IncidentTwins.Graph
