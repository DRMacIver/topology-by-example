/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedContinuum
import all TopologyByExample.Theorems.Consolidated.RigidPseudoArcTree
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Noncut roots for marked trees

The finite stages are connected and their union is dense. Deleting the countable
set of marks from this nondegenerate compact continuum leaves infinitely many
possible roots by the Baire theorem. Every puncture has finitely many components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.RigidPseudoArcTree.Marking

open Schedule (parent parent_lt)

variable {P : Type*} [TopologicalSpace P] (s : Marking P)

/-- A copy of the continuum embeds in the initial stage. -/
theorem nontrivial [Nontrivial P] : Nontrivial s.Tree :=
  (stagePiece_injective (o := s.base) (attachment := s.label) parent_lt 0).nontrivial

/-- The union of the connected finite stages is dense. -/
theorem connected [PreconnectedSpace P] : ConnectedSpace s.Tree := by
  let x : s.Tree := stagePiece parent_lt s.base s.label 0 s.base
  have hx (n : ℕ) : x ∈ finiteStage n := by
    intro i hi
    change pieceSeq parent_lt s.base s.label 0 s.base i = s.base
    simp [pieceSeq]
  have h : IsPreconnected (⋃ n, (finiteStage n : Set s.Tree)) :=
    isPreconnected_iUnion ⟨x, mem_iInter.mpr hx⟩ (preconnected_finiteStage parent_lt)
  exact { toNonempty := ⟨x⟩
          toPreconnectedSpace := ⟨h.subset_closure (subset_univ _)
            fun z _ ↦ dense_finiteStages parent_lt z⟩ }

variable [CompactSpace P] [T2Space P] [ConnectedSpace P] [Nontrivial P]

/-- There are finitely many components on deleting any point. -/
theorem finite_puncture (x : s.Tree) : Finite (ConnectedComponents ({x}ᶜ : Set s.Tree)) := by
  apply Nat.finite_of_card_ne_zero
  change punctureComponentCount x ≠ 0
  by_cases h : ∃ i k, s.point i k = x
  · obtain ⟨i, k, rfl⟩ := h
    rw [s.mark_count]
    omega
  rw [s.unmarked_component_count (fun i k he ↦ h ⟨i, k, he⟩)]
  decide

/-- Infinitely many distinct points can serve as roots with connected complement. -/
theorem exists_roots :
    ∃ r : ℕ → s.Tree, Injective r ∧ ∀ n, IsPreconnected ({r n}ᶜ : Set s.Tree) := by
  let M := range (fun q : ℕ × ℕ ↦ s.point q.1 q.2)
  let := s.nontrivial
  let := s.connected
  let := compactSpace_attached s.base parent s.label
  have hi : Mᶜ.Infinite := by
    intro hf
    have hu : (univ : Set s.Tree).Countable :=
      union_compl_self M ▸ (countable_range _).union hf.countable
    have hd := dense_biInter_of_isOpen (f := fun x : s.Tree ↦ ({x} : Set s.Tree)ᶜ)
      (fun _ _ ↦ isOpen_compl_singleton) hu (fun x _ ↦ dense_compl_singleton x)
    obtain ⟨x, hx⟩ := hd.nonempty
    exact (mem_iInter₂.mp hx x (mem_univ x)) rfl
  let : Infinite ↥Mᶜ := hi.to_subtype
  let e := Infinite.natEmbedding ↥Mᶜ
  refine ⟨fun n ↦ (e n).val, Subtype.val_injective.comp e.injective, fun n ↦ ?_⟩
  have h := s.unmarked_component_count (c := (e n).val)
    (fun i k he ↦ (e n).property ⟨(i, k), he⟩)
  unfold punctureComponentCount at h
  have hs := (Nat.card_eq_one_iff_unique.mp h).1
  apply isPreconnected_iff_preconnectedSpace.mpr
  refine preconnectedSpace_iff_connectedComponent.mpr fun x ↦ eq_univ_of_forall fun y ↦ ?_
  exact ConnectedComponents.coe_eq_coe'.mp (hs.elim _ _)

end TopologyByExample.RigidPseudoArcTree.Marking
