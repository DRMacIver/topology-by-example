/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrunedPuncture
public import TopologyByExample.Spaces.MarkedTreeRoots
import all TopologyByExample.Theorems.Consolidated.RigidPseudoArcTree

/-!
# Rigidity and roots after pruning a marked tree

All marks stay in the remaining subspace since they occur at finite stages.
They are still dense and still distinguished by their puncture counts.
The Baire theorem leaves infinitely many unmarked points for use as roots.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.RigidPseudoArcTree.Marking

open Schedule (parent_lt)

variable {P : Type*} [TopologicalSpace P] (s : Marking P) {S : Set s.Tree}
  (hS : ∀ n, finiteStage n ⊆ S)

/-- Every marked point belongs to the subtree. -/
def retainedPoint (i k : ℕ) : S :=
  ⟨s.point i k, hS _ (stagePiece_mem parent_lt i (s.marks k))⟩

include hS

/-- The marks remain dense in the subtree. -/
theorem dense_retained : DenseRange (fun p : ℕ × ℕ ↦ s.retainedPoint hS p.1 p.2) := by
  intro x
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, ← range_comp]
  exact s.dense_points x.val

/-- The first copy survives intact. -/
theorem nontrivial_subtree [Nontrivial P] : Nontrivial S := by
  let f : P → S := fun t ↦
    ⟨stagePiece parent_lt s.base s.label 0 t, hS 1 (stagePiece_mem parent_lt 0 t)⟩
  have hi : Injective f := fun _ _ h ↦ stagePiece_injective parent_lt 0 (congrArg Subtype.val h)
  exact hi.nontrivial

/-- The dense connected union of finite stages survives intact. -/
theorem connected_subtree [PreconnectedSpace P] : ConnectedSpace S := by
  let := s.connected
  have h := s.preconnected_inter_subtree hS (isPreconnected_univ (α := s.Tree))
    (Filter.Eventually.of_forall fun _ _ _ ↦ mem_univ _)
  rw [inter_univ] at h
  exact isConnected_iff_connectedSpace.mp ⟨⟨_, (s.retainedPoint hS 0 0).property⟩, h⟩

variable [ConnectedSpace P] [CompactSpace P] [T2Space P] [Nontrivial P]

/-- The surviving marks are still distinguished by their puncture counts. -/
theorem rigid_subtree : RigidSpace S := by
  apply rigidSpace_of_dense_unique_punctureComponentCount (s.dense_retained hS)
  rintro _ ⟨⟨i, k⟩, rfl⟩ y hy
  rw [s.puncture_count_subtree hS, s.puncture_count_subtree hS] at hy
  change punctureComponentCount y.val = punctureComponentCount (s.point i k) at hy
  rw [s.mark_count] at hy
  apply Subtype.ext
  by_cases hm : ∃ j l, s.point j l = y.val
  · obtain ⟨j, l, he⟩ := hm
    rw [← he, s.mark_count] at hy
    have hij : (j, l) = (i, k) := Schedule.multiplicity_injective (Nat.add_left_cancel hy)
    exact he.symm.trans (congrArg (fun p : ℕ × ℕ ↦ s.point p.1 p.2) hij)
  · rw [s.unmarked_component_count (fun j l h ↦ hm ⟨j, l, h⟩)] at hy
    omega

/-- Punctures still have finitely many components. -/
theorem finite_puncture_subtree (x : S) : Finite (ConnectedComponents ({x}ᶜ : Set S)) := by
  apply Nat.finite_of_card_ne_zero
  change punctureComponentCount x ≠ 0
  rw [s.puncture_count_subtree hS]
  by_cases h : ∃ i k, s.point i k = x.val
  · obtain ⟨i, k, he⟩ := h
    rw [← he, s.mark_count]
    omega
  rw [s.unmarked_component_count (fun i k he ↦ h ⟨i, k, he⟩)]
  decide

/-- A Polish subtree has infinitely many noncut points. -/
theorem exists_subtree_roots [PolishSpace S] :
    ∃ r : ℕ → S, Injective r ∧ ∀ n, IsPreconnected ({r n}ᶜ : Set S) := by
  let M := range (fun q : ℕ × ℕ ↦ s.retainedPoint hS q.1 q.2)
  let := s.nontrivial_subtree hS
  let := s.connected_subtree hS
  have hi : Mᶜ.Infinite := by
    intro hf
    have hu : (univ : Set S).Countable :=
      union_compl_self M ▸ (countable_range _).union hf.countable
    have hd := dense_biInter_of_isOpen (f := fun x : S ↦ ({x} : Set S)ᶜ)
      (fun _ _ ↦ isOpen_compl_singleton) hu (fun x _ ↦ dense_compl_singleton x)
    obtain ⟨x, hx⟩ := hd.nonempty
    exact (mem_iInter₂.mp hx x (mem_univ x)) rfl
  let : Infinite ↥Mᶜ := hi.to_subtype
  let e := Infinite.natEmbedding ↥Mᶜ
  refine ⟨fun n ↦ (e n).val, Subtype.val_injective.comp e.injective, fun n ↦ ?_⟩
  have h : punctureComponentCount (e n).val = 1 := by
    rw [s.puncture_count_subtree hS]
    exact s.unmarked_component_count (fun i k he ↦ (e n).property ⟨(i, k), Subtype.ext he⟩)
  unfold punctureComponentCount at h
  have hs := (Nat.card_eq_one_iff_unique.mp h).1
  apply isPreconnected_iff_preconnectedSpace.mpr
  refine preconnectedSpace_iff_connectedComponent.mpr fun x ↦ eq_univ_of_forall fun y ↦ ?_
  exact ConnectedComponents.coe_eq_coe'.mp (hs.elim _ _)

end TopologyByExample.RigidPseudoArcTree.Marking
