/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Rows
public import TopologyByExample.Theorems.CoreCube.Tubes
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Regular opens and locally closed points in a space with rows

Every regular open set contains the entire fibre of each site it contains.
At an active site, every neighbourhood contains a proper specialization.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CoreCube.Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

/-- A regular open set is determined by its trace on the base. -/
theorem regular_open_pullback {U : Set (Space A S T)} (hu : interior (closure U) = U) :
    foot ⁻¹' (base ⁻¹' U) = U := by
  have ho : IsOpen U := hu ▸ isOpen_interior
  apply Subset.antisymm
  · refine (interior_maximal ?_ (((open_iff.mp ho).trace).preimage continuous_foot)).trans hu.le
    intro x hx
    exact (foot_specializes x).mem_closed isClosed_closure (subset_closure hx)
  · exact (open_iff.mp ho).site

/-- No regular open set separates a site from a point of one of its rows. -/
theorem not_semiregularSpace : ¬ SemiregularSpace (Space A S T) := by
  intro h
  let r : A.Index := (A.p, 0)
  have hb : base A.p.val ∈ (range (row r : Option ℕ → Space A S T))ᶜ := by
    rintro ⟨i, hi⟩
    cases hi
  obtain ⟨U, hu, hm, hs⟩ := h.isTopologicalBasis.exists_subset_of_mem_open hb
    (closed_row r).isOpen_compl
  have he : (row r none : Space A S T) ∈ U :=
    (regular_open_pullback hu).le hm
  exact hs he (mem_range_self _)

/-- The singleton of an active site is not locally closed. -/
theorem not_isLocallyClosed_active {d : A.D} (hd : d ∈ A.active) :
    ¬ IsLocallyClosed ({base d.val} : Set (Space A S T)) := by
  rintro ⟨U, Z, hu, hz, he⟩
  have hm := he.le (mem_singleton (base d.val))
  obtain ⟨n, hn⟩ := has_tail hu d hd hm.1
  have hr : (row (d, n) none : Space A S T) ∈ Z :=
    (foot_specializes _).mem_closed hz hm.2
  cases mem_singleton_iff.mp (he.ge ⟨hn n le_rfl none, hr⟩)

/-- One active site excludes the T_D property. -/
theorem not_tdSpace (ha : A.active.Nonempty) : ¬ TDSpace (Space A S T) := by
  obtain ⟨d, hd⟩ := ha
  exact fun h ↦ not_isLocallyClosed_active hd (h.isLocallyClosed_singleton _)

end TopologyByExample.CoreCube.Space
