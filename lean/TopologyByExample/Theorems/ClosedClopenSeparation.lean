/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParovicenkoConditions

/-!
# Closed subspaces and the clopen separation property

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [ZeroDimensionalSpace X]

/-- A clopen set of a closed compact subspace extends to an ambient clopen set. -/
theorem exists_clopen_extension {K : Set X} (hK : IsClosed K) (C : Clopens K) :
    ∃ D : Clopens X, (Subtype.val : K → X) ⁻¹' (D : Set X) = (C : Set K) := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK.isCompact
  have hC := C.isClosed.isCompact.image continuous_subtypeVal
  have hCc := C.isClopen.compl.isClosed.isCompact.image continuous_subtypeVal
  have hd : Subtype.val '' (C : Set K) ⊆ (Subtype.val '' (C : Set K)ᶜ)ᶜ := by
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    have hxy : y = x := Subtype.ext he
    exact hy (hxy.symm ▸ hx)
  obtain ⟨D, hCD, hDC⟩ := exists_clopen_between hC hCc.isClosed.isOpen_compl hd
  refine ⟨D, ?_⟩
  ext x
  constructor
  · intro hx
    by_contra hn
    exact hDC hx (mem_image_of_mem Subtype.val hn)
  · exact fun hx ↦ hCD (mem_image_of_mem Subtype.val hx)

/-- Countable clopen separation is inherited by closed subspaces of a compact
zero-dimensional Hausdorff space. -/
theorem CountableSeparation.closed {K : Set X} (h : CountableSeparation X)
    (hK : IsClosed K) : CountableSeparation K := by
  intro A B hd
  choose U hU using fun n ↦ exists_clopen_extension hK (A n)
  choose V hV using fun n ↦ exists_clopen_extension hK (B n)
  let L (n : ℕ) : Clopens X := ⟨(U n : Set X) \ ⋃ i ∈ Finset.range (n + 1), (V i : Set X),
    (U n).isClopen.diff (isClopen_biUnion_finset fun i _ ↦ (V i).isClopen)⟩
  let R (n : ℕ) : Clopens X := ⟨(V n : Set X) \ ⋃ i ∈ Finset.range (n + 1), (U i : Set X),
    (V n).isClopen.diff (isClopen_biUnion_finset fun i _ ↦ (U i).isClopen)⟩
  have hdis : Disjoint (⋃ n, (L n : Set X)) (⋃ n, (R n : Set X)) := by
    apply disjoint_iUnion_left.mpr
    intro n
    apply disjoint_iUnion_right.mpr
    intro m
    apply disjoint_left.mpr
    intro x hx hy
    rcases le_total n m with hnm | hmn
    · exact hy.2 (mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨Finset.mem_range.mpr (by omega), hx.1⟩⟩)
    · exact hx.2 (mem_iUnion.mpr ⟨m, mem_iUnion.mpr ⟨Finset.mem_range.mpr (by omega), hy.1⟩⟩)
  have hAL (n : ℕ) : (A n : Set K) ⊆ Subtype.val ⁻¹' (L n : Set X) := by
    intro x hx
    refine ⟨?_, ?_⟩
    · exact (show x ∈ Subtype.val ⁻¹' (U n : Set X) from (hU n).symm ▸ hx)
    · intro hn
      obtain ⟨i, hi⟩ := mem_iUnion.mp hn
      obtain ⟨_, hxi⟩ := mem_iUnion.mp hi
      have hxB : x ∈ B i := by
        change x ∈ (B i : Set K)
        rw [← hV i]
        exact hxi
      exact disjoint_left.mp hd (mem_iUnion.mpr ⟨n, hx⟩) (mem_iUnion.mpr ⟨i, hxB⟩)
  have hBR (n : ℕ) : (B n : Set K) ⊆ Subtype.val ⁻¹' (R n : Set X) := by
    intro x hx
    refine ⟨?_, ?_⟩
    · exact (show x ∈ Subtype.val ⁻¹' (V n : Set X) from (hV n).symm ▸ hx)
    · intro hn
      obtain ⟨i, hi⟩ := mem_iUnion.mp hn
      obtain ⟨_, hxi⟩ := mem_iUnion.mp hi
      have hxA : x ∈ A i := by
        change x ∈ (A i : Set K)
        rw [← hU i]
        exact hxi
      exact disjoint_left.mp hd (mem_iUnion.mpr ⟨i, hxA⟩) (mem_iUnion.mpr ⟨n, hx⟩)
  obtain ⟨C, hLC, hRC⟩ := h L R hdis
  refine ⟨⟨Subtype.val ⁻¹' (C : Set X), C.isClopen.preimage continuous_subtypeVal⟩, ?_, ?_⟩
  · intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact hLC (mem_iUnion.mpr ⟨n, hAL n hn⟩)
  · intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact hRC (mem_iUnion.mpr ⟨n, hBR n hn⟩)

end TopologyByExample.ClopenPatterns
