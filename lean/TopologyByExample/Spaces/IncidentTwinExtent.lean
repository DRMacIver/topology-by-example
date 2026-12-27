/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinBounded
public import TopologyByExample.Spaces.IncidentTwinCutoffs

/-!
# Countable extent and the number of edges

At each bounded level every set of vertices is closed discrete.
The converse follows by intersecting with the old points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Filter Topology Space

variable (G : Graph)

theorem edges_of_extent (h : ∀ S : Set G.Space, ¬S.Countable → ∃ x, AccPt x (𝓟 S)) :
    Countable G.Edge := by
  have hc (n) : (G.low n).Countable := by
    refine countableExtent_iff.mp h _ (G.low_closed (Subset.refl _)) (G.nodes_discrete ?_)
    rintro _ ⟨e, i, rfl, _⟩
    exact ⟨e, i, rfl⟩
  have h₁ : (range fun e : G.Edge ↦ node e false).Countable := by
    apply (countable_iUnion hc).mono
    rintro _ ⟨e, rfl⟩
    exact mem_iUnion.mpr ⟨G.level e + 1, e, false, rfl, Nat.lt_succ_self _⟩
  have := h₁.to_subtype
  exact (show Function.Injective (rangeFactorization fun e : G.Edge ↦ node e false) from
    fun _ _ h ↦ (node.inj (congrArg Subtype.val h)).1).countable

theorem extent (hs : G.base.Selective) (h : Countable G.Edge) :
    ∀ S : Set G.Space, ¬S.Countable → ∃ x, AccPt x (𝓟 S) := by
  refine countableExtent_iff.mpr fun S hc hd ↦ ?_
  have h₁ := countableExtent_iff.mp (G.base.extent hs) _ (hc.preimage G.continuous_old)
    (hd.preimage G.continuous_old.continuousOn G.old_embedding.injective)
  apply ((h₁.image old).union (countable_range
    (fun p : G.Edge × Bool ↦ node p.1 p.2))).mono
  intro x hx
  cases x with
  | old x => exact Or.inl (mem_image_of_mem _ hx)
  | node e i => exact Or.inr ⟨(e, i), rfl⟩

theorem extent_iff (hs : G.base.Selective) :
    (∀ S : Set G.Space, ¬S.Countable → ∃ x, AccPt x (𝓟 S)) ↔ Countable G.Edge :=
  ⟨G.edges_of_extent, G.extent hs⟩

theorem edge_cutoffs (h : Countable G.Edge) : G.Cutoffs := by
  refine G.cutoffs_of_countable (fun _ ↦ 0) fun a ↦ ?_
  apply ((countable_range fun e : G.Edge ↦ e.val.1).union
    (countable_range fun e : G.Edge ↦ e.val.2)).mono
  rintro _ ⟨e, _, b, _, _⟩
  rcases b with rfl | rfl
  · exact Or.inl (mem_range_self e)
  exact Or.inr (mem_range_self e)

end TopologyByExample.IncidentTwins.Graph
