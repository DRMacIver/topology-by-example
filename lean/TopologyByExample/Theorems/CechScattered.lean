/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CechCantor
public import TopologyByExample.Theorems.ProjectiveScattered
public import TopologyByExample.Theorems.DeltaSetSpaceCompact
import TopologyByExample.Theorems.CompactSplitting
import TopologyByExample.Theorems.ScatteredImages

/-!
# Testing scatteredness on compact subspaces of Čech-complete spaces

A non-scattered Čech-complete space contains a compact subspace mapping
onto Cantor space. This transfers several obstructions to the existence
of a non-scattered compactum to Čech-complete spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.CechCompleteSpace

variable {X : Type*} [TopologicalSpace X] [h : CechCompleteSpace X]

/-- In a Čech-complete space, compact subspaces detect scatteredness. -/
theorem scattered_of_compact_subspaces (hs : ∀ K : Set X, IsCompact K → ScatteredSpace K) :
    ScatteredSpace X := by
  by_contra hn
  obtain ⟨K, hk, f, hf, hsurj⟩ := exists_compact_surjection hn
  have := isCompact_iff_compactSpace.mp hk
  have := hs K hk
  exact ContainsCantorSet.not_scattered_cantor
    (ScatteredSpace.of_continuous_surjective hf hsurj)

/-- Čech-complete spaces of cardinality less than the continuum are scattered. -/
theorem scattered_of_small (hc : #X < 𝔠) : ScatteredSpace X := by
  have := h.t35
  apply scattered_of_compact_subspaces
  intro K hk
  have := isCompact_iff_compactSpace.mp hk
  exact CompactSplitting.scattered ((mk_subtype_le (fun x : X ↦ x ∈ K)).trans_lt hc)

/-- A Čech-complete space with only countable compact sets is scattered. -/
theorem scattered_of_compactSetsCountable (hc : CompactSetsCountable X) :
    ScatteredSpace X := by
  have := h.t35
  apply scattered_of_compact_subspaces
  intro K hk
  have := isCompact_iff_compactSpace.mp hk
  have : Countable K := (hc K hk).to_subtype
  exact CompactSplitting.scattered (mk_le_aleph0.trans_lt aleph0_lt_continuum)

/-- Čech-complete Δ-spaces are scattered. -/
theorem scattered_of_deltaSetSpace (hd : DeltaSetSpace X) : ScatteredSpace X := by
  have := h.t35
  apply scattered_of_compact_subspaces
  intro K hk
  have := isCompact_iff_compactSpace.mp hk
  have hdK : DeltaSetSpace K :=
    DeltaSetSpace.of_injective continuous_subtypeVal Subtype.val_injective hd
  exact hdK.scattered

/-- A projectively Rothberger Čech-complete space is scattered. -/
theorem scattered_of_projectivelyRothberger (hr : ProjectivelyRothberger X) :
    ScatteredSpace X := by
  have := h.t35
  exact scattered_of_compact_subspaces fun _ hk ↦ hr.compact_scattered hk

end TopologyByExample.CechCompleteSpace
