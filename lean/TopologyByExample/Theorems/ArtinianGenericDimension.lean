/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianGenericRoot
import all TopologyByExample.Theorems.ArtinianAttachmentProduct

/-!
# Separation and dimension above a common lower summand

Each arm can be tested against the other. A small closed subset
prevents pseudonormality. Two disjoint nonempty closed subsets
give three in the whole space, violating the dimension bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.GenericRoot

open ArtinianEnds End

universe u

variable {X Z U V : Type u} [TopologicalSpace X] [TopologicalSpace Z]
  [TopologicalSpace U] [TopologicalSpace V]

private theorem ultra_of_closed_arm (hd : DimAtMostOneSpace X)
    (i : U → X) (hi : IsClosedEmbedding i) (C : Set X) (hc : IsClosed C)
    (he : Disjoint (range i) C) (p : X) (hp : ∀ u, p ⤳ i u) (hw : ∃ x ∈ C, p ⤳ x) :
    UltraconnectedSpace U := by
  rw [ultraconnectedSpace_iff_exists_specializes]
  intro u v
  by_contra hn
  have hab : Disjoint (i '' closure {u}) (i '' closure {v}) := by
    rw [disjoint_left]
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, heq⟩
    obtain rfl := hi.injective heq
    exact hn ⟨_, specializes_iff_mem_closure.mpr ha, specializes_iff_mem_closure.mpr hb⟩
  exact ChainAttachment.three (hi.isClosedMap _ isClosed_closure)
    (hi.isClosedMap _ isClosed_closure) hc hab (he.mono_left (image_subset_range _ _))
    (he.mono_left (image_subset_range _ _)) p
    ⟨_, mem_image_of_mem _ (subset_closure (mem_singleton _)), hp u⟩
    ⟨_, mem_image_of_mem _ (subset_closure (mem_singleton _)), hp v⟩ hw hd

variable [Nonempty Z] [Nonempty U] [Nonempty V]

/-- The dimension bound holds exactly for two ultraconnected arms. -/
theorem dimension_iff : DimAtMostOneSpace (End Z (U ⊕ V)) ↔
    UltraconnectedSpace U ∧ UltraconnectedSpace V := by
  constructor
  · intro h
    have hl : IsClosedEmbedding (high ∘ Sum.inl : U → End Z (U ⊕ V)) := high_closed.comp .inl
    have hr : IsClosedEmbedding (high ∘ Sum.inr : V → End Z (U ⊕ V)) := high_closed.comp .inr
    let p : End Z (U ⊕ V) := low (Classical.arbitrary Z)
    have hd := arms_disjoint Z U V
    exact ⟨ultra_of_closed_arm h _ hl _ hr.isClosed_range hd p (fun _ ↦ across _ _)
      ⟨_, mem_range_self (Classical.arbitrary V), across _ _⟩,
      ultra_of_closed_arm h _ hr _ hl.isClosed_range hd.symm p (fun _ ↦ across _ _)
      ⟨_, mem_range_self (Classical.arbitrary U), across _ _⟩⟩
  rintro ⟨_, _⟩
  exact split_dimension

/-- Pseudonormality holds exactly when neither arm contains a nonempty
countable closed set. -/
theorem pseudo_iff : PseudonormalSpace (End Z (U ⊕ V)) ↔
    (∀ K : Set U, IsClosed K → K.Nonempty → ¬K.Countable) ∧
    (∀ K : Set V, IsClosed K → K.Nonempty → ¬K.Countable) := by
  constructor
  · intro h
    let l : U → End Z (U ⊕ V) := high ∘ Sum.inl
    let r : V → End Z (U ⊕ V) := high ∘ Sum.inr
    have hl : IsClosedEmbedding l := high_closed.comp .inl
    have hr : IsClosedEmbedding r := high_closed.comp .inr
    let z := Classical.arbitrary Z
    have hd := arms_disjoint Z U V
    constructor
    · rintro K hk ⟨u, hu⟩ hc
      obtain ⟨_, _, ha, hb, hf, hg, he⟩ := h.out (hc.image l) (hl.isClosedMap _ hk)
        hr.isClosed_range (hd.mono_left (image_subset_range _ _))
      exact disjoint_left.mp he ((across z _).mem_open ha (hf (mem_image_of_mem _ hu)))
        ((across z _).mem_open hb (hg (mem_range_self (Classical.arbitrary V))))
    rintro K hk ⟨v, hv⟩ hc
    obtain ⟨_, _, ha, hb, hf, hg, he⟩ := h.out (hc.image r) (hr.isClosedMap _ hk)
      hl.isClosed_range (hd.symm.mono_left (image_subset_range _ _))
    exact disjoint_left.mp he ((across z _).mem_open ha (hf (mem_image_of_mem _ hv)))
      ((across z _).mem_open hb (hg (mem_range_self (Classical.arbitrary U))))
  rintro ⟨hu, hv⟩
  have hs : ∀ K : Set (U ⊕ V), IsClosed K → K.Nonempty → ¬K.Countable := by
    rintro K hk ⟨u | v, he⟩ hc
    · exact hu _ (hk.preimage continuous_inl) ⟨u, he⟩ (hc.preimage Sum.inl_injective)
    exact hv _ (hk.preimage continuous_inr) ⟨v, he⟩ (hc.preimage Sum.inr_injective)
  refine ⟨fun D E hc hd _ _ ↦ ?_⟩
  have h' : D = ∅ := by
    by_contra hn
    exact uncountableClosed_iff.mpr hs _ hd (ne_empty_iff_nonempty.mp hn) hc
  rw [h']
  exact ⟨∅, univ, isOpen_empty, isOpen_univ, subset_rfl, subset_univ _, empty_disjoint _⟩

end TopologyByExample.GenericRoot
