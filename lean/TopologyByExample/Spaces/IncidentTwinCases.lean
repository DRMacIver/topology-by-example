/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinStar
public import TopologyByExample.Spaces.IncidentTwinSparse

/-!
# The star and sample cases

A star is first countable regardless of the number of edges.
A sample graph instead has countable extent, with a nonclosed
set of active anchors whenever the old subspace is selective.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Filter Topology TopologicalSpace Space TwinPatches UrysohnSeparators

variable (G : Graph)

/-- An ordered star with all arrows leaving the same code. -/
def IsStar : Prop := ∃ D a, G = star D a

/-- Exactly the arrows within a countable dense-in-itself sample with large closure. -/
def OnSample : Prop := ∃ D S, S ⊆ D.extra ∧ Sample S ∧ G = sparse D S

theorem of_star (h : G.IsStar) : FirstCountableTopology G.Space ∧ Strong G.Space := by
  obtain ⟨D, a, rfl⟩ := h
  exact ⟨(star D a).first_countable (star_closed D a), star_strong D a⟩

theorem of_sample (h : G.OnSample) :
    Countable G.Edge ∧ Strong G.Space ∧ (G.base.Selective → ¬FrechetUrysohnSpace G.Space) := by
  obtain ⟨D, S, hs, hh, rfl⟩ := h
  exact ⟨sparse_countable D S hh, sparse_strong D S hh,
    fun hd hf ↦ sparse_not_closed D S hd hs hh ((sparse D S).active_closed hf)⟩

theorem sample_edges (h : G.OnSample) : Countable G.Edge := (G.of_sample h).1

theorem star_first (h : G.IsStar) : FirstCountableTopology G.Space := (G.of_star h).1

theorem sample_not_frechet (hs : G.base.Selective) (h : G.OnSample) :
    ¬FrechetUrysohnSpace G.Space := (G.of_sample h).2.2 hs

theorem countable_strong
    (he : ∀ S : Set G.Space, ¬S.Countable → ∃ x, AccPt x (𝓟 S)) :
    Strong G.Space := G.strong_of_cutoffs (G.edge_cutoffs (G.edges_of_extent he))

theorem not_extent (h : ¬Countable G.Edge) :
    ¬∀ S : Set G.Space, ¬S.Countable → ∃ x, AccPt x (𝓟 S) :=
  fun he ↦ h (G.edges_of_extent he)

end TopologyByExample.IncidentTwins.Graph
