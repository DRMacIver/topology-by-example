/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaLabels.Tests
import TopologyByExample.Theorems.BanachCK.DerivedImages
import all TopologyByExample.Theorems.CantorBendixsonRank

/-!
# The Cantor–Bendixson height of a labelled space

The first derivative is contained in the space of labels. It fills
that space if every isolated label is used. Thus one can arrange
for the entire Cantor–Bendixson sequence to be shifted by one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha.Labels.Model

variable {X K : Type*} [TopologicalSpace X] [TopologicalSpace K]
  {e : K → X} {g : ℕ → K} {W : Kind → Set (Set ℕ)} {n : ℕ}

theorem layers (h : Model e g W) (n : ℕ) :
    cbDerivedSetIter (n + 1) univ ⊆ e '' cbDerivedSetIter n univ := by
  induction n with
  | zero => rw [cbDerivedSetIter, image_univ]; exact h.derivative
  | succ n ih =>
    exact (cbDerivedSet_mono ih).trans (cbDerivedSet_image_subset h.embedding.isClosedMap
      (isClosed_cbDerivedSetIter isClosed_univ n))

theorem height (h : Model e g W) (he : cbDerivedSetIter n (univ : Set K) = ∅) :
    cbDerivedSetIter (n + 1) (univ : Set X) = ∅ := by
  have hs := h.layers n
  rw [he, image_empty] at hs
  exact eq_empty_of_subset_empty hs

theorem layers_eq (h : Model e g W) (hg : ∀ t, IsOpen ({t} : Set K) → t ∈ range g)
    (n : ℕ) : cbDerivedSetIter (n + 1) univ = e '' cbDerivedSetIter n univ := by
  refine Subset.antisymm (h.layers n) ?_
  induction n with
  | zero =>
    rintro _ ⟨t, _, rfl⟩
    by_contra hn
    have ho := not_mem_cbDerivedSet_univ_iff_isOpen_singleton.mp hn
    have ht : IsOpen ({t} : Set K) := by
      rw [← preimage_image_eq {t} h.embedding.injective, image_singleton]
      exact ho.preimage h.embedding.continuous
    obtain ⟨i, rfl⟩ := hg t ht
    exact h.active i ho
  | succ n ih =>
    have he := mapsTo_cbDerivedSetIter h.embedding.continuous h.embedding.injective
      (mapsTo_image e (cbDerivedSetIter n univ)) 1
    exact (image_subset_iff.mpr he).trans (cbDerivedSet_mono ih)

end TopologyByExample.Alpha.Labels.Model
