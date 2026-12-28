/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaGroupShrink
import Mathlib.Order.Zorn

/-!
# Disjoint open sets at a prescribed scale

A maximal disjoint family of small open sets in a region has dense
union there. A family of such refinements will turn point-countable
open sets into a π-base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaGroup

variable {G : Type} [Group G] [TopologicalSpace G]

/-- The left translate of an arbitrary subset. -/
def left (g : G) (U : Set G) : Set G := {x | g⁻¹ * x ∈ U}

/-- A disjoint open refinement inside A by sets fitting into translates of U. -/
structure Mesh (A U : Set G) where
  /-- Family of small open sets. -/
  cells : Set (Set G)
  basic : ∀ V ∈ cells, IsOpen V ∧ V.Nonempty ∧ V ⊆ A ∧ ∃ g, V ⊆ left g U
  disjoint : cells.PairwiseDisjoint id
  meets : ∀ V : Set G, IsOpen V → V.Nonempty → V ⊆ A →
    ∃ R ∈ cells, (V ∩ R).Nonempty

variable {A U : Set G}

theorem Mesh.incidence (D : Mesh A U) (x : G) :
    {V ∈ D.cells | x ∈ V}.Subsingleton := by
  intro V hV R hR
  by_contra h
  exact disjoint_left.mp (D.disjoint hV.1 hR.1 h) hV.2 hR.2

variable [IsTopologicalGroup G]

theorem left_open (g : G) (h : IsOpen U) : IsOpen (left g U) :=
  h.preimage (continuous_const.mul continuous_id)

omit [TopologicalSpace G] [IsTopologicalGroup G] in
theorem left_mem (g : G) (h : (1 : G) ∈ U) : g ∈ left g U := by
  change g⁻¹ * g ∈ U
  rwa [inv_mul_cancel]

theorem exists_mesh (A : Set G) (ho : IsOpen U) (h1 : (1 : G) ∈ U) :
    Nonempty (Mesh A U) := by
  let F := {V : Set G | IsOpen V ∧ V.Nonempty ∧ V ⊆ A ∧ ∃ g, V ⊆ left g U}
  obtain ⟨D, hD⟩ := zorn_subset {D : Set (Set G) | D ⊆ F ∧ D.PairwiseDisjoint id}
    fun c hc hchain ↦ ⟨⋃₀ c, ⟨sUnion_subset fun _ h ↦ (hc h).1,
      (pairwiseDisjoint_sUnion hchain.directedOn).mpr fun _ h ↦ (hc h).2⟩,
      fun _ h ↦ subset_sUnion_of_mem h⟩
  refine ⟨⟨D, fun _ h ↦ hD.prop.1 h, hD.prop.2, ?_⟩⟩
  rintro V hv ⟨x, hx⟩ hs
  by_contra h
  have hv' : V ∩ left x U ∈ F :=
    ⟨hv.inter (left_open x ho), ⟨x, hx, left_mem x h1⟩, inter_subset_left.trans hs,
      x, inter_subset_right⟩
  have hd : ∀ R ∈ D, Disjoint (V ∩ left x U) R := by
    intro R hr
    exact disjoint_left.mpr fun y hy hyr ↦ h ⟨R, hr, y, hy.1, hyr⟩
  have hi : insert (V ∩ left x U) D ⊆ F ∧ (insert (V ∩ left x U) D).PairwiseDisjoint id :=
    ⟨insert_subset hv' hD.prop.1, hD.prop.2.insert fun R hr _ ↦ hd R hr⟩
  have hm := hD.2 hi (subset_insert _ _) (mem_insert _ _)
  exact hv'.2.1.ne_empty (disjoint_self.mp (hd _ hm))

end TopologyByExample.SigmaGroup
