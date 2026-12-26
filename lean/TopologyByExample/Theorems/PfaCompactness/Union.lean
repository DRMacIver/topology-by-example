/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCompactness.Blocks
public import TopologyByExample.Theorems.PfaCompactness.Diagonal

/-!
# Joining countably many pieces at a limit stage

Trim each piece to a neighborhood of its own initial closure and to neighborhoods of
earlier tails. Only finitely many indices of each piece are lost. Cluster points of
the resulting union either come from a piece or belong to all the closed tail
neighborhoods. Complete normality controls the latter points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactHausdorff.FreeTower

variable {X : Type*} [TopologicalSpace X]

/- A cluster point of the union either comes from a specific piece or from each tail. -/
private theorem cluster_cases (d : ℕ → X) (S : ℕ → Set ℕ) {y : X}
    (hy : y ∈ clusterSet d (⋃ i, S i)) :
    (∃ i, y ∈ clusterSet d (S i)) ∨ ∀ j, y ∈ clusterSet d (⋃ i > j, S i) := by
  by_cases h : ∃ i, y ∈ clusterSet d (S i)
  · exact Or.inl h
  refine Or.inr fun j ↦ ?_
  have hsub : (⋃ i, S i) ⊆ (⋃ i ∈ Finset.range (j + 1), S i) ∪ (⋃ i > j, S i) := by
    intro n hn
    obtain ⟨i, hi⟩ := mem_iUnion.mp hn
    rcases le_or_gt i j with he | he
    · exact Or.inl (mem_iUnion₂.mpr ⟨i, Finset.mem_range.mpr (Nat.lt_succ_of_le he), hi⟩)
    · exact Or.inr (mem_iUnion₂.mpr ⟨i, he, hi⟩)
  have hm := clusterSet_mono d hsub hy
  rw [clusterSet_union, clusterSet_biUnion] at hm
  refine hm.resolve_left fun hh ↦ ?_
  obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp hh
  exact h ⟨i, hi⟩

variable [CountablyCompactSpace X] [CompletelyNormalSpace X]

/-- Trim countably many pieces by finite sets so that both the union and each tail have
cluster points only in the specified closed sets. -/
theorem join (B : Blocks X) (d : ℕ → X) {α : OmegaOne} (b : ℕ → OmegaOne)
    (hb : ∀ i, b i ≤ α) (P : ℕ → Set ℕ)
    (hp : ∀ i, clusterSet d (P i) ⊆ B.initial (b i))
    (ht : ∀ j i, j < i → clusterSet d (P i) ⊆ B.tail (b j)) :
    ∃ S : ℕ → Set ℕ, (∀ i, S i ⊆ P i ∧ (P i \ S i).Finite) ∧
      clusterSet d (⋃ i, S i) ⊆ B.initial α ∧
      ∀ j, clusterSet d (⋃ i > j, S i) ⊆ B.tail (b j) := by
  have sep (i : ℕ) := normal_separation isClosed_closure isClosed_closure (B.disjoint (b i))
  choose O V ho hv hk hj hd using sep
  have hsep (i) : Disjoint (B.initial (b i)) (closure (V i)) :=
    disjoint_compl_right.mono (hk i) (closure_minimal
      (hd i).symm.subset_compl_right (ho i).isClosed_compl)
  let K := ⋃ i, B.initial (b i)
  let T := ⋂ i, closure (V i)
  have hkt : Disjoint K T := by
    rw [disjoint_left]
    intro y hy ht
    obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    exact disjoint_left.mp (hsep i) hi (mem_iInter.mp ht i)
  obtain ⟨U, hu, hku, hcut⟩ := trim (isClosed_iInter fun _ ↦ isClosed_closure) hkt
  let W (i : ℕ) := U ∩ ⋂ j ∈ Finset.range i, V j
  have hw (i) : IsOpen (W i) := hu.inter (isOpen_biInter_finset fun j _ ↦ hv j)
  have hcw (i) : clusterSet d (P i) ⊆ W i := fun _ hy ↦
    ⟨hku (mem_iUnion.mpr ⟨i, hp i hy⟩), mem_iInter₂.mpr fun j h ↦
      hj j (ht j i (Finset.mem_range.mp h) hy)⟩
  let S (i : ℕ) := {n ∈ P i | d n ∈ W i}
  have hs (i) : S i ⊆ P i ∧ (P i \ S i).Finite := by
    refine ⟨sep_subset _ _, (finite_outside d (hw i) (hcw i)).subset ?_⟩
    exact fun _ h ↦ ⟨h.1, fun hv ↦ h.2 ⟨h.1, hv⟩⟩
  have hvj (j : ℕ) : clusterSet d (⋃ i > j, S i) ⊆ closure (V j) := by
    refine (clusterSet_subset d _).trans (closure_mono ?_)
    rintro _ ⟨n, hn, rfl⟩
    obtain ⟨i, hij, hi⟩ := mem_iUnion₂.mp hn
    exact mem_iInter₂.mp hi.2.2 j (Finset.mem_range.mpr hij)
  have hall : clusterSet d (⋃ i, S i) ⊆ B.initial α := by
    intro y hy
    rcases cluster_cases d S hy with ⟨i, hi⟩ | h
    · exact B.mono (hb i) (hp i (clusterSet_mono d (hs i).1 hi))
    have hyU : y ∈ closure U := by
      refine closure_mono ?_ (clusterSet_subset d _ hy)
      rintro _ ⟨n, hn, rfl⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp hn
      exact hi.2.1
    have hyK := hcut ⟨hyU, mem_iInter.mpr fun j ↦ hvj j (h j)⟩
    exact closure_minimal (iUnion_subset fun i ↦ B.mono (hb i)) isClosed_closure hyK
  refine ⟨S, hs, hall, fun j y hy ↦ ?_⟩
  have hsub : (⋃ i > j, S i) ⊆ ⋃ i, S i := iUnion₂_subset fun i _ ↦ subset_iUnion S i
  have hinit := hall (clusterSet_mono d hsub hy)
  exact (B.initial_subset α (b j) hinit).resolve_left
    (fun h ↦ disjoint_left.mp (hsep j) h (hvj j hy))

end TopologyByExample.CompactHausdorff.FreeTower
