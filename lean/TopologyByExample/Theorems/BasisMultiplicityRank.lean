/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicityOrder
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.FiniteNeighbourhoods
import Mathlib.Tactic.TypeStar

/-!
# Consequences of finite ranks for dimension and automorphisms

A strictly increasing finite rank separates comparable points into
different levels unless they are indistinguishable. Each level is
zero-dimensional and a comparable pair in one orbit must have equal ranks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HasPointFiniteBase

variable {X : Type*} [TopologicalSpace X]

/-- A space with a point-finite basis is covered by countably many subspaces
in which all open sets are closed. -/
theorem countableDimensional (h : HasPointFiniteBase X) : CountableDimensionalSpace X := by
  obtain ⟨r, hr⟩ := h.exists_rank
  have := h.alexandrov
  let A (n : ℕ) := {x | r x = n}
  constructor
  refine ⟨A, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨r x, rfl⟩, fun n ↦ ?_⟩
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x U hx hu ↦ ?_
  refine ⟨U, ⟨isOpen_compl_iff.mp ?_, hu⟩, hx, Subset.rfl⟩
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  refine isOpen_iff_forall_mem_open.mpr fun y hy ↦
    ⟨Subtype.val ⁻¹' saturation {y.val}, ?_,
      (show IsOpen (saturation {y.val}) from isOpen_sInter fun _ hw ↦ hw.1).preimage
        continuous_subtypeVal, mem_saturation_singleton _⟩
  intro z hz hz'
  have hyz : SpecLE y.val z.val := by
    rw [mem_preimage, saturation_singleton_eq] at hz
    exact hz
  exact hy (specLE_iff_forall_isOpen.mp
    ((hr _ _ hyz).2 ((show r z.val = n from z.property).trans (Eq.symm y.property)).le) V hv hz')

/-- Comparable points of a homeomorphism orbit are indistinguishable, giving
a topological group in the compact-open topology. -/
theorem compactOpen (h : HasPointFiniteBase X) : CompactOpenHomeoGroup X := by
  have := h.alexandrov
  exact compactOpen_of_comparable_orbits h.comparable_orbits

end TopologyByExample.HasPointFiniteBase
