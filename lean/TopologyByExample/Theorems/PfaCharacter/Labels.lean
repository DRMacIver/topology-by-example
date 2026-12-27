/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCharacter.Regions

/-!
# Marked points in closed Gδ sets

A label singles out a point and a further region for all later points, separated from a
neighbourhood of the first point. Such a split is possible precisely where regions cannot
be singletons.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PfaCharacter

open Set Topology TopologicalSpace OrdinalCombinatorics CompactHausdorff

variable {X : Type} [TopologicalSpace X]

/-- No point of the space is a Gδ. -/
def NoSingleton (X : Type) [TopologicalSpace X] : Prop := ∀ x : X, ¬ IsGδ ({x} : Set X)

/-- The geometric information carried by a marked point. -/
structure Label (X : Type) [TopologicalSpace X] where
  /-- Ordinal used to order the marks in a chain. -/
  index : OrdinalCombinatorics.OmegaOne
  /-- Current nonempty closed Gδ set. -/
  base : Region X
  /-- The point represented by this label. -/
  x : X
  /-- Region reserved for all future marks. -/
  future : Region X
  /-- The mark belongs to the current region. -/
  mem : x ∈ base.val
  /-- The reserved region is inside the current one. -/
  sub : future ≤ base
  /-- The mark misses the reserved region. -/
  outside : x ∉ future.val

variable [CompactSpace X] [T2Space X]

theorem NoSingleton.label (h : NoSingleton X) (B : Region X)
    (i : OrdinalCombinatorics.OmegaOne) : ∃ y : Label X, y.base = B ∧ y.index = i := by
  obtain ⟨x, hx⟩ := B.property.1
  have hsub : ¬ B.val ⊆ {x} := by
    intro hs
    have he := Subset.antisymm hs (singleton_subset_iff.2 hx)
    exact h x (he ▸ B.property.2.2)
  obtain ⟨z, hz, hn⟩ := not_subset.mp hsub
  obtain ⟨E, he, he'⟩ := B.shrink isClosed_singleton.isOpen_compl ⟨z, hz, hn⟩
  exact ⟨⟨i, B, x, E, hx, he, fun hx ↦ he' hx rfl⟩, rfl, rfl⟩

namespace Label

theorem exists_U (y : Label X) :
    ∃ U, IsOpen U ∧ y.x ∈ U ∧ closure U ⊆ y.future.valᶜ :=
  by
    obtain ⟨K, hk, hc, hs⟩ := exists_mem_nhds_isClosed_subset
      (y.future.property.2.1.isOpen_compl.mem_nhds y.outside)
    exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hk,
      (closure_minimal interior_subset hc).trans hs⟩

/-- A neighbourhood with closure missing the reserved region. -/
def U (y : Label X) : Set X := y.exists_U.choose

theorem isOpen_U (y : Label X) : IsOpen y.U := y.exists_U.choose_spec.1

theorem mem_U (y : Label X) : y.x ∈ y.U := y.exists_U.choose_spec.2.1

theorem disjoint_U (y : Label X) : Disjoint (closure y.U) y.future.val :=
  disjoint_left.2 fun _ hx ↦ y.exists_U.choose_spec.2.2 hx

end Label

end TopologyByExample.PfaCharacter
