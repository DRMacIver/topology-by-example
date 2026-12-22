/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianAttachmentActions
public import TopologyByExample.Theorems.ArtinianAttachmentCovers
public import TopologyByExample.Theorems.ArtinianAttachmentCuts
public import TopologyByExample.Theorems.ArtinianAttachmentDimension

/-!
# Artinian spaces with attached finite chains

The attachment either ends at its mark or continues past it. The two
choices control closed points, separation properties and cut points.
Finite attachments preserve many covering and symmetry properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.ChainAttachment

universe u

variable {X ι : Type u} {a : ι → X} {n : ℕ} {m : Fin (n + 1)}
  [TopologicalSpace X] [ArtinianSpace X] [T0Space X] [Finite ι]

/-- The basic invariants of an Artinian space with a finite family of attached chains. -/
theorem properties :
    ArtinianSpace (ChainAttachment a m) ∧ T0Space (ChainAttachment a m) ∧
    IsClosedEmbedding (old : X → ChainAttachment a m) ∧
    (Infinite X → #(ChainAttachment a m) = #X) ∧
    (PreconnectedSpace (ChainAttachment a m) ↔ PreconnectedSpace X) ∧
    (CompactSpace (ChainAttachment a m) ↔ CompactSpace X) ∧
    (CountablyCompactSpace (ChainAttachment a m) ↔ CountablyCompactSpace X) ∧
    (LindelofSpace (ChainAttachment a m) ↔ LindelofSpace X) ∧
    (CoherentSpace (ChainAttachment a m) ↔ CoherentSpace X) ∧
    (LocallyFiniteSpace (ChainAttachment a m) ↔ LocallyFiniteSpace X) ∧
    (LocallyCountableSpace (ChainAttachment a m) ↔ LocallyCountableSpace X) := by
  refine ⟨inferInstance, inferInstance, old_closed, fun _ ↦ cardinality,
    ⟨fun _ ↦ ?_, fun _ ↦ preconnected⟩, covers⟩
  have surj : Function.Surjective (project : ChainAttachment a m → X) := fun x ↦ ⟨old x, rfl⟩
  exact preconnectedSpace_iff_univ.mpr (by
    rw [← surj.range_eq, ← image_univ]
    exact isPreconnected_univ.image _ continuous_project.continuousOn)

/-- The action on the attachment is determined by the action on the marks. -/
theorem symmetries (h : PreservesOld a m) (ha : ∀ i j, a i ⤳ a j → i = j)
    (hp : ∀ f : X ≃ₜ X, ∃ s : Equiv.Perm ι, ∀ i, f (a i) = a (s i)) :
    (∃ F : (X ≃ₜ X) ≃* (ChainAttachment a m ≃ₜ ChainAttachment a m),
      (∀ f x, F f (old x) = old (f x)) ∧ ∀ f i j, F f (arm i j) = arm i j ↔ f (a i) = a i) ∧
    (HomeomorphismFixedPointProperty (ChainAttachment a m) ↔ HomeomorphismFixedPointProperty X) ∧
    (Stabilizers (ChainAttachment a m) ↔ Stabilizers X) :=
  ⟨actions h ha hp, action_signs h ha hp⟩

omit [ArtinianSpace X] [T0Space X] [Finite ι] in
/-- A chain extending past a mark in a space without closed points introduces
closed points and preserves collectionwise Hausdorffness. -/
theorem terminal [Nonempty ι] (hn : ¬ HasClosedPoint X) (hm : m < ⊤) :
    HasClosedPoint (ChainAttachment a m) ∧
    CollectionwiseHausdorffSpace (ChainAttachment a m) ∧
    ¬ PseudonormalSpace (ChainAttachment a m) ∧ PreservesOld a m ∧
    (m = 0 → PreconnectedSpace X → HasCutPoint (ChainAttachment a m)) ∧
    (0 < m → ¬HasCutPoint X → ¬HasCutPoint (ChainAttachment a m)) :=
  ⟨new_closed hm, collectionwise hn, not_pseudonormal hm, preserves_of_no_closed hm hn,
    fun he _ ↦ hasCutPoint he hm, fun h ↦ no_cut h hn⟩

omit [ArtinianSpace X] [T0Space X] [Finite ι] in
/-- Adding one predecessor to each closed mark introduces cut points,
preserving separation properties and covering dimension. -/
theorem predecessor [Nonempty ι] [Nontrivial X] (hc : ∀ i, IsClosed ({a i} : Set X)) :
    (HasClosedPoint (ChainAttachment a (0 : Fin 1)) ↔ HasClosedPoint X) ∧
    (CollectionwiseHausdorffSpace (ChainAttachment a (0 : Fin 1)) ↔
      CollectionwiseHausdorffSpace X) ∧
    (PseudonormalSpace (ChainAttachment a (0 : Fin 1)) ↔ PseudonormalSpace X) ∧
    (∀ d, CoveringDimLe (ChainAttachment a (0 : Fin 1)) d ↔ CoveringDimLe X d) ∧
    (PreconnectedSpace X → HasCutPoint (ChainAttachment a (0 : Fin 1))) ∧
    ((∀ x : X, IsOpen {x} → ∃ y, x ⤳ y ∧ x ≠ y ∧ ¬IsClosed {y}) →
      PreservesOld a (0 : Fin 1)) := by
  have h : (0 : Fin (0 + 1)) = ⊤ := rfl
  exact ⟨closedPoint_iff h, collectionwise_iff h, pseudonormal_iff h,
    fun _ ↦ dimension_iff h, fun _ ↦ hasCutPoint_of_closed (Classical.arbitrary ι) (hc _),
    preserves_of_closed hc⟩

end TopologyByExample.ChainAttachment
