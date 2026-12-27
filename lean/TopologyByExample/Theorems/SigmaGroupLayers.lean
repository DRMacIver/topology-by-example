/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaGroupBlock
public import TopologyByExample.Theorems.SigmaGroupUniform

/-!
# Spreading a single block over all points

For countably many blocks there need not be any common open
neighbourhood. The disjoint open layers spread one block at a time
while keeping the number of overlapping translates countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaGroup

variable {G I J : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  {p : Presentation G I} {U : J → Set G} {C : Set J}

/-- Mark every scale of a single block throughout the group. -/
theorem Block.global_marks (b : Block p U C) :
    ∃ A : J → Set G, Marks A ∧ ∀ x, ∀ j ∈ C, ∃ y ∈ U j, x * y ∈ A j := by
  let A (j : J) := ⋃ n, ⋃ g, Cover.cell b.root n g ∩ left g (b.mark j)
  refine ⟨A, ⟨fun j ↦ isOpen_iUnion fun n ↦ isOpen_iUnion fun g ↦
    (Cover.cell_open _ _ _).inter (left_open _ (b.opened j)), ?_⟩, ?_⟩
  · intro x
    let S (n : ℕ) := {g | x ∈ Cover.cell b.root n g}
    have hs (n : ℕ) : (S n).Countable := (Cover.unique b.root n x).countable
    refine (countable_iUnion (fun n ↦
      (hs n).biUnion fun g _ ↦ b.marks.countable (g⁻¹ * x))).mono ?_
    intro j hj
    obtain ⟨n, g, hg, hj'⟩ := mem_iUnion₂.mp hj
    exact mem_iUnion.mpr ⟨n, mem_biUnion (show g ∈ S n from hg) hj'⟩
  intro x j hj
  obtain ⟨n, g, hm⟩ := Cover.margin b.root x
  have hx : g⁻¹ * x ∈ b.root.val := by
    apply Cover.cell_subset b.root n g
    simpa only [mul_one] using hm _ (step_one _ _)
  have hstep (y) (hy : y ∈ (step b.root (n + 2)).val) :
      g⁻¹ * x * y ∈ b.root.val := by
    rw [mul_assoc]
    exact Cover.cell_subset b.root n g (hm y hy)
  obtain ⟨y, hy, ha⟩ := b.reach _ hx j hj _ hstep
  refine ⟨y, hy.1, mem_iUnion₂.mpr ⟨n, g, hm y hy.2, ?_⟩⟩
  change g⁻¹ * (x * y) ∈ b.mark j
  rwa [← mul_assoc]

/-- Countably many blocks together give global marks whenever they cover the scales. -/
theorem countable_blocks {M : Type} [Countable M] {D : M → Set J}
    (b : ∀ t, Block p U (D t)) (hc : ∀ j, ∃ t, j ∈ D t) :
    LocallyMarked U := by
  choose A hA hr using fun t ↦ (b t).global_marks
  refine ⟨fun j ↦ ⋃ t, A t j,
    ⟨fun j ↦ isOpen_iUnion (fun t ↦ (hA t).isOpen j), ?_⟩, univ, univ_mem, ?_⟩
  · intro x
    refine (countable_iUnion fun t ↦ (hA t).countable x).mono ?_
    intro j hj
    obtain ⟨t, ht⟩ := mem_iUnion.mp hj
    exact mem_iUnion.mpr ⟨t, ht⟩
  intro x _ j
  obtain ⟨t, ht⟩ := hc j
  obtain ⟨y, hy, hy'⟩ := hr t x j ht
  exact ⟨y, hy, mem_iUnion.mpr ⟨t, hy'⟩⟩

end TopologyByExample.SigmaGroup
