/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionTopology
public import TopologyByExample.Spaces.LeftDeletionBilipschitz
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Countable dense homogeneity after left deletions

The usual and refined lines have the same dense sets. Increasing
matches with controlled Lipschitz constants preserve the deletion
rules in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

variable {I : Rule} {h : ℝ ≃ₜ ℝ}

theorem Hole.transport {x : ℝ} {F : Set ℝ} (hf : Hole I x F)
    (hm : StrictMono h) (hl : LipschitzWith 2 h) (hi : LipschitzWith 2 h.symm) :
    Hole I (h x) (h '' F) := by
  refine ⟨I.transport hf.small h hm hl hi, ?_, ?_⟩
  · rintro _ ⟨y, hy, rfl⟩
    exact hm (hf.left hy)
  · rw [← image_insert_eq]
    exact h.isClosedMap _ hf.closed

theorem inverse_increasing (hm : StrictMono h) : StrictMono h.symm := by
  intro x y hxy
  apply hm.lt_iff_lt.mp
  simpa using hxy

namespace Line

/-- Transport the underlying real map to the refined line. -/
def lift (I : Rule) (h : ℝ ≃ₜ ℝ) (x : Line I) : Line I := ⟨h x.val⟩

theorem continuous_lift (hm : StrictMono h)
    (hl : LipschitzWith 2 h) (hi : LipschitzWith 2 h.symm) : Continuous (lift I h) := by
  refine continuous_def.mpr fun U hu ↦ open_iff.mpr fun x hx ↦ ?_
  obtain ⟨O, ho, hp, F, hf, hs⟩ := open_iff.mp hu (lift I h x) hx
  have hd : Hole I x.val (h.symm '' F) := by
    have he := hf.transport (inverse_increasing hm) hi hl
    simpa [lift] using he
  refine ⟨h ⁻¹' O, ho.preimage h.continuous, hp, h.symm '' F, hd, ?_⟩
  rintro y ⟨hy, hy'⟩
  exact hs ⟨hy, fun he ↦ hy' ⟨h y.val, he, h.symm_apply_apply _⟩⟩

/-- Increasing matches with both Lipschitz constants at most two
are homeomorphisms of each refined line. -/
def homeo (I : Rule) (hm : StrictMono h)
    (hl : LipschitzWith 2 h) (hi : LipschitzWith 2 h.symm) : Line I ≃ₜ Line I where
  toFun := lift I h
  invFun := lift I h.symm
  left_inv _ := Line.ext (h.symm_apply_apply _)
  right_inv _ := Line.ext (h.apply_symm_apply _)
  continuous_toFun := continuous_lift hm hl hi
  continuous_invFun := continuous_lift (inverse_increasing hm) hi hl

/-- Any two countable dense sets of a left deletion line can be
matched by a self-homeomorphism. -/
theorem cdh (I : Rule) : CountableDenseHomogeneousSpace (Line I) := by
  refine ⟨fun D E hc hd hc' he ↦ ?_⟩
  obtain ⟨h, hm, hl, hi, hE⟩ := bilipschitz (hc.image val) (dense_iff.mp hd)
    (hc'.image val) (dense_iff.mp he)
  refine ⟨homeo I hm hl hi, ?_⟩
  apply (coord I).injective.image_injective
  rw [image_image, ← show h '' (coord I '' D) = coord I '' E from hE, image_image]
  rfl

end Line

end TopologyByExample.LeftDeletion
