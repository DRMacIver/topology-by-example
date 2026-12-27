/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarCoverControl
public import TopologyByExample.Theorems.StarCoverBasics
public import TopologyByExample.Theorems.GenericPoints
public import Mathlib.Topology.Compactness.SigmaCompact
import Mathlib.Tactic.TypeStar

/-!
# Products with compact and σ-compact factors

The compact section argument gives family selections on products with
compact factors. A suitable dense set in the second factor gives point
selections as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarCover

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y] {b : ClosureCoverSize}

/-- A generic point gives a singleton star selection. -/
theorem StronglyStarCompact.of_generic [h : HasGenericPoint X] : StronglyStarCompact X := by
  obtain ⟨x, hx⟩ := HasGenericPoint.iff_dense.mp h
  exact .of_dense (finite_singleton x) hx

/-- A compact second factor preserves both forms of family selection. -/
theorem FamilyStar.prod_compact [CompactSpace Y] (h : FamilyStar b X) :
    FamilyStar b (X × Y) := by
  intro 𝒰 ho hc
  obtain ⟨S, hs, hb, he⟩ := h.compact_section isCompact_univ ho hc
  exact ⟨S, hs, hb, eq_univ_of_forall fun p ↦ he p.1 p.2 (mem_univ _)⟩

/-- Compact factors with a suitable dense set preserve point selections. -/
theorem PointStar.prod_compact_dense [CompactSpace Y] (h : PointStar b X) {D : Set Y}
    (hd : b.Small D) (hd' : Dense D) : PointStar b (X × Y) := by
  intro 𝒰 ho hc
  obtain ⟨A, ha, he⟩ := h.compact_section isCompact_univ hd hd' ho hc
  exact ⟨A, ha, eq_univ_of_forall fun p ↦ he p.1 p.2 (mem_univ _)⟩

/-- Strong star-compactness is preserved by compact factors with a generic point. -/
theorem StronglyStarCompact.prod_generic [CompactSpace Y] [hy : HasGenericPoint Y]
    (h : StronglyStarCompact X) : StronglyStarCompact (X × Y) := by
  obtain ⟨y, hy⟩ := HasGenericPoint.iff_dense.mp hy
  exact PointStar.prod_compact_dense h (finite_singleton y) hy

/-- Strong star-Lindelöfness is preserved by compact separable factors. -/
theorem StronglyStarLindelof.prod_compact [CompactSpace Y] [SeparableSpace Y]
    (h : StronglyStarLindelof X) : StronglyStarLindelof (X × Y) := by
  obtain ⟨D, hd, hd'⟩ := exists_countable_dense Y
  exact PointStar.prod_compact_dense h hd hd'

/-- Countable family selections suffice over a countable union of compact factors. -/
theorem StarLindelof.prod_sigmaCompact [SigmaCompactSpace Y] (h : StarLindelof X) :
    StarLindelof (X × Y) := by
  intro 𝒰 ho hc
  choose S hs hb he using fun n ↦
    FamilyStar.compact_section h (isCompact_compactCovering Y n) ho hc
  have hf : (⋃ n, S n).Countable := countable_iUnion fun n ↦ hb n
  refine ⟨_, iUnion_subset hs, hf, eq_univ_of_forall fun p ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp
    (show p.2 ∈ ⋃ n, compactCovering Y n by rw [iUnion_compactCovering]; exact mem_univ _)
  exact star_mono (sUnion_mono (subset_iUnion S n)) (he n p.1 p.2 hn)

/-- Countable point selections suffice over a separable σ-compact factor. -/
theorem StronglyStarLindelof.prod_sigmaCompact [SigmaCompactSpace Y] [SeparableSpace Y]
    (h : StronglyStarLindelof X) : StronglyStarLindelof (X × Y) := by
  intro 𝒰 ho hc
  obtain ⟨D, hd, hd'⟩ := exists_countable_dense Y
  choose A ha he using fun n ↦
    PointStar.compact_section h (isCompact_compactCovering Y n) hd hd' ho hc
  have hf : (⋃ n, A n).Countable := countable_iUnion fun n ↦ ha n
  refine ⟨_, hf, eq_univ_of_forall fun p ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp
    (show p.2 ∈ ⋃ n, compactCovering Y n by rw [iUnion_compactCovering]; exact mem_univ _)
  exact star_mono (subset_iUnion A n) (he n p.1 p.2 hn)

end TopologyByExample.StarCover
