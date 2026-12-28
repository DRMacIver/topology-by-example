/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecCategory
public import TopologyByExample.Theorems.ClosedRetracts

/-!
# Countable sets in crowded nodec almost P-spaces

A countable set of nonisolated points has a dense Gδ complement.
In an almost P-space this complement also has dense interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X] [T1Space X]

/-- Any countable set of nonisolated points in a nodec T₁ almost P-space is closed. -/
theorem closed_of_nonisolated (h : NodecSpace X) (ha : AlmostPSpace X)
    {S : Set X} (hc : S.Countable) (hn : ∀ x ∈ S, ¬IsOpen ({x} : Set X)) :
    IsClosed S := by
  have := h.baire_of_almostP ha
  have ho (x : X) (_ : x ∈ S) : IsOpen ({x} : Set X)ᶜ :=
    isClosed_singleton.isOpen_compl
  have hd : Dense (interior Sᶜ) := by
    rw [show Sᶜ = ⋂ x ∈ S, ({x} : Set X)ᶜ from by ext; simp; grind]
    exact ha.dense_interior (IsGδ.biInter_of_isOpen hc ho)
      (dense_biInter_of_isOpen ho hc fun x hx ↦
        dense_compl_singleton_iff_not_open.mpr (hn x hx))
  rw [interior_compl] at hd
  exact h S (interior_eq_empty_iff_dense_compl.mpr hd)

/-- In particular, in the absence of isolated points all countable sets are closed. -/
theorem countableSetsClosed_of_almostP (h : NodecSpace X) (ha : AlmostPSpace X)
    (hn : ¬HasIsolatedPoint X) : CountableSetsClosed X :=
  ⟨fun _ hc ↦ h.closed_of_nonisolated ha hc fun x _ ho ↦ hn ⟨x, ho⟩⟩

end TopologyByExample.NodecSpace
