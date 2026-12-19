/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PseudoTreeRigidity
import all TopologyByExample.Theorems.Consolidated.RigidPseudoArcTree
public import TopologyByExample.Theorems.PolishSpacesPseudoArcBase

/-!
# Roots in the rigid tree of pseudo-arcs

The initial pseudo-arc rules out countable dispersion, so deleting the countable
set of marks leaves infinitely many possible roots. Each has connected complement.
All points have only finitely many puncture components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample

/-- Countable dispersion pulls back along a continuous injection. -/
theorem countableDispersion_of_continuous_injective {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : Continuous f)
    (hi : Injective f) (h : HasCountableDispersionSet Y) : HasCountableDispersionSet X := by
  obtain ⟨D, hc, ht⟩ := h.exists_set
  refine ⟨f ⁻¹' D, hc.preimage hi, ?_⟩
  intro s hs hsc a ha b hb
  have him : f '' s ⊆ Dᶜ := by rintro _ ⟨x, hx, rfl⟩; exact hs hx
  exact hi (ht _ him (hsc.image _ hf.continuousOn) ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)

namespace RigidPseudoArcTree.Schedule

/-- The tree is compact, being closed in the product of pseudo-arcs. -/
theorem compact : CompactSpace Space := compactSpace_attached base parent attachment

/-- The tree is Polish. -/
theorem polish : PolishSpace Space := by
  let : IsCompletelyMetrizableSpace PseudoArcConstruction.Space :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  exact polishSpace_attached base parent attachment

/-- The initial piece gives a nondegenerate subspace. -/
theorem nontrivial : Nontrivial Space :=
  (stagePiece_injective (o := base) (attachment := attachment) parent_lt 0).nontrivial

/-- The union of the connected finite stages is dense. -/
theorem connected : PreconnectedSpace Space := by
  let x : Space := stagePiece parent_lt base attachment 0 base
  have hx (n : ℕ) : x ∈ finiteStage n := by
    intro i hi
    change pieceSeq parent_lt base attachment 0 base i = base
    simp [pieceSeq]
  have h : IsPreconnected (⋃ n, (finiteStage n : Set Space)) :=
    isPreconnected_iUnion ⟨x, mem_iInter.mpr hx⟩ (preconnected_finiteStage parent_lt)
  exact ⟨h.subset_closure (subset_univ _) fun z _ ↦ dense_finiteStages parent_lt z⟩

/-- Paths are constant in every coordinate. -/
theorem totallyPathDisconnected : TotallyPathDisconnectedSpace Space := by
  let := PseudoArcConstruction.totallyPathDisconnectedSpace
  exact totallyPathDisconnectedSpace_attached base parent attachment

/-- A countable dispersion set would induce one on the initial pseudo-arc. -/
theorem no_countableDispersion : ¬HasCountableDispersionSet Space := fun h ↦
  PolishSpaces.pseudoArc_not_hasCountableDispersionSet
    (countableDispersion_of_continuous_injective
      (continuous_stagePiece (o := base) (attachment := attachment) parent_lt 0)
      (stagePiece_injective parent_lt 0) h)

/-- There are finitely many components on deleting any point. -/
theorem finite_puncture (x : Space) : Finite (ConnectedComponents ({x}ᶜ : Set Space)) := by
  apply Nat.finite_of_card_ne_zero
  change punctureComponentCount x ≠ 0
  by_cases h : ∃ i k, markPoint i k = x
  · obtain ⟨i, k, rfl⟩ := h
    rw [mark_component_count]
    omega
  rw [unmarked_component_count (fun i k he ↦ h ⟨i, k, he⟩)]
  decide

/-- Infinitely many distinct points can serve as roots with connected complement. -/
theorem exists_roots :
    ∃ r : ℕ → Space, Injective r ∧ ∀ n, IsPreconnected ({r n}ᶜ : Set Space) := by
  let M := range (fun q : ℕ × ℕ ↦ markPoint q.1 q.2)
  have hi : Mᶜ.Infinite := by
    intro hf
    have hu : (univ : Set Space).Countable :=
      union_compl_self M ▸ (countable_range _).union hf.countable
    exact no_countableDispersion ⟨univ, hu, by rw [compl_univ]; exact isTotallyDisconnected_empty⟩
  let : Infinite ↥Mᶜ := hi.to_subtype
  let e := Infinite.natEmbedding ↥Mᶜ
  refine ⟨fun n ↦ (e n).val, Subtype.val_injective.comp e.injective, fun n ↦ ?_⟩
  have h := unmarked_component_count (c := (e n).val)
    (fun i k he ↦ (e n).property ⟨(i, k), he⟩)
  unfold punctureComponentCount at h
  have hs := (Nat.card_eq_one_iff_unique.mp h).1
  apply isPreconnected_iff_preconnectedSpace.mpr
  refine preconnectedSpace_iff_connectedComponent.mpr fun x ↦ eq_univ_of_forall fun y ↦ ?_
  exact ConnectedComponents.coe_eq_coe'.mp (hs.elim _ _)

end RigidPseudoArcTree.Schedule
end TopologyByExample
