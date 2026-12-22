/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Countable unions of weakly infinite-dimensional subspaces

Assign an infinite subsequence of the closed pairs to each subspace. Enlarge the pairs
to disjoint closed neighbourhoods before taking their traces. This gives enough room
to extend the relative partitions by complete normality, even for nonclosed subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X]

private theorem disjoint_closure_union_side {A B U V S : Set X} {P Q : Set S}
    (ha : IsClosed A) (hu : U ∈ 𝓝ˢ A) (hv : V ∈ 𝓝ˢ B) (hd : Disjoint U V)
    (hp : Subtype.val ⁻¹' U ⊆ P) (hq : Subtype.val ⁻¹' V ⊆ Q)
    (ho : IsOpen Q) (hpq : Disjoint P Q) :
    Disjoint (closure (A ∪ Subtype.val '' P)) (B ∪ Subtype.val '' Q) := by
  rw [closure_union, ha.closure_eq]
  refine Disjoint.union_left (Disjoint.union_right
    (hd.mono (subset_of_mem_nhdsSet hu) (subset_of_mem_nhdsSet hv)) ?_)
    (Disjoint.union_right ?_ ?_)
  · exact (disjoint_image_right.mpr (hpq.mono_left hp)).mono_left (subset_of_mem_nhdsSet hu)
  · have h : Disjoint (Subtype.val '' P) V := disjoint_image_left.mpr (hpq.mono_right hq)
    exact ((h.mono_right interior_subset).closure_left isOpen_interior).mono_right
      (subset_interior_iff_mem_nhdsSet.mpr hv)
  · rw [disjoint_image_right, ← IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
    exact hpq.closure_left ho

variable [CompletelyNormalSpace X]

/-- The intersection of the ambient partitions can be made to miss a prescribed weakly
infinite-dimensional subspace. -/
private theorem exists_partitions_avoiding {S : Set X} (hs : WeaklyInfiniteDimensionalSpace S)
    (A B : ℕ → Set X) (hab : ∀ n, IsClosed (A n) ∧ IsClosed (B n) ∧ Disjoint (A n) (B n)) :
    ∃ L : ℕ → Set X, (∀ n, IsPartitionBetween (L n) (A n) (B n)) ∧ Disjoint (⋂ n, L n) S := by
  have henlarge (n : ℕ) : ∃ U V : Set X, U ∈ 𝓝ˢ (A n) ∧ V ∈ 𝓝ˢ (B n) ∧
      IsClosed U ∧ IsClosed V ∧ Disjoint U V := by
    obtain ⟨ha, hb, hd⟩ := hab n
    obtain ⟨U, ⟨hu, huc⟩, V, ⟨hv, hvc⟩, huv⟩ :=
      (disjoint_nhdsSet_nhdsSet ha hb hd).exists_mem_filter_basis
        (closed_nhdsSet_basis _ ha) (closed_nhdsSet_basis _ hb)
    exact ⟨U, V, hu, hv, huc, hvc, huv⟩
  choose U V hu hv huc hvc huv using henlarge
  obtain ⟨K, hk, he⟩ := hs.out (fun n ↦ Subtype.val ⁻¹' U n) (fun n ↦ Subtype.val ⁻¹' V n)
    fun n ↦ ⟨(huc n).preimage continuous_subtypeVal, (hvc n).preimage continuous_subtypeVal,
      (huv n).preimage Subtype.val⟩
  have hext (n : ℕ) : ∃ L : Set X, IsPartitionBetween L (A n) (B n) ∧
      Subtype.val ⁻¹' L ⊆ K n := by
    obtain ⟨-, P, Q, hpo, hqo, hpq, hp, hq, heq⟩ := hk n
    have h₁ := disjoint_closure_union_side (hab n).1 (hu n) (hv n) (huv n) hp hq hqo hpq
    have h₂ := disjoint_closure_union_side (hab n).2.1 (hv n) (hu n) (huv n).symm
      hq hp hpo hpq.symm
    obtain ⟨W, Z, hw, hz, hw', hz', hwz⟩ :=
      separatedNhds_iff_disjoint.mpr (completely_normal h₁ h₂.symm)
    refine ⟨(W ∪ Z)ᶜ, ⟨(hw.union hz).isClosed_compl, W, Z, hw, hz, hwz,
      subset_union_left.trans hw', subset_union_left.trans hz', (compl_compl _).symm⟩, ?_⟩
    intro x hx
    by_contra hx'
    have h : x ∈ P ∪ Q := heq.symm.subset hx'
    rcases h with h | h
    · exact hx (Or.inl (hw' (Or.inr (mem_image_of_mem _ h))))
    · exact hx (Or.inr (hz' (Or.inr (mem_image_of_mem _ h))))
  choose L hl hsub using hext
  refine ⟨L, hl, disjoint_left.mpr fun x hx hxs ↦ ?_⟩
  have h : (⟨x, hxs⟩ : S) ∈ ⋂ n, K n :=
    mem_iInter.mpr fun n ↦ hsub n (mem_iInter.mp hx n)
  exact he.subset h

/-- A completely normal space covered by countably many weakly infinite-dimensional
subspaces is weakly infinite-dimensional. -/
public theorem weaklyInfiniteDimensional_of_countable_union {F : ℕ → Set X}
    (hcov : (⋃ k, F k) = univ) (hwid : ∀ k, WeaklyInfiniteDimensionalSpace (F k)) :
    WeaklyInfiniteDimensionalSpace X := by
  refine ⟨fun A B hab ↦ ?_⟩
  choose L hl hd using fun k ↦ exists_partitions_avoiding (hwid k)
    (fun m ↦ A (Nat.pair k m)) (fun m ↦ B (Nat.pair k m)) (fun m ↦ hab (Nat.pair k m))
  refine ⟨fun n ↦ L (Nat.unpair n).1 (Nat.unpair n).2, fun n ↦ ?_,
    eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  · simpa only [Nat.pair_unpair] using hl (Nat.unpair n).1 (Nat.unpair n).2
  · obtain ⟨k, hk⟩ := mem_iUnion.mp (hcov.symm.subset (mem_univ x))
    refine disjoint_left.mp (hd k) (mem_iInter.mpr fun m ↦ ?_) hk
    simpa only [Nat.unpair_pair] using mem_iInter.mp hx (Nat.pair k m)

end TopologyByExample.PolishSpaces
