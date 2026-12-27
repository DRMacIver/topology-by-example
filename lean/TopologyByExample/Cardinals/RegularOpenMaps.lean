/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenAlgebras
import Mathlib.Tactic.TypeStar

/-!
# Regular open sets and dense images

Pulling an open set back along a continuous map with dense range and
taking the interior of its closure gives an injection on regular open
sets. An open or dense embedding allows an injection in the opposite
direction by taking the interior of the closure of the image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.Cardinals

universe u v

section Maps

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- On a dense image, a regular open set can be recovered from the closure of its
inverse image. -/
theorem regularOpen_preimage_injective (hf : Continuous f) (hd : DenseRange f) :
    Injective (fun V : {V : Set Y | IsRegularOpen V} ↦
      (⟨interior (closure (f ⁻¹' V.val)), isRegularOpen_interior_closure _⟩ :
        {U : Set X | IsRegularOpen U})) := by
  have key {V W : Set Y} (hv : IsRegularOpen V) (hw : IsRegularOpen W)
      (h : interior (closure (f ⁻¹' V)) ⊆ interior (closure (f ⁻¹' W))) : V ⊆ W := by
    have hs : f ⁻¹' V ⊆ f ⁻¹' (closure W) :=
      (interior_maximal subset_closure (hv.isOpen.preimage hf)).trans
        (h.trans (interior_subset.trans (closure_minimal (preimage_mono subset_closure)
          (isClosed_closure.preimage hf))))
    have ht : V ⊆ closure W :=
      (hd.subset_closure_image_preimage_of_isOpen hv.isOpen).trans
        (closure_minimal (image_subset_iff.mpr hs) isClosed_closure)
    exact (interior_maximal ht hv.isOpen).trans hw.le
  intro V W e
  have h := congrArg Subtype.val e
  exact Subtype.ext (subset_antisymm (key V.property W.property h.le)
    (key W.property V.property h.ge))

/-- Restriction is a left inverse to regularization of the image when images of open
sets lie inside the interiors of their closures. -/
theorem regularOpen_image_injective (hf : IsInducing f)
    (ho : ∀ U : Set X, IsOpen U → f '' U ⊆ interior (closure (f '' U))) :
    Injective (fun U : {U : Set X | IsRegularOpen U} ↦
      (⟨interior (closure (f '' U.val)), isRegularOpen_interior_closure _⟩ :
        {V : Set Y | IsRegularOpen V})) := by
  have key (U : Set X) (hu : IsRegularOpen U) :
      f ⁻¹' interior (closure (f '' U)) = U := by
    refine subset_antisymm ?_ (image_subset_iff.mp (ho U hu.isOpen))
    apply subset_trans _ hu.le
    apply interior_maximal _ (isOpen_interior.preimage hf.continuous)
    rw [hf.closure_eq_preimage_closure_image]
    exact preimage_mono interior_subset
  intro U V e
  exact Subtype.ext ((key _ U.property).symm.trans
    ((congrArg (fun A ↦ f ⁻¹' A) (congrArg Subtype.val e)).trans (key _ V.property)))

/-- Images of open sets under a dense inducing map are relatively open and locally dense. -/
theorem image_subset_interior_closure (hf : IsInducing f) (hd : DenseRange f)
    (U : Set X) (hu : IsOpen U) : f '' U ⊆ interior (closure (f '' U)) := by
  obtain ⟨V, hv, rfl⟩ := hf.isOpen_iff.mp hu
  exact (image_preimage_subset f V).trans
    (interior_maximal (hd.subset_closure_image_preimage_of_isOpen hv) hv)

end Maps

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- Continuous maps with dense range do not increase the regular open count. -/
theorem regularOpenCount_le_of_denseRange (hf : Continuous f) (hd : DenseRange f) :
    regularOpenCount Y ≤ regularOpenCount X :=
  max_le_max le_rfl (mk_le_of_injective (regularOpen_preimage_injective hf hd))

/-- A continuous surjection does not increase the regular open count. -/
theorem regularOpenCount_le_of_surjective (hf : Continuous f) (hs : Surjective f) :
    regularOpenCount Y ≤ regularOpenCount X :=
  regularOpenCount_le_of_denseRange hf hs.denseRange

/-- An open subspace has at most as many regular open sets as the whole space. -/
theorem regularOpenCount_le_of_openEmbedding (hf : IsOpenEmbedding f) :
    regularOpenCount X ≤ regularOpenCount Y :=
  max_le_max le_rfl (mk_le_of_injective (regularOpen_image_injective hf.isInducing
    fun U hu ↦ interior_maximal subset_closure (hf.isOpenMap U hu)))

/-- Passing to a dense subspace leaves the regular open count unchanged. -/
theorem regularOpenCount_eq_of_dense (hf : IsInducing f) (hd : DenseRange f) :
    regularOpenCount X = regularOpenCount Y :=
  le_antisymm (max_le_max le_rfl (mk_le_of_injective (regularOpen_image_injective hf
    (image_subset_interior_closure hf hd)))) (regularOpenCount_le_of_denseRange hf.continuous hd)

/-- A regular open set is determined by its trace on a dense set. -/
theorem regularOpenCount_le_two_pow_density (X : Type u) [TopologicalSpace X] :
    regularOpenCount X ≤ 2 ^ density X := by
  obtain ⟨D, hd, hm⟩ := exists_dense_mk_le_density X
  rw [← regularOpenCount_eq_of_dense IsInducing.subtypeVal hd.denseRange_subtypeVal]
  refine max_le ((aleph0_le_density X).trans (Cardinal.cantor _).le) ?_
  calc
    #{U : Set D | IsRegularOpen U} ≤ #(Set D) := Cardinal.mk_set_le _
    _ = 2 ^ #D := Cardinal.mk_set
    _ ≤ 2 ^ density X := Cardinal.power_le_power_left (by norm_num) hm

end TopologyByExample.Cardinals
