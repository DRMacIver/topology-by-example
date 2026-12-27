/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaGroupMesh

/-!
# Spreading point-countable marks over a group

Use disjoint left translates on a dense open set to extend local marks.
For any smaller open neighbourhood of the identity, some scale will
witness a marked point reached through that neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaGroup

variable {G J : Type} [Group G] [TopologicalSpace G]

/-- A local neighbourhood base indexed by scales. -/
structure Scales (U : J → Set G) : Prop where
  basic : ∀ j, IsOpen (U j) ∧ 1 ∈ U j
  refines : ∀ P ∈ 𝓝 (1 : G), ∃ j, U j ⊆ P

/-- Open sets with countable incidence at every point. -/
structure Marks (A : J → Set G) : Prop where
  isOpen : ∀ j, IsOpen (A j)
  countable : ∀ x, {j | x ∈ A j}.Countable

/-- Near the identity, each mark is reached from each point at its own scale. -/
def LocallyMarked (U : J → Set G) : Prop :=
  ∃ A : J → Set G, Marks A ∧
    ∃ W ∈ 𝓝 (1 : G), ∀ x ∈ W, ∀ j, ∃ y ∈ U j, x * y ∈ A j

variable [IsTopologicalGroup G] {U : J → Set G}

/-- Spread marks on W by translating them to disjoint pieces with dense union. -/
theorem LocallyMarked.spread (h : LocallyMarked U) :
    ∃ A : J → Set G, Marks A ∧ ∀ V, IsOpen V → V.Nonempty →
      ∃ x ∈ V, ∃ R ∈ 𝓝 (1 : G), ∀ j, U j ⊆ R → ∃ y ∈ U j, x * y ∈ A j := by
  obtain ⟨B, hb, W, hw, hm⟩ := h
  obtain ⟨D⟩ := exists_mesh (univ : Set G) isOpen_interior (mem_interior_iff_mem_nhds.mpr hw)
  choose g hg using fun d : D.cells ↦ (D.basic _ d.property).2.2.2
  let A (j : J) := ⋃ d : D.cells, d.val ∩ left (g d) (B j)
  refine ⟨A, ⟨fun j ↦ isOpen_iUnion fun d ↦
    (D.basic _ d.property).1.inter (left_open _ (hb.isOpen j)), ?_⟩, ?_⟩
  · intro x
    have hc : {d : D.cells | x ∈ d.val}.Subsingleton :=
      fun d hd e he ↦ Subtype.ext (D.incidence x ⟨d.property, hd⟩ ⟨e.property, he⟩)
    refine (hc.countable.biUnion (fun d _ ↦ (hb.countable ((g d)⁻¹ * x)))).mono ?_
    intro j hj
    obtain ⟨d, hx, hx'⟩ := mem_iUnion.mp hj
    exact mem_biUnion (show d ∈ {d : D.cells | x ∈ d.val} from hx) hx'
  intro V ho hn
  obtain ⟨d, hd, x, hx, hxd⟩ := D.meets V ho hn (subset_univ _)
  have hr : {y | x * y ∈ d} ∈ 𝓝 (1 : G) :=
    ((D.basic d hd).1.preimage (continuous_const.mul continuous_id)).mem_nhds
      (show x * (1 : G) ∈ d by simpa using hxd)
  refine ⟨x, hx, _, hr, ?_⟩
  intro j hj
  let a : D.cells := ⟨d, hd⟩
  obtain ⟨y, hy, hm'⟩ := hm _ (interior_subset (hg a hxd)) j
  refine ⟨y, hy, mem_iUnion.mpr ⟨a, hj hy, ?_⟩⟩
  change (g a)⁻¹ * (x * y) ∈ B j
  rwa [← mul_assoc]

end TopologyByExample.SigmaGroup
