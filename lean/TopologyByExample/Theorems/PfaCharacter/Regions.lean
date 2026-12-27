/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch14PFA
public import TopologyByExample.Theorems.DeLaVega.GdeltaDensity

/-!
# Nonempty closed Gδ sets

These sets can be shrunk to meet open requirements. Compactness allows us to impose
countably many nested restrictions at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PfaCharacter

open Set Topology TopologicalSpace OrdinalCombinatorics CompactHausdorff

variable {X : Type} [TopologicalSpace X]

/-- A nonempty closed Gδ subset. -/
abbrev Region (X : Type) [TopologicalSpace X] :=
  {s : Set X // s.Nonempty ∧ IsClosed s ∧ IsGδ s}

namespace Region

/-- The whole space as a region. -/
def whole [Nonempty X] : Region X := ⟨Set.univ, univ_nonempty, isClosed_univ, isOpen_univ.isGδ⟩

theorem shrink [T4Space X] (B : Region X) {U : Set X} (ho : IsOpen U)
    (hu : (B.val ∩ U).Nonempty) : ∃ E : Region X, E ≤ B ∧ E.val ⊆ U := by
  obtain ⟨x, hx, hxu⟩ := hu
  obtain ⟨F, hf, hg, hfx, hd⟩ :=
    OpenProblems.Solutions.TbeOp0080.exists_isClosed_isGδ_mem_disjoint
      ho.isClosed_compl (notMem_compl_iff.2 hxu)
  refine ⟨⟨B.val ∩ F, ⟨x, hx, hfx⟩, B.property.2.1.inter hf, B.property.2.2.inter hg⟩,
    inter_subset_left, fun y hy ↦ ?_⟩
  exact notMem_compl_iff.1 (disjoint_left.mp hd hy.2)

theorem lower [CompactSpace X] {I : Type} [LinearOrder I] [Nonempty I] [Countable I]
    (f : I → Region X) (hf : Antitone f) : ∃ B, ∀ i, B ≤ f i := by
  have hd : Directed (· ⊇ ·) (fun i ↦ (f i).val) := fun i j ↦
    ⟨max i j, hf (le_max_left _ _), hf (le_max_right _ _)⟩
  have hh := fun i ↦ (f i).property.2.1
  have hn := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun i ↦ (f i).val) hd (fun i ↦ (f i).property.1) (fun i ↦ (hh i).isCompact) hh
  exact ⟨⟨_, hn, isClosed_iInter hh, IsGδ.iInter fun i ↦ (f i).property.2.2⟩,
    fun i ↦ iInter_subset _ i⟩

/-- If the chain is empty we may use its prescribed upper bound. -/
theorem lower_below [CompactSpace X] {I : Type} [LinearOrder I] [Countable I] (A : Region X)
    (f : I → Region X) (hf : Antitone f) (hb : ∀ i, f i ≤ A) :
    ∃ B, B ≤ A ∧ ∀ i, B ≤ f i := by
  cases isEmpty_or_nonempty I with
  | inl he => exact ⟨A, le_rfl, isEmptyElim⟩
  | inr hn =>
    obtain ⟨B, hB⟩ := lower f hf
    exact ⟨B, (hB hn.some).trans (hb _), hB⟩

end Region

end TopologyByExample.PfaCharacter
