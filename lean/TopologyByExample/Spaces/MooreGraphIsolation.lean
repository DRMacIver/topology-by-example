/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphTwoSets
public import TopologyByExample.Spaces.MooreGraphSize
public import TopologyByExample.Theorems.SeparationMore

/-!
# Cutoffs isolating small vertex families

Thresholds on the entire graph may be chosen to separate each vertex in
a given set from every other vertex. For countable sets of vertices this
condition implies pseudonormality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Data

open Set Cardinal Space

variable {V : Type} (A : Data V)

/-- The cutoffs apply to every edge touching the specified set. -/
def Isolates (S : Set V) (f : V → ℕ) : Prop :=
  ∀ e : A.Edge, e.left ∈ S ∨ e.right ∈ S → e.l < f e.left ∨ e.r < f e.right

variable {A} {S T : Set V} {f : V → ℕ}

theorem Isolates.separated (h : A.Isolates S f) : A.Separated S :=
  ⟨f, fun e hx _ ↦ h e (.inl hx)⟩

theorem Isolates.across (h : A.Isolates S f) (hd : Disjoint S T) :
    A.Across S T := by
  refine ⟨f, f, fun x hx y hy ↦ disjoint_left.mpr ?_⟩
  have hn : x ≠ y := fun he ↦ disjoint_left.mp hd hx (he.symm ▸ hy)
  rintro (z | e) hp hq
  · exact hn ((vertex_mem_star.mp hp).symm.trans (vertex_mem_star.mp hq))
  rcases Edge.ends hn (edge_mem_star.mp hp) (edge_mem_star.mp hq) with
    ⟨rfl, rfl, hl, hr⟩ | ⟨rfl, rfl, hl, hr⟩
  · exact (h e (.inl hx)).elim hl.not_gt hr.not_gt
  exact (h e (.inr hx)).elim hl.not_gt hr.not_gt

/-- Isolation of countable vertex sets suffices for pseudonormality. -/
theorem pseudonormal_of_isolates (h : ∀ S : Set V, #S ≤ ℵ₀ → ∃ f, A.Isolates S f) :
    PseudonormalSpace A.Space := by
  refine ⟨fun Y Z hs hy hz hd ↦ (separatedNhds_iff hy hz hd).mpr ?_⟩
  obtain ⟨f, hf⟩ := h _ ((A.mk_labels_le Y).trans hs.le_aleph0)
  exact hf.across (labels_disjoint hd)

end TopologyByExample.MooreGraphs.Data
