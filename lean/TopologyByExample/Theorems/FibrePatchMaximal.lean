/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Zorn
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Countable maximal sets for closed relations

On a closed set of countable extent a closed relation avoiding the
diagonal has only countable cliques. Maximality can then be used
to find countably many separating tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SquareExtent

open Set Filter Topology

variable {X : Type*}

/-- Maximality with respect to a pairwise relation in a given subset. -/
theorem maximal_pairwise (K : Set X) (R : X → X → Prop) :
    ∃ E, Maximal (fun E : Set X ↦ E ⊆ K ∧ E.Pairwise R) E := by
  apply zorn_subset {E | E ⊆ K ∧ E.Pairwise R}
  intro C hc hh
  refine ⟨⋃₀ C, ⟨sUnion_subset fun _ h ↦ (hc h).1, ?_⟩, fun _ ↦ subset_sUnion_of_mem⟩
  rintro x ⟨A, ha, hx⟩ y ⟨B, hb, hy⟩ hne
  obtain rfl | h := eq_or_ne A B
  · exact (hc ha).2 hx hy hne
  rcases hh ha hb h with he | he
  · exact (hc hb).2 (he hx) hy hne
  exact (hc ha).2 hx (he hy) hne

variable [TopologicalSpace X] [T1Space X]

theorem countable_pairwise (h : ∀ S : Set X, ¬S.Countable → ∃ x, AccPt x (𝓟 S))
    {K E : Set X} (hc : IsClosed K) {R : X → X → Prop} (hr : IsClosed {p : X × X | R p.1 p.2})
    (hd : ∀ x ∈ K, ¬R x x) (hs : E ⊆ K) (he : E.Pairwise R) : E.Countable := by
  by_contra hn
  obtain ⟨x, hx⟩ := h E hn
  have hm : x ∈ K := by
    apply closure_minimal hs hc
    apply mem_closure_iff_nhds.mpr
    intro U hu
    obtain ⟨y, hy, _⟩ := accPt_iff_nhds.mp hx U hu
    exact ⟨y, hy⟩
  obtain ⟨U, V, hu, hv, hxU, hxV, hh⟩ := isOpen_prod_iff.mp hr.isOpen_compl x x (hd x hm)
  obtain ⟨y, ⟨hy, hyE⟩, hne⟩ := accPt_iff_nhds.mp hx U (hu.mem_nhds hxU)
  have hx' : x ∈ V ∩ {y}ᶜ := ⟨hxV, Ne.symm hne⟩
  obtain ⟨z, ⟨⟨hz, hzy⟩, hzE⟩, _⟩ := accPt_iff_nhds.mp hx _
    ((hv.inter isClosed_singleton.isOpen_compl).mem_nhds hx')
  exact hh (show (y, z) ∈ U ×ˢ V from ⟨hy, hz⟩) (he hyE hzE (Ne.symm hzy))

end TopologyByExample.SquareExtent
