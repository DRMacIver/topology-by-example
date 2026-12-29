/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProductStages
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Splitting fibers of initial projections

At each stage `i` we prescribe the next coordinate by a function of the
earlier coordinates, except on the fiber of a given point. There the new
coordinate is free. A violation of a stage condition persists on an open
neighborhood provided the function is continuous off the exceptional fiber.

The original arguments were written by Gemini (Google's AI model) and Codex
(OpenAI's AI model) under the direction of David R. MacIver.
This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.ProductStages

section

variable {ι F : Type*} [Preorder ι] {α β δ : ι}
  (D : ∀ i, i < α → (ι → F) × ((ι → F) → F))

/-- Impose the splitting conditions below `β`, using data available below `α`. -/
def splitStage (hβα : β ≤ α) : Set (ι → F) :=
  {x | ∀ i (hi : i < β), Agree i x (D i (hi.trans_le hβα)).1 ∨
    x i = (D i (hi.trans_le hβα)).2 x}

theorem splitStage_anti (hδβ : δ ≤ β) (hβα : β ≤ α) :
    splitStage D hβα ⊆ splitStage D (hδβ.trans hβα) :=
  fun _ hx i hi ↦ hx i (hi.trans_le hδβ)

theorem satBelow_splitStage (hg : ∀ i hi x y, Agree i x y → (D i hi).2 x = (D i hi).2 y)
    (hβα : β ≤ α) : SatBelow β (splitStage D hβα) := by
  intro x y hxy
  refine forall₂_congr fun i hi ↦ ?_
  have h := agree_mono hi.le hxy
  refine or_congr ⟨agree_trans (agree_symm h), agree_trans h⟩ ?_
  rw [hxy i hi, hg i _ x y h]

theorem isClosed_splitStage [TopologicalSpace F] [T2Space F]
    (hg : ∀ i hi x, ¬ Agree i x (D i hi).1 → ContinuousAt (D i hi).2 x)
    (hβα : β ≤ α) : IsClosed (splitStage D hβα) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  simp only [mem_compl_iff, splitStage, mem_ofPred_eq, not_forall, not_or] at hx
  obtain ⟨i, hi, hp, hne⟩ := hx
  have hU := (isClosed_agree i (D i (hi.trans_le hβα)).1).isOpen_compl.mem_nhds hp
  have hV := ((continuous_apply i).continuousAt.ne_iff_eventually_ne (hg i _ x hp)).mp hne
  exact mem_of_superset (inter_mem hU hV) fun y hy h ↦ (h i hi).elim hy.1 hy.2

end

variable {ι F : Type*} [LinearOrder ι] [WellFoundedLT ι] {α β δ : ι}
  (D : ∀ i, i < α → (ι → F) × ((ι → F) → F))
  (hg : ∀ i hi x y, Agree i x y → (D i hi).2 x = (D i hi).2 y)

include hg

/-- Each earlier stage is the projection of every later stage. -/
theorem exists_mem_splitStage (hδβ : δ ≤ β) (hβα : β ≤ α) {y : ι → F}
    (hy : y ∈ splitStage D (hδβ.trans hβα)) :
    ∃ x ∈ splitStage D hβα, Agree δ x y := by
  obtain ⟨x, hxy, hx⟩ :=
    exists_extension_on δ y (P := fun i ↦ i < α) (fun i hi ↦ (D i hi).2) hg
  refine ⟨x, fun i hi ↦ ?_, hxy⟩
  rcases lt_or_ge i δ with h | h
  · exact (satBelow_splitStage D hg (hδβ.trans hβα) hxy).mpr hy i h
  · exact Or.inr (hx i (hi.trans_le hβα) h)

theorem nonempty_splitStage [OrderBot ι] [Nonempty F] (hβα : β ≤ α) :
    (splitStage D hβα).Nonempty := by
  obtain ⟨y⟩ := ‹Nonempty F›
  have h0 : (fun _ ↦ y) ∈ splitStage D (bot_le.trans hβα) :=
    fun _ hi ↦ (not_lt_bot hi).elim
  obtain ⟨x, hx, _⟩ := exists_mem_splitStage D hg bot_le hβα h0
  exact ⟨x, hx⟩

end TopologyByExample.ProductStages
