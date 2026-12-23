/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.QuotientLifts

/-!
# Descending transitive actions to the Kolmogorov quotient

We use David R. MacIver's descent map from QuotientLifts. For strong
two-homogeneity, distinct classes have distinct representatives.
For countable dense sets choose a single representative of every class
in each set. Every open subset of the original space is saturated, so
the chosen representatives are still dense.

This file was written by Codex (OpenAI GPT-6) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Topology SeparationQuotient

namespace TopologyByExample.QuotientHomogeneity

open QuotientLifts

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Representatives of distinct classes are distinct. -/
theorem strongly_two (h : StronglyTwoHomogeneousSpace X) :
    StronglyTwoHomogeneousSpace (SeparationQuotient X) := by
  constructor
  intro p q r s hp hr
  obtain ⟨x, rfl⟩ := surjective_mk p
  obtain ⟨y, rfl⟩ := surjective_mk q
  obtain ⟨z, rfl⟩ := surjective_mk r
  obtain ⟨w, rfl⟩ := surjective_mk s
  obtain ⟨f, hx, hy⟩ := h.out x y z w (fun he ↦ hp (congrArg mk he)) (fun he ↦ hr (congrArg mk he))
  exact ⟨descend f, congrArg mk hx, congrArg mk hy⟩

/-- A section carries dense sets to dense sets, preserving countability. -/
theorem countable_dense (h : CountableDenseHomogeneousSpace X) :
    CountableDenseHomogeneousSpace (SeparationQuotient X) := by
  choose r hr using surjective_mk (X := X)
  have section_eq (D : Set (SeparationQuotient X)) : mk '' (r '' D) = D := by
    rw [← image_comp, show mk ∘ r = id from funext hr, image_id]
  have dense {D : Set (SeparationQuotient X)} (hd : Dense D) : Dense (r '' D) := by
    intro x
    rw [isInducing_mk.closure_eq_preimage_closure_image, section_eq]
    exact hd (mk x)
  constructor
  intro D E hc hd hc' hd'
  obtain ⟨f, hf⟩ := h.out _ _ (hc.image r) (dense hd) (hc'.image r) (dense hd')
  refine ⟨descend f, ?_⟩
  calc
    descend f '' D = descend f '' (mk '' (r '' D)) := by rw [section_eq]
    _ = mk '' (f '' (r '' D)) := by simp only [image_image, descend_mk]
    _ = E := by rw [hf, section_eq]

end TopologyByExample.QuotientHomogeneity
