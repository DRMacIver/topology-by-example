/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphDevelopment
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.Disconnectedness

/-!
# Point-finite covers and closed sets in graph spaces

A point can belong only to its own cell and the cells at its endpoints.
This gives metacompactness and a point-countable basis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Data

open Set Topology TopologicalSpace Space

variable {V : Type} (A : Data V)

/-- Only the endpoints of an edge and the edge itself can have cells containing it. -/
theorem finite_cells (k : ℕ) (p : A.Space) : {q | p ∈ A.cell k q}.Finite := by
  cases p with
  | vertex x =>
    refine (finite_singleton (vertex x)).subset ?_
    rintro (y | e) h
    · exact congrArg vertex (show x = y from h).symm
    cases mem_singleton_iff.mp h
  | edge e =>
    refine (((finite_singleton (edge e)).insert (vertex e.right)).insert (vertex e.left)).subset ?_
    rintro (x | d) h
    · rcases edge_mem_star.mp h with ⟨rfl, _⟩ | ⟨rfl, _⟩
      · exact mem_insert _ _
      exact mem_insert_of_mem _ (mem_insert _ _)
    cases mem_singleton_iff.mp h
    exact mem_insert_of_mem _ (mem_insert_of_mem _ rfl)

/-- The cells form a point-countable basis. -/
theorem point_countable :
    ∃ B : Set (Set A.Space), IsTopologicalBasis B ∧
      ∀ p, {U ∈ B | p ∈ U}.Countable := by
  refine ⟨⋃ k, range (A.cell k), isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · intro U hu
    obtain ⟨k, p, rfl⟩ := mem_iUnion.mp hu
    exact (A.cell_open _ _).1
  · rintro (x | e) U hp hu
    · obtain ⟨k, hk⟩ := star_of_open hu hp
      exact ⟨_, mem_iUnion.mpr ⟨k, mem_range_self (vertex x)⟩, rfl, hk⟩
    exact ⟨_, mem_iUnion.mpr ⟨0, mem_range_self (edge e)⟩, rfl, singleton_subset_iff.mpr hp⟩
  intro p
  refine (countable_iUnion fun k ↦ (A.finite_cells k p).countable.image (A.cell k)).mono ?_
  rintro U ⟨hu, hp⟩
  obtain ⟨k, q, rfl⟩ := mem_iUnion.mp hu
  exact mem_iUnion.mpr ⟨k, q, hp, rfl⟩

theorem metacompact : MetacompactSpace A.Space := by
  refine ⟨fun U ho hc ↦ ?_⟩
  have h (x : A.Space) : ∃ W ∈ U, x ∈ W := mem_sUnion.mp (hc.symm ▸ mem_univ x)
  choose W hw hx using h
  let F (x : A.Space) := W x ∩ A.cell 0 x
  refine ⟨range F, forall_mem_range.mpr fun x ↦ (ho _ (hw x)).inter (A.cell_open _ _).1,
    eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self x, hx x, (A.cell_open _ _).2⟩,
    ?_, forall_mem_range.mpr fun x ↦ ⟨_, hw x, inter_subset_left⟩⟩
  intro x
  refine (((A.finite_cells 0 x).image F).preimage Subtype.val_injective.injOn).subset ?_
  rintro ⟨_, y, rfl⟩ hy
  exact ⟨y, hy.2, rfl⟩

theorem scattered : ScatteredSpace A.Space := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  by_cases h : ∃ e, edge e ∈ S
  · obtain ⟨e, he⟩ := h
    exact ⟨_, he, _, (A.isOpen_edge e).mem_nhds rfl, inter_subset_left⟩
  push Not at h
  obtain ⟨x | e, hx⟩ := hs
  · refine ⟨_, hx, _, (A.isOpen_star x 0).mem_nhds (vertex_mem_star.mpr rfl), ?_⟩
    rintro (y | e) ⟨hy, hh⟩
    · exact congrArg vertex (vertex_mem_star.mp hy)
    exact (h e hh).elim
  exact (h e hx).elim

/-- Every subset is a countable intersection of open unions of cells. -/
theorem isGδ (S : Set A.Space) : IsGδ S := by
  let W (k : ℕ) := ⋃ p ∈ S, A.cell k p
  have hw (k : ℕ) : IsOpen (W k) := isOpen_biUnion fun p _ ↦ (A.cell_open k p).1
  have he : S = ⋂ k, W k := by
    refine Subset.antisymm (fun p hp ↦ mem_iInter.mpr fun k ↦
      mem_iUnion₂.mpr ⟨p, hp, (A.cell_open k p).2⟩) ?_
    rintro (x | e) h
    · obtain ⟨y | d, hy, hh⟩ := mem_iUnion₂.mp (mem_iInter.mp h 0)
      · rwa [vertex_mem_star.mp hh]
      cases mem_singleton_iff.mp hh
    obtain ⟨y | d, hy, hh⟩ := mem_iUnion₂.mp (mem_iInter.mp h (e.level + 1))
    · exact (Nat.not_succ_le_self _ (Edge.le_level (edge_mem_star.mp hh))).elim
    rwa [mem_singleton_iff.mp hh]
  rw [he]
  exact IsGδ.iInter fun n ↦ (hw n).isGδ

theorem gdelta : GDeltaSpace A.Space := ⟨fun {_} _ ↦ A.isGδ _⟩

end TopologyByExample.MooreGraphs.Data
