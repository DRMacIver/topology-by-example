/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Theorems.UltranormalClopenBases

/-!
# Countable bases of compact open sets

Over a Hausdorff space such a base yields local compactness and clopen
separation for arbitrary disjoint closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwoPointExtension

open Set Filter Topology TopologicalSpace

universe u

/-- A countable base of compact open subsets. -/
def HasBase (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ B : Set (Set X), B.Countable ∧ IsTopologicalBasis B ∧ ∀ U ∈ B, IsCompact U

variable {X : Type u} [TopologicalSpace X]

theorem HasBase.second (h : HasBase X) : SecondCountableTopology X := by
  obtain ⟨_, hc, hb, -⟩ := h
  exact hb.secondCountableTopology hc

theorem HasBase.localCompact (h : HasBase X) : WeaklyLocallyCompactSpace X := by
  obtain ⟨B, -, hb, hk⟩ := h
  constructor
  intro x
  obtain ⟨U, hu, hx, -⟩ := hb.exists_subset_of_mem_open (mem_univ x) isOpen_univ
  exact ⟨U, hk _ hu, (hb.isOpen hu).mem_nhds hx⟩

theorem HasBase.zero [T2Space X] (h : HasBase X) : ZeroDimensionalSpace X := by
  obtain ⟨B, -, hb, hk⟩ := h
  exact .of_isTopologicalBasis (fun _ hu ↦ ⟨(hk _ hu).isClosed, hb.isOpen hu⟩) hb

theorem hasBase (X : Type u) [TopologicalSpace X] [SecondCountableTopology X]
    [ZeroDimensionalSpace X] [WeaklyLocallyCompactSpace X] : HasBase X := by
  have hb : IsTopologicalBasis {U : Set X | IsCompact U ∧ IsClopen U} := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hu ↦ hu.2.isOpen) fun x U hx hu ↦ ?_
    obtain ⟨V, hv, ho, hy, hs⟩ := exists_isCompact_isClopen_mem_of_isOpen hu hx
    exact ⟨V, ⟨hv, ho⟩, hy, hs⟩
  obtain ⟨B, hs, hc, ht⟩ := hb.exists_countable
  exact ⟨B, hc, ht, fun _ hu ↦ (hs hu).1⟩

theorem HasBase.separate [T2Space X] (h : HasBase X) : UltranormalSpace X := by
  have := h.second
  obtain ⟨B, -, hb, hk⟩ := h
  apply UltranormalSpace.of_countable_clopen_unions
  intro U hu
  obtain ⟨S, hs, hc, he⟩ := hb.exists_countable_biUnion_of_isOpen hu
  rcases S.eq_empty_or_nonempty with rfl | hn
  · exact ⟨fun _ ↦ ∅, fun _ ↦ isClopen_empty, by simp [he]⟩
  obtain ⟨f, hf⟩ := hc.exists_eq_range hn
  refine ⟨f, fun n ↦ ?_, ?_⟩
  · have hm := hs (hf.symm.subset (mem_range_self n))
    exact ⟨(hk _ hm).isClosed, hb.isOpen hm⟩
  simp [he, hf]

end TopologyByExample.TwoPointExtension
