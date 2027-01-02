/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaStrips.Mixed
public import TopologyByExample.Theorems.AlphaFibres.Unlabelled
import all TopologyByExample.Theorems.AlphaFibres.Deletion
import all TopologyByExample.Theorems.AlphaProfile
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Moving limits among the strip and column tips

Three answers depend on different parts of the construction.
For a full-sized system of strips the ordinary third property
requires cofinitely many columns, genuine moving-row selection
requires only finitely many columns to be present, and testing
both at once always fails.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology OnePoint
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Strips.System

open CardinalCharacteristics

variable (s : System) {J : Set BoundingIndex} {C : Set ℕ}

/-- The small case works for the first property on every proper image. -/
theorem small (hj : #J < boundingNumber) (C : Set ℕ) : AllProperImages .one (s.K J C) := by
  apply Psi.small_allProper (s.almostDisjoint J C)
  exact (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_boundingNumber.le
    (mk_image_le.trans_lt hj)
    (mk_image_le.trans_lt (mk_le_aleph0.trans_lt aleph0_lt_boundingNumber)))

/-- Even the large case works for the fourth property on every proper image. -/
theorem all_four (J : Set BoundingIndex) (C : Set ℕ) : AllProperImages .four (s.K J C) :=
  (Psi.allProper_iff (s.almostDisjoint J C)).mpr
    ((Psi.frechet_iff_subfamily (s.almostDisjoint J C)).mp (s.strong J C).frechet)

/-- The deletion of all columns computes the threshold for the
moving third property. -/
theorem small_of_motion (h : Motion.Level (s.K J C) .three) : #J < boundingNumber := by
  have := s.hausdorff J C
  obtain ⟨q, hp⟩ := s.forget J C (empty_subset _)
  have he := s.good_of_three ((Motion.proper_iff (.inl rfl)).mpr h _ q hp)
  exact he.resolve_right fun h ↦ infinite_univ (by rwa [compl_empty] at h)

/-- If there are only finitely many columns the puncture is pseudonormal. -/
theorem finite_puncture (J : Set BoundingIndex) (hc : C.Finite) :
    PseudonormalSpace (PsiSpace (s.family J C)) := by
  apply Psi.pseudonormal_extend (s.almostDisjoint J ∅) (s.almostDisjoint J C) ?_
    (s.monotone J (empty_subset _))
  · rw [difference, sdiff_empty]
    exact hc.image _
  rw [pure]
  exact s.pseudonormal J

/-- If infinitely many columns are present then uniform thinning along
their tips would give a set meeting infinitely many columns infinitely. -/
theorem finite_of_rows (hj : boundingNumber ≤ #J) (h : MovingRows (∞ : s.K J C)) :
    C.Finite := by
  by_contra hi
  let r := (show C.Infinite from hi).natEmbedding _
  let e (n) := (r n).val
  have he : Injective e := Subtype.val_injective.comp r.injective
  have hm (n) : column (e n) ∈ s.family J C := .inr (mem_image_of_mem _ (r n).property)
  obtain ⟨D, hd, hf⟩ := Psi.subtraces (s.almostDisjoint J C) h (injective_column.comp he)
    hm (column ∘ e) (fun _ ↦ Subset.rfl) (fun _ ↦ infinite_column _)
  refine hf ((s.finite_sections (S := D) hj ?_).preimage he.injOn)
  rintro _ ⟨i, hi, rfl⟩
  refine hd _ ⟨.inl (mem_image_of_mem _ hi), ?_⟩
  rintro ⟨n, hn⟩
  exact s.strip_ne_column i (e n) hn.symm

/-- For genuine moving limits, all three requirements coincide.
The answer depends on finiteness of the *present* columns. -/
theorem moving (J : Set BoundingIndex) (C : Set ℕ) :
    [#J < boundingNumber ∨ C.Finite, PseudonormalSpace (PsiSpace (s.family J C)),
      MovingOpen (∞ : s.K J C), MovingTails (∞ : s.K J C), MovingRows (∞ : s.K J C)].TFAE := by
  have := s.hausdorff J C
  tfae_have 1 → 2 := by
    rintro (hj | hc)
    · have hm := (Motion.hierarchy (s.K J C)).2.2.2.1 _ (s.small hj C).first
      exact ((Psi.moving_one (s.almostDisjoint J C)).mp hm).2
    exact s.finite_puncture J hc
  tfae_have 2 → 3 := ((Psi.pseudonormal_moving (s.almostDisjoint J C)).out 1 2).mp
  tfae_have 3 → 4 := fun h ↦ h.tails
  tfae_have 4 → 5 := fun h ↦ h.rows
  tfae_have 5 → 1 := fun h ↦ or_iff_not_imp_left.mpr fun hn ↦ s.finite_of_rows (le_of_not_gt hn) h
  tfae_finish

end TopologyByExample.Alpha.Strips.System
