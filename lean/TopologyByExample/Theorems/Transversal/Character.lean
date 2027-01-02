/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Uniform
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.Transversal.Network
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaCsNetwork

/-!
# Countable cs*-character on countable subspaces suffices for both dichotomies

For the full dichotomy use finite unions of network members. For the
partial dichotomy first thin until the hit ideal agrees with the
infinite-intersection ideal. These two routes do not use any separation
hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha

open Transversal

variable {X : Type*} [TopologicalSpace X] {x : X}

/-- A sufficient condition for the partial dichotomy stated just in
terms of two row ideals. -/
theorem partialAt_of_coincidence
    (h : ∀ s, Rows x s → Pairwise (Disjoint on s) →
      ∃ t : ℕ → Set X, (∀ i, t i ⊆ s i) ∧ (∀ i, (t i).Infinite) ∧
        rowIdeal .infinite x t = rowIdeal .hit x t) :
    PartialAt x := by
  intro s hs hd hp
  obtain ⟨t, ht, hi, he⟩ := h s hs hd
  obtain ⟨A, ha, hc⟩ := hp t ht hi
  let I := {i | (t i ∩ A).Nonempty}
  have hm : I ∈ rowIdeal .hit x t := ⟨A, ha, fun _ hz ↦ hz⟩
  rw [← he] at hm
  obtain ⟨B, hb, hw⟩ := hm
  refine ⟨B, hb, (show I.Infinite from hc).mono ?_⟩
  exact fun i him ↦ (show (t i ∩ B).Infinite from hw i him).mono
    (inter_subset_inter (ht i) Subset.rfl)

/-- For a countable cs*-network it suffices to test it on each countable
support separately, with the network free to depend on the support. -/
theorem transversal_of_network
    (h : ∀ D : Set X, D.Countable → x ∈ D →
      ∃ L : Set (Set X), L.Countable ∧ NetworkOn x D L) :
    FullAt x ∧ PartialAt x := by
  have aux (s : ℕ → Set X) (hs : Rows x s) :
      ∃ (D : Set X) (L : Set (Set X)), (∀ i, s i ⊆ D) ∧ L.Countable ∧ NetworkOn x D L := by
    obtain ⟨L, hl, hw⟩ := h _ ((countable_iUnion fun i ↦ (hs i).1).insert x)
      (mem_insert _ _)
    exact ⟨_, L, fun i ↦ (subset_iUnion s i).trans (subset_insert _ _), hl, hw⟩
  constructor
  · intro s hs hd ht
    obtain ⟨D, L, her, hl, hw⟩ := aux s hs
    obtain ⟨A, ha, hc⟩ := HasFull.of_network ht hs hd her hl hw
    exact ⟨A, ha, all_infinite hc⟩
  apply partialAt_of_coincidence
  intro s hs hd
  obtain ⟨D, L, her, hl, hw⟩ := aux s hs
  obtain ⟨t, ht, hi, he⟩ := hw.coincide hl hs hd her
  exact ⟨t, ht, hi, he .infinite⟩

/-- Both dichotomies follow from countable cs*-character of the
countable subspaces. -/
theorem transversal_of_countable_subspaces (h : ∀ D : Set X, D.Countable → CountableCsStar D) :
    FullTransversalDichotomy X ∧ PartialTransversalDichotomy X := by
  have aux (x : X) := transversal_of_network (x := x) fun D hc hx ↦
    networkOn_of_subspace hx (h D hc)
  exact ⟨⟨fun x ↦ (aux x).1⟩, ⟨fun x ↦ (aux x).2⟩⟩

/-- Countable cs*-character implies both transversal dichotomies. -/
theorem CountableCsStar.transversal (h : CountableCsStar X) :
    FullTransversalDichotomy X ∧ PartialTransversalDichotomy X := by
  have aux (x : X) : FullAt x ∧ PartialAt x := by
    obtain ⟨L, hl, hw⟩ := h x
    exact transversal_of_network fun _ _ _ ↦
      ⟨L, hl, fun U hu hx A _ hi hc ↦ hw U hu hx A hi hc⟩
  exact ⟨⟨fun x ↦ (aux x).1⟩, ⟨fun x ↦ (aux x).2⟩⟩

end TopologyByExample.Alpha
