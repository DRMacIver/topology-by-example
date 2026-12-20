/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesCompactDim

/-!
# Weak infinite dimension from a totally disconnected remainder

Cover the complement of the remainder by countably many zero-dimensional subspaces.
For each closed pair after the first, choose a partition missing the corresponding
subspace. Their common intersection is a compact subset of the totally disconnected
remainder and is therefore zero-dimensional. A partition for the first pair can now
avoid that intersection.

The partition argument adapts the proof for Pol's compactum in `Spaces/RSWPol`, written
by Gemini (Google's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X]

/-- A countable cover by countable-dimensional subspaces gives countable dimension. -/
public theorem countableDimensional_of_countable_cover {ι : Type*} [Countable ι]
    (S : ι → Set X) (hc : ⋃ i, S i = univ) (hd : ∀ i, CountableDimensionalSpace (S i)) :
    CountableDimensionalSpace X := by
  rcases isEmpty_or_nonempty X with h | h
  · exact countableDimensional_of_subsingleton
  obtain ⟨x⟩ := h
  obtain ⟨i, _⟩ := mem_iUnion.mp (hc.symm.subset (mem_univ x))
  have : Nonempty ι := ⟨i⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (ι × ℕ)
  choose Z hz hdim using fun i ↦ (hd i).out
  let U (p : ι × ℕ) := Subtype.val '' Z p.1 p.2
  refine ⟨fun n ↦ U (e n), eq_univ_of_forall fun y ↦ ?_, fun n ↦ ?_⟩
  · obtain ⟨j, hy⟩ := mem_iUnion.mp (hc.symm.subset (mem_univ y))
    obtain ⟨k, hk⟩ := mem_iUnion.mp ((hz j).symm.subset (mem_univ (⟨y, hy⟩ : S j)))
    obtain ⟨n, hn⟩ := he (j, k)
    refine mem_iUnion.mpr ⟨n, ?_⟩
    rw [hn]
    exact mem_image_of_mem Subtype.val hk
  · exact (Homeomorph.zeroDimensionalSpace_iff
      (IsEmbedding.subtypeVal.homeomorphImage (Z _ _))).mp (hdim _ _)

/-- A compact metrizable space is weakly infinite-dimensional if it is the union of a
totally disconnected set and a countable-dimensional complement. -/
public theorem weaklyInfiniteDimensional_of_td_remainder [CompactSpace X] [MetrizableSpace X]
    {M : Set X} (hm : IsTotallyDisconnected M) (hc : CountableDimensionalSpace (Mᶜ : Set X)) :
    WeaklyInfiniteDimensionalSpace X := by
  obtain ⟨Z, hz, hd⟩ := hc.out
  have hd' (k : ℕ) : ZeroDimensionalSpace (Subtype.val '' Z k) :=
    (Homeomorph.zeroDimensionalSpace_iff
      (IsEmbedding.subtypeVal.homeomorphImage (Z k))).mp (hd k)
  refine ⟨fun A B hab ↦ ?_⟩
  choose L hl hdisj using fun k : ℕ ↦
    exists_partitionBetween_disjoint_of_zeroDimensional (hd' k)
      (hab (k + 1)).1 (hab (k + 1)).2.1 (hab (k + 1)).2.2
  let K := ⋂ k, L k
  have hk : K ⊆ M := by
    intro x hx
    by_contra hn
    let y : (Mᶜ : Set X) := ⟨x, hn⟩
    obtain ⟨k, hy⟩ := mem_iUnion.mp (hz.symm.subset (mem_univ y))
    exact disjoint_left.mp (hdisj k) (mem_iInter.mp hx k) ⟨y, hy, rfl⟩
  have hkc : IsClosed K := isClosed_iInter fun k ↦ (hl k).1
  have : CompactSpace K := isCompact_iff_compactSpace.mp hkc.isCompact
  have : TotallyDisconnectedSpace K :=
    totallyDisconnectedSpace_subtype_iff.mpr fun s hs ↦ hm s (hs.trans hk)
  have : PunctiformSpace K := totallyDisconnected_punctiform
  have hkd : ZeroDimensionalSpace K := sigmaCompact_regular_t1_punctiform_zeroDimensional
  obtain ⟨F, hf, hfk⟩ := exists_partitionBetween_disjoint_of_zeroDimensional hkd
    (hab 0).1 (hab 0).2.1 (hab 0).2.2
  let P : ℕ → Set X
    | 0 => F
    | k + 1 => L k
  refine ⟨P, fun n ↦ ?_, eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  · cases n with
    | zero => exact hf
    | succ k => exact hl k
  · exact disjoint_left.mp hfk (mem_iInter.mp hx 0)
      (mem_iInter.mpr fun k ↦ mem_iInter.mp hx (k + 1))

end TopologyByExample.PolishSpaces
