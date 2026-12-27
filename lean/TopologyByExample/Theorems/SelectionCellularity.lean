/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SelectionConsequences
public import TopologyByExample.Theorems.CompactBoundedCriteria
public import TopologyByExample.Theorems.FiniteCellularity
import Mathlib.Tactic.TypeStar

/-!
# Selection properties of spaces with finitely many irreducible components

A sequence of opens can be thinned to meet one irreducible component,
where each nonempty open trace is dense. Stronger witnesses are available
in some special cases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Finitely many irreducible components suffice for sequential pseudocompactness. -/
theorem CountablyManyRegularOpenSets.sequentiallyPseudocompact
    [h : CountablyManyRegularOpenSets X] : SequentiallyPseudocompactSpace X := by
  intro U ho hn
  have hf := countablyManyRegularOpenSets_iff_components.mp h
  have hi : ∃ᶠ n in atTop, ∃ Z ∈ irreducibleComponents X, (Z ∩ U n).Nonempty := by
    refine (Eventually.of_forall fun n ↦ ?_).frequently
    obtain ⟨x, hx⟩ := hn n
    exact ⟨_, irreducibleComponent_mem_irreducibleComponents x, x, mem_irreducibleComponent, hx⟩
  obtain ⟨Z, hz, hm⟩ := hf.frequently_exists.mp hi
  obtain ⟨φ, hφ, hh⟩ := extraction_of_frequently_atTop hm
  obtain ⟨x, hx⟩ := hz.1.1
  refine ⟨x, φ, hφ, fun V hv ↦ Eventually.of_forall fun n ↦ ?_⟩
  obtain ⟨A, hav, ha, hxa⟩ := mem_nhds_iff.mp hv
  obtain ⟨y, -, hy, hy'⟩ := hz.1.2 A _ ha (ho _) ⟨x, hx, hxa⟩ (hh n)
  exact ⟨y, hav hy, hy'⟩

/-- The same dense compact set supplied by countable π-weight gives a dense witness. -/
theorem CompactBoundedSpace.countablyPracompact [CountablePiWeight X]
    (h : CompactBoundedSpace X) : CountablyPracompactSpace X := by
  obtain ⟨D, hd, hh⟩ := h.compact_dense
  exact .of_compact_dense hd hh

/-- Artinian spaces are compact-bounded. -/
theorem ArtinianSpace.compactBounded [ArtinianSpace X] : CompactBoundedSpace X := by
  obtain ⟨D, -, hf, hd⟩ := finite_dense (univ : Set X)
  exact .of_compact_dense hf.isCompact fun x ↦ hd (mem_univ x)

/-- The generic point meets every nonempty open set. -/
theorem HasGenericPoint.compactBounded [h : HasGenericPoint X] : CompactBoundedSpace X := by
  obtain ⟨p, hp⟩ := iff_dense.mp h
  exact .of_compact_dense isCompact_singleton hp

/-- The saturation gives a compact set meeting every nonempty open. -/
theorem HereditarilyConnectedSpace.compactBounded [HereditarilyConnectedSpace X] :
    CompactBoundedSpace X := by
  rcases isEmpty_or_nonempty X with h | ⟨⟨x⟩⟩
  · exact fun _ _ hn ↦ isEmptyElim (hn 0).choose
  exact .of_compact_dense (IsCompact.saturation isCompact_singleton) (dense_saturation x)

end TopologyByExample
