/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Height
import TopologyByExample.Spaces.WideDiscreteBounds
import all TopologyByExample.Theorems.AlphaProductsPlans

/-!
# Combining countably many promises

When all finite blocks are safe, treat the entire matrix as countably many
extra promises and choose a reserve of points dense in labels, almost
disjoint from all promises. A common almost union of the matrix can now be
trimmed away from this reserve. Compare the stronger invariant for the
first gap, where we only promised to capture infinitely many rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.BranchPromises.Heights

open PsiPartitions CardinalCharacteristics

variable {I : Type} {P : I → Set ℕ} {s : ℕ → Set ℕ}

private theorem combined (h : ∀ H : Set ℕ, H.Finite → Available P (block s H)) :
    Available (Sum.elim P s) ∅ := by
  intro U ho hu J
  refine (h J.toRight J.toRight.finite_toSet U ho hu J.toLeft).mono ?_
  rintro z ⟨hz, hn⟩
  refine ⟨hz, fun he ↦ hn ?_⟩
  obtain ⟨i | n, hm, hp⟩ := mem_iUnion₂.mp (he.resolve_left (notMem_empty _))
  · exact .inr (mem_iUnion₂.mpr ⟨i, Finset.mem_toLeft.mpr hm, hp⟩)
  exact .inl (mem_iUnion₂.mpr ⟨n, Finset.mem_toRight.mpr hm, hp⟩)

private theorem almost_union (hi : #I < pseudoIntersectionNumber)
    (ho : ∀ n i, (s n ∩ P i).Finite) :
    ∃ D ⊆ ⋃ n, s n, (∀ n, (s n \ D).Finite) ∧ ∀ i, (D ∩ P i).Finite := by
  obtain ⟨D, hd, hs, hf⟩ := WideDiscrete.thin (s := s) (fun _ ↦ to_countable _)
    (fun i ↦ (P i)ᶜ) (fun i n ↦ by simpa only [sdiff_compl] using ho n i)
    (hi.trans_le pseudoIntersectionNumber_le_boundingNumber)
  exact ⟨D, hd, hs, fun i ↦ by simpa only [sdiff_compl] using hf i⟩

/-- A single reserve meeting every nonempty open set of labels infinitely
and orthogonal to all the promises. -/
theorem reserve (hi : #I < pseudoIntersectionNumber) (hr : Available P ∅) :
    ∃ D : Set ℕ, (∀ i, (D ∩ P i).Finite) ∧
      ∀ U, IsOpen U → U.Nonempty → (D ∩ tag ⁻¹' U).Infinite := by
  obtain ⟨B, hc, hn, hb⟩ := exists_countable_basis Bits
  have : Countable B := hc
  have : Nonempty B := by
    obtain ⟨U, hu, _⟩ := hb.exists_subset_of_mem_open (mem_univ (fun _ : ℕ ↦ false)) isOpen_univ
    exact ⟨U, hu⟩
  obtain ⟨e, he⟩ := exists_surjective_nat B
  have ht (n : ℕ) : ∃ A ⊆ tag ⁻¹' (e n).val, A.Infinite ∧ ∀ i, (A ∩ P i).Finite := by
    have hu : ¬Available P (tag ⁻¹' (e n).val) := by
      intro h
      have hne : (e n).val.Nonempty :=
        ne_empty_iff_nonempty.mp (fun he' ↦ hn (he' ▸ (e n).property))
      exact h _ (hb.isOpen (e n).property) hne ∅ (by simp [block])
    obtain ⟨_, A, ha, ht⟩ := choose_inside hi hr (fun _ ↦ fun _ ↦ false) hu
    exact ⟨A, ha, ht.infinite, fun i ↦ by rw [inter_comm]; exact ht.previous i⟩
  choose s hs hs' hf using ht
  obtain ⟨D, _, hD, hd⟩ := almost_union hi hf
  refine ⟨D, hd, fun U ho hu ↦ ?_⟩
  obtain ⟨x, hx⟩ := hu
  obtain ⟨V, hv, _, hV⟩ := hb.exists_subset_of_mem_open hx ho
  obtain ⟨n, hn'⟩ := he ⟨V, hv⟩
  have hsub := hs n
  rw [hn'] at hsub
  refine ((hs' n).sdiff (hD n)).mono ?_
  rintro z ⟨hz, hnz⟩
  exact ⟨by_contra fun h ↦ hnz ⟨hz, h⟩, hV (hsub hz)⟩

/-- Whenever every finite block is safe and the matrix is orthogonal to
all earlier traces, add a single promise capturing every row almost
entirely. -/
theorem combine (hi : #I < pseudoIntersectionNumber) {F : I → Set ℕ}
    (ho : ∀ n i, (s n ∩ F i).Finite)
    (h : ∀ H : Set ℕ, H.Finite → Available P (block s H)) :
    ∃ C ⊆ ⋃ n, s n, Available P C ∧ (∀ i, (C ∩ F i).Finite) ∧ ∀ n, (s n \ C).Finite := by
  obtain ⟨D, hd, hD⟩ := reserve (PowerMatrices.add_countable hi) (combined h)
  obtain ⟨U, hu, hs, hf⟩ := almost_union hi ho
  refine ⟨U \ D, sdiff_subset.trans hu, ?_, fun i ↦
    (hf i).subset (inter_subset_inter sdiff_subset Subset.rfl), fun n ↦ ?_⟩
  · intro V hv hne J
    have hfin : (⋃ i ∈ J, D ∩ P i).Finite :=
      J.finite_toSet.biUnion (fun i _ ↦ hd (.inl i))
    refine ((hD V hv hne).sdiff hfin).mono ?_
    rintro z ⟨⟨hz, hz'⟩, hn⟩
    refine ⟨hz', fun h' ↦ hn ?_⟩
    obtain ⟨i, hi', hp⟩ := mem_iUnion₂.mp (h'.resolve_left (fun h'' ↦ h''.2 hz))
    exact mem_iUnion₂.mpr ⟨i, hi', hz, hp⟩
  refine ((hs n).union (hd (.inr n))).subset fun z hz ↦ ?_
  by_cases h' : z ∈ D
  · exact .inr ⟨h', hz.1⟩
  exact .inl ⟨hz.1, fun h'' ↦ hz.2 ⟨h'', h'⟩⟩

end TopologyByExample.Alpha.BranchPromises.Heights
