/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.NatEmbedding

/-!
# Splitting infinite clopen sets under subsequential completeness

Inside any infinite clopen set, extract disjoint nonempty clopen sets. The subsequential
completeness property gives a clopen closure of infinitely many even-indexed members.
The odd-indexed members lie outside the closure, so the two pieces are both infinite.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.SubsequentialSplit

variable {K : Type*} [TopologicalSpace K] [T2Space K] [ZeroDimensionalSpace K]

private theorem exists_clopens (U : Set K) (ho : IsOpen U) (hi : U.Infinite) :
    ∃ C : ℕ → Set K, (∀ n, IsClopen (C n)) ∧ (∀ n, (C n).Nonempty) ∧
      (∀ n, C n ⊆ U) ∧ Pairwise (fun m n => Disjoint (C m) (C n)) := by
  let : Infinite U := hi.to_subtype
  obtain ⟨W, hWi, hWo, hd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint U
  choose x hx using fun n => (hWi n).nonempty
  choose C hC hxC hCW using fun n =>
    exists_isClopen_mem_of_isOpen (ho.isOpenMap_subtypeVal _ (hWo n))
      (mem_image_of_mem Subtype.val (hx n))
  refine ⟨C, hC, fun n => ⟨(x n).val, hxC n⟩, ?_, ?_⟩
  · intro n y hy
    obtain ⟨z, -, rfl⟩ := hCW n hy
    exact z.property
  · intro m n h
    exact (disjoint_image_of_injective Subtype.val_injective (hd h)).mono (hCW m) (hCW n)

/-- An infinite clopen set in a zero-dimensional Hausdorff space with subsequential
completeness splits into two infinite clopen pieces. -/
theorem exists_split
    (hscp : ∀ S : ℕ → Set K, (∀ n, IsClopen (S n)) →
      Pairwise (fun m n => Disjoint (S m) (S n)) →
      ∃ M : Set ℕ, M.Infinite ∧ IsOpen (closure (⋃ n ∈ M, S n)))
    (U : Set K) (hU : IsClopen U) (hUi : U.Infinite) :
    ∃ V : Set K, IsClopen V ∧ V ⊆ U ∧ V.Infinite ∧ (U \ V).Infinite := by
  obtain ⟨C, hC, hne, hCU, hd⟩ := exists_clopens U hU.isOpen hUi
  choose x hx using hne
  have hinj : Injective x := fun i j he => hd.eq (not_disjoint_iff.mpr ⟨x i, hx i, he ▸ hx j⟩)
  obtain ⟨M, hMi, hMo⟩ := hscp (fun n => C (2 * n)) (fun n => hC _) (by
    intro m n h
    exact hd (by omega))
  let E := ⋃ n ∈ M, C (2 * n)
  have hEU : E ⊆ U := iUnion₂_subset fun n _ => hCU _
  refine ⟨closure E, ⟨isClosed_closure, hMo⟩, closure_minimal hEU hU.isClosed, ?_, ?_⟩
  · have he : Injective (fun n : ℕ => x (2 * n)) := hinj.comp (fun i j h => by omega)
    apply (hMi.image he.injOn).mono
    rintro _ ⟨n, hn, rfl⟩
    exact subset_closure (mem_iUnion₂.mpr ⟨n, hn, hx _⟩)
  · have ho : Injective (fun n : ℕ => x (2 * n + 1)) :=
      hinj.comp (fun i j h => by omega)
    apply (infinite_range_of_injective ho).mono
    rintro _ ⟨n, rfl⟩
    refine ⟨hCU _ (hx _), fun hz => ?_⟩
    have hEO : E ⊆ (C (2 * n + 1))ᶜ := by
      apply iUnion₂_subset
      intro i _
      exact Set.disjoint_left.mp (hd (show 2 * i ≠ 2 * n + 1 by omega))
    exact closure_minimal hEO (hC _).isOpen.isClosed_compl hz (hx _)

end TopologyByExample.OpenProblems.Solutions.SubsequentialSplit
