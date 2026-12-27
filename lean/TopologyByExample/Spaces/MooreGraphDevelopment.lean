/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphTopology
public import TopologyByExample.Theorems.Develop

/-!
# The development by stars

Give each vertex a star at the current level and every edge a singleton.
A fixed edge eventually belongs to its singleton alone.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Data

open Set Topology TopologicalSpace Space

variable {V : Type} (A : Data V)

/-- The open cover at one stage, indexed by the points. -/
def cell (k : ℕ) : A.Space → Set A.Space
  | .vertex x => A.star x k
  | .edge e => {edge e}

theorem cell_open (k : ℕ) (p : A.Space) : IsOpen (A.cell k p) ∧ p ∈ A.cell k p := by
  cases p with
  | vertex x => exact ⟨A.isOpen_star x k, vertex_mem_star.mpr rfl⟩
  | edge e => exact ⟨A.isOpen_edge e, rfl⟩

theorem developable : Develop.Developable A.Space := by
  refine ⟨A.cell, A.cell_open, fun p U hu ↦ ?_⟩
  obtain ⟨W, hs, hw, hp⟩ := mem_nhds_iff.mp hu
  cases p with
  | vertex x =>
    obtain ⟨k, hk⟩ := star_of_open hw hp
    refine ⟨k, ?_⟩
    rintro (y | e) hy
    · obtain rfl := vertex_mem_star.mp hy
      exact hk.trans hs
    cases mem_singleton_iff.mp hy
  | edge e =>
    refine ⟨e.level + 1, ?_⟩
    rintro (x | d) hd
    · exact (Nat.not_succ_le_self _ (Edge.le_level (edge_mem_star.mp hd))).elim
    cases mem_singleton_iff.mp hd
    exact singleton_subset_iff.mpr (hs hp)

/-- All the graph spaces are Moore spaces. -/
theorem moore : Develop.Moore A.Space :=
  ⟨⟨inferInstance, A.t2⟩, A.developable⟩

theorem firstCountable : FirstCountableTopology A.Space := by
  have := A.developable
  exact Develop.first

end TopologyByExample.MooreGraphs.Data
