/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.IncidenceTopology
import all TopologyByExample.Spaces.IncidenceTopology

/-!
# A transversal avoiding the identity block

Number the blocks by distinct natural numbers. In each block other than the
identity block, choose a point outside the identity block and all earlier blocks.
Only finitely many points of that block are excluded. The chosen points are
distinct, and a block meets only points chosen at or before its own number.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.Spaces.Incidence

/-- An infinite set meeting each nonidentity block in a nonempty finite set
and missing the identity block. -/
public theorem exists_blockTransversal {G : Type*} [Group G] [Infinite G] [Countable G]
    {S : Set G} (h : Labels S) (hc : FC G) :
    ∃ T : Set (Point S), (∀ i, (block S i ∩ T).Finite) ∧ Disjoint (block S 1) T ∧
      (∀ i : G, i ≠ 1 → (block S i ∩ T).Nonempty) ∧ T.Infinite := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat G
  let I := ({1} : Set G)ᶜ
  have step (i : I) : ∃ x ∈ block S i.val, x ∉ block S 1 ∧
      ∀ j : G, e j < e i.val → x ∉ block S j := by
    have hprev : (⋃ j ∈ e ⁻¹' Iio (e i.val), block S i.val ∩ block S j).Finite := by
      apply ((finite_Iio _).preimage he.injOn).biUnion
      intro j hj
      exact block_inter h hc fun hij ↦
        (ne_of_lt (show e j < e i.val from hj)) (congrArg e hij.symm)
    have hbase : (block S i.val ∩ block S 1).Finite := block_inter h hc i.property
    obtain ⟨x, hx, havoid⟩ := ((block_inf h i.val).sdiff (hbase.union hprev)).nonempty
    exact ⟨x, hx, fun h1 ↦ havoid (Or.inl ⟨hx, h1⟩), fun j hj hmem ↦
      havoid (Or.inr (mem_iUnion₂.mpr ⟨j, hj, hx, hmem⟩))⟩
  choose p hp h1 hprev using step
  refine ⟨range p, ?_, ?_, ?_, ?_⟩
  · intro i
    have hinj : Function.Injective (fun j : I ↦ e j.val) := he.comp Subtype.val_injective
    apply (((finite_Iic (e i)).preimage hinj.injOn).image p).subset
    rintro _ ⟨hx, j, rfl⟩
    exact ⟨j, le_of_not_gt (fun hlt ↦ hprev j i hlt hx), rfl⟩
  · apply disjoint_left.mpr
    rintro _ hx ⟨i, rfl⟩
    exact h1 i hx
  · intro i hi
    exact ⟨p ⟨i, hi⟩, hp ⟨i, hi⟩, mem_range_self _⟩
  · have : Infinite I := (finite_singleton (1 : G)).infinite_compl.to_subtype
    apply infinite_range_of_injective
    intro i j hij
    apply Subtype.ext
    apply he
    exact le_antisymm (le_of_not_gt fun hlt ↦ hprev i _ hlt (hij.symm ▸ hp j))
      (le_of_not_gt fun hlt ↦ hprev j _ hlt (hij ▸ hp i))

end TopologyByExample.Spaces.Incidence
