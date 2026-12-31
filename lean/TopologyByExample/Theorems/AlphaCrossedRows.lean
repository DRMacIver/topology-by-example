/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCrossedLabels

/-!
# A matrix inside reserved almost disjoint sets

Map row n into the nth reserved set, omitting the earlier reserved
sets. This ensures that any row-finite set has finite intersection
with every reserved set. Maximality then detects it on one of the
other two sides if it is infinite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Alpha.Crossed.Labels

open MADSlicing TopologyByExample.Alpha.Matrix

theorem fresh (n : ℕ) : (block n \ ⋃ j < n, block j).Infinite := by
  have h := labelledFamily.maximal
  have hf := (finite_Iio n).biUnion (t := fun j ↦ block n ∩ block j)
    fun j hj ↦ h.finite_inter (block_mem n) (block_mem j) (block_inj.ne hj.ne')
  apply ((h.infinite_members _ (block_mem n)).sdiff hf).mono
  rintro x ⟨hx, ho⟩
  refine ⟨hx, fun hh ↦ ?_⟩
  obtain ⟨j, hj, he⟩ := mem_iUnion₂.mp hh
  exact ho (mem_iUnion₂.mpr ⟨j, hj, hx, he⟩)

/-- An injection taking each row into its own reserved member. -/
def code (z : D) : ℕ := ((fresh z.1).natEmbedding _ z.2).val

theorem code_mem (z : D) : code z ∈ block z.1 :=
  ((fresh z.1).natEmbedding _ z.2).property.1

theorem first_le {z : D} {n : ℕ} (h : code z ∈ block n) : z.1 ≤ n := by
  exact le_of_not_gt (fun hn ↦ ((fresh z.1).natEmbedding _ z.2).property.2
    (mem_iUnion₂.mpr ⟨n, hn, h⟩))

theorem code_inj : Injective code := by
  rintro ⟨i, j⟩ ⟨m, n⟩ he
  have h : i = m := le_antisymm
    (first_le (z := (i, j)) (n := m) (by rw [he]; exact code_mem (m, n)))
    (first_le (z := (m, n)) (n := i) (by rw [← he]; exact code_mem (i, j)))
  subst m
  exact Prod.ext rfl ((fresh i).natEmbedding _ |>.injective (Subtype.ext he))

/-- The tests induced on the matrix by one side of the family. -/
def tests (i : Bool) := preimage code '' side i

theorem avoids_iff {i : Bool} {A : Set D} :
    Avoids (tests i) A ↔ Orthogonal.Avoids (side i) (code '' A) := by
  constructor
  · intro h a ha
    rw [← image_inter_preimage]
    exact (h _ (mem_image_of_mem _ ha)).image _
  · rintro h _ ⟨a, ha, rfl⟩
    exact ((h a ha).preimage code_inj.injOn).subset fun x hx ↦
      ⟨mem_image_of_mem _ hx.1, hx.2⟩

theorem rows (i : Bool) (n : ℕ) : Avoids (tests i) (row n) := by
  refine avoids_iff.mpr fun a ha ↦ ?_
  have hn : block n ≠ a := fun he ↦ ha.2.1 ⟨n, he⟩
  refine (labelledFamily.maximal.finite_inter (block_mem n) ha.1 hn).subset ?_
  rintro _ ⟨⟨z, hz, rfl⟩, he⟩
  exact ⟨(show z.1 = n from hz) ▸ code_mem z, he⟩

theorem separate (A : Set D) (hA : RowFinite A)
    (hf : Avoids (tests false) A) (ht : Avoids (tests true) A) : A.Finite := by
  by_contra hi
  obtain ⟨a, ha, h⟩ := labelledFamily.maximal.meets_infinite _
    (Set.Infinite.image code_inj.injOn hi)
  have hu : a ∉ range block := by
    rintro ⟨n, rfl⟩
    have hs := (finite_Iic n).biUnion (t := fun j ↦ row j ∩ A) fun j _ ↦ hA j
    refine h ((hs.image code).subset ?_)
    rintro _ ⟨hx, z, hz, rfl⟩
    exact ⟨z, mem_iUnion₂.mpr ⟨z.1, first_le hx, rfl, hz⟩, rfl⟩
  rw [inter_comm] at h
  rcases cover ha hu with H | H
  · exact h (avoids_iff.mp hf _ H)
  · exact h (avoids_iff.mp ht _ H)

end TopologyByExample.Alpha.Crossed.Labels
