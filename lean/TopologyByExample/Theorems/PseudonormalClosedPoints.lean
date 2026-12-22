/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.MetaLindelofPoints
public import TopologyByExample.Theorems.SeparationMore
import Mathlib.Tactic.TypeStar

/-!
# Pseudonormality and closed points

A closed point in a pseudonormal Alexandrov space has a least neighbourhood
that is both open and closed. Without any closed points, a countably
metacompact T₀ space has no nonempty countable closed set to separate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a connected pseudonormal Alexandrov space any closed point is focal. -/
theorem hasFocalPoint_of_alexandrov_pseudonormal [AlexandrovDiscrete X] [PreconnectedSpace X]
    [PseudonormalSpace X] [HasClosedPoint X] : HasFocalPoint X := by
  obtain ⟨x, hx⟩ := HasClosedPoint.exists_isClosed (X := X)
  have ho : IsOpen (nhdsKer ({x} : Set X)) := isOpen_nhdsKer
  obtain ⟨U, V, hu, hv, hxu, hvx, hd⟩ := PseudonormalSpace.out
    (countable_singleton x) hx ho.isClosed_compl (disjoint_compl_right.mono_left subset_nhdsKer)
  have hc : IsClosed (nhdsKer ({x} : Set X)) := by
    have he : (nhdsKer ({x} : Set X))ᶜ = V :=
      Subset.antisymm hvx fun _ hy h ↦ disjoint_left.mp hd (nhdsKer_minimal hxu hu h) hy
    exact isOpen_compl_iff.mp (he.symm ▸ hv)
  have hall := IsClopen.eq_univ ⟨hc, ho⟩ ((singleton_nonempty x).mono subset_nhdsKer)
  exact ⟨x, fun y ↦ mem_nhdsKer_singleton.mp (hall.symm ▸ mem_univ y)⟩

/-- In a countably metacompact T₀ space, any nonempty countable closed subset
contains a point closed in the ambient space. -/
theorem hasClosedPoint_of_countablyMetacompact_countable_closed [T0Space X]
    [CountablyMetacompactSpace X] {s : Set X} (hc : s.Countable) (hs : IsClosed s)
    (hn : s.Nonempty) : ∃ x ∈ s, IsClosed ({x} : Set X) := by
  obtain ⟨x, hx⟩ := hn
  have hsub := closure_minimal (singleton_subset_iff.mpr hx) hs
  have hk := (hc.mono hsub).isLindelof.isCompact
    (isCountablyCompact_closure_singleton_of_countablyMetacompact x)
  obtain ⟨y, hy, hp⟩ := closedPoint_of_compact_closure_singleton x hk
  exact ⟨y, hsub hy, hp⟩

/-- Pseudonormality is automatic in the absence of countable nonempty closed sets. -/
theorem pseudonormal_of_t0_countablyMetacompact_noClosedPoint [T0Space X]
    [CountablyMetacompactSpace X] (h : ¬ HasClosedPoint X) : PseudonormalSpace X := by
  constructor
  intro s t hc hs _ _
  rcases s.eq_empty_or_nonempty with rfl | hn
  · exact SeparatedNhds.empty_left t
  obtain ⟨x, -, hx⟩ := hasClosedPoint_of_countablyMetacompact_countable_closed hc hs hn
  exact (h ⟨x, hx⟩).elim

end TopologyByExample
