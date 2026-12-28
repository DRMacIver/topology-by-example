/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteCellularity
public import TopologyByExample.Theorems.SelectionConsequences
import Mathlib.Tactic.TypeStar

/-!
# Dense compact sets from finitely many irreducible components

One compact neighbourhood per irreducible component suffices to find
a dense compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CountablyManyRegularOpenSets

variable {X : Type*} [TopologicalSpace X] [h : CountablyManyRegularOpenSets X]
  [WeaklyLocallyCompactSpace X]

/-- A compact neighbourhood at a point of an irreducible component is
dense along the entire component. -/
theorem dense_compact : ∃ K : Set X, IsCompact K ∧ Dense K := by
  have : Finite (irreducibleComponents X) :=
    (countablyManyRegularOpenSets_iff_components.mp h).to_subtype
  choose x hx using fun Z : irreducibleComponents X ↦ Z.property.1.1
  choose K hk hm using fun Z ↦ exists_compact_mem_nhds (x Z)
  refine ⟨_, isCompact_iUnion hk, dense_iff_inter_open.mpr fun U hu hn ↦ ?_⟩
  obtain ⟨y, hy⟩ := hn
  let Z : irreducibleComponents X :=
    ⟨irreducibleComponent y, irreducibleComponent_mem_irreducibleComponents y⟩
  obtain ⟨V, hs, hv, hh⟩ := mem_nhds_iff.mp (hm Z)
  obtain ⟨z, -, hzu, hzv⟩ := Z.property.1.2 _ _ hu hv ⟨y, mem_irreducibleComponent, hy⟩
    ⟨x Z, hx Z, hh⟩
  exact ⟨z, hzu, mem_iUnion.mpr ⟨Z, hs hzv⟩⟩

/-- Weak local compactness suffices for countable pracompactness
in the presence of finite cellularity. -/
theorem countablyPracompact : CountablyPracompactSpace X := by
  obtain ⟨_, hk, hd⟩ := dense_compact (X := X)
  exact .of_compact_dense hk hd

end TopologyByExample.CountablyManyRegularOpenSets
