/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Irreducible

/-!
# Countable open sets in hyperconnected spaces with a dispersion set

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DispersionHyperconnected

noncomputable section

variable {X : Type*} [TopologicalSpace X] [PreirreducibleSpace X]
    [h : HasCountableDispersionSet X]

/-- If the complement of a countable dispersion set is dense it has at most
one point. Otherwise the dispersion set itself contains a nonempty open set. -/
theorem small_open [Nonempty X] : ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ U.Countable := by
  obtain ⟨D, hd, ht⟩ := h.exists_set
  by_cases he : Dense Dᶜ
  · have hi : IsPreirreducible Dᶜ := isPreirreducible_iff_closure.mp (by
      rw [he.closure_eq]
      exact PreirreducibleSpace.isPreirreducible_univ)
    have hc := (ht _ Subset.rfl hi.isPreconnected).countable
    exact ⟨univ, isOpen_univ, univ_nonempty, by simpa using hd.union hc⟩
  · rw [dense_iff_inter_open] at he
    push Not at he
    obtain ⟨U, hu, hn, he⟩ := he
    exact ⟨U, hu, hn, hd.mono fun x hx ↦ by
      by_contra h'
      exact Set.ne_empty_iff_nonempty.mpr (show (U ∩ Dᶜ).Nonempty from ⟨x, hx, h'⟩) he⟩

/-- Homogeneity transports one such neighbourhood to every point. -/
theorem locally_countable [hg : HomogeneousSpace X] : LocallyCountableSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have : Nonempty X := ⟨x⟩
  obtain ⟨U, hu, ⟨y, hy⟩, hc⟩ := small_open (X := X)
  obtain ⟨e, rfl⟩ := hg.out y x
  exact ⟨e '' U, (e.isOpenMap _ hu).mem_nhds (mem_image_of_mem _ hy), hc.image e⟩

end

end TopologyByExample.DispersionHyperconnected
