/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
import all TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems

/-!
# Meeting dense families by a chain of infinite sets

A sequence without a convergent subsequence gives a dense family at each point of a compact
Hausdorff space. To avoid the point, split any infinite set of indices into two infinite sets
whose images have disjoint closures, and choose one of the two. A chain meeting all these
requirements would have nested nonempty compact sets of cluster points with empty intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal Set TopologicalSpace

namespace TopologyByExample

/-- Every continuum-sized list of dense families of infinite subsets of `ℕ` admits a single
chain under almost inclusion meeting them all. The families need not be open. -/
@[expose] def DenseChains : Prop :=
  ∀ D : Set ℕ → Set (Set ℕ),
    (∀ i (A : Set ℕ), A.Infinite → ∃ B : Set ℕ, B.Infinite ∧ B ⊆ A ∧ B ∈ D i) →
    ∃ C : Set (Set ℕ), (∀ B ∈ C, B.Infinite) ∧
      (∀ B ∈ C, ∀ A ∈ C, B ⊆* A ∨ A ⊆* B) ∧ ∀ i, ∃ B ∈ C, B ∈ D i

open CompactHausdorff in
/-- Meeting dense families by chains gives sequential compactness for compact Hausdorff spaces
of size at most the continuum. -/
theorem DenseChains.seqCompactSpace (h : DenseChains) {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hX : #X ≤ 𝔠) : SeqCompactSpace X := by
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (show #X ≤ #(Set ℕ) by
    rwa [mk_set, mk_nat, two_power_aleph0])
  by_contra hns
  obtain ⟨x, hx⟩ := exists_no_conv_subseq hns
  let D (i : Set ℕ) : Set (Set ℕ) := {B | ∀ y, e y = i → y ∉ closure (x '' B)}
  have hd : ∀ i (A : Set ℕ), A.Infinite → ∃ B : Set ℕ, B.Infinite ∧ B ⊆ A ∧ B ∈ D i := by
    intro i A hA
    obtain ⟨B, C, hBA, hCA, hB, hC, hBC⟩ := exists_disjoint_closure_split hx hA
    by_cases hb : B ∈ D i
    · exact ⟨B, hB, hBA, hb⟩
    change ¬ (∀ y, e y = i → y ∉ closure (x '' B)) at hb
    push Not at hb
    obtain ⟨y, hy, hyB⟩ := hb
    refine ⟨C, hC, hCA, fun z hz ↦ ?_⟩
    rw [e.injective (hz.trans hy.symm)]
    exact disjoint_left.mp hBC hyB
  obtain ⟨C, hi, hc, hm⟩ := h D hd
  obtain ⟨B, hB, -⟩ := hm ∅
  have : Nonempty C := ⟨⟨B, hB⟩⟩
  have hne : (⋂ A : C, tailCluster x A).Nonempty := by
    refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (fun A : C ↦ tailCluster x A) ?_ (fun A ↦ tailCluster_nonempty x (hi _ A.property))
      (fun A ↦ (isClosed_tailCluster x A).isCompact) (fun A ↦ isClosed_tailCluster x A)
    intro A B
    rcases hc _ A.property _ B.property with hab | hba
    · exact ⟨A, Subset.rfl, tailCluster_mono x hab⟩
    · exact ⟨B, tailCluster_mono x hba, Subset.rfl⟩
  obtain ⟨y, hy⟩ := hne
  obtain ⟨A, hA, hD⟩ := hm (e y)
  exact hD y rfl (tailCluster_subset_closure x A (mem_iInter.mp hy ⟨A, hA⟩))

end TopologyByExample
