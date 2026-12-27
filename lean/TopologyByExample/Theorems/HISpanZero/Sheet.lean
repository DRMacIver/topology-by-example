/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Basic

/-!
# Closed sets of compatible choices

A sheet associates a closed occurrence set to each permitted label. At every point
its labels must be pairwise compatible. Occurrence sets may be empty. With a finite
set of labels, mutual compatibility between two sheets is an open condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.HISpanZero

variable {X ι : Type*} [TopologicalSpace X]

/-- A partial choice of pairwise related labels. Each label occurs on a closed
subset of its prescribed set. -/
structure Sheet (P : ι → Set X) (R : ι → ι → Prop) where
  /-- The closed set where each label is chosen. -/
  region : ι → Set X
  closed : ∀ i, IsClosed (region i)
  valid : ∀ i, region i ⊆ P i
  narrow : ∀ ⦃i j⦄, (region i ∩ region j).Nonempty → R i j

namespace Sheet

variable {P : ι → Set X} {R : ι → ι → Prop}

/-- The sheet is available everywhere outside the specified set. -/
def Available (S : Sheet P R) (H : Set X) : Prop :=
  ∀ ⦃x⦄, x ∉ H → ∃ i, x ∈ S.region i

/-- Where all simultaneous choices from the two sheets are mutually compatible. -/
def compatible (S T : Sheet P R) : Set X :=
  {x | ∀ ⦃i j⦄, x ∈ S.region i → x ∈ T.region j → R i j ∧ R j i}

/-- A finite set of labels makes compatibility open. -/
theorem isOpen_compatible [Finite ι] (S T : Sheet P R) : IsOpen (S.compatible T) := by
  classical
  have he : S.compatible T =
      ⋂ i, ⋂ j, if R i j ∧ R j i then univ else (S.region i ∩ T.region j)ᶜ := by
    ext x
    simp only [compatible, mem_ofPred_eq, mem_iInter]
    constructor
    · intro h i j
      split
      · exact mem_univ _
      · rename_i hn
        exact fun hx ↦ hn (h hx.1 hx.2)
    · intro h i j hi hj
      specialize h i j
      split at h
      · assumption
      · exact (h ⟨hi, hj⟩).elim
  rw [he]
  apply isOpen_iInter_of_finite
  intro i
  apply isOpen_iInter_of_finite
  intro j
  split
  · exact isOpen_univ
  · exact ((S.closed i).inter (T.closed j)).isOpen_compl

/-- Empty sheet, to the left of the first candidate. -/
def empty : Sheet P R where
  region _ := ∅
  closed _ := isClosed_empty
  valid _ := empty_subset _
  narrow := by
    rintro _ _ ⟨_, h, _⟩
    exact h.elim

/-- Choose one label on its whole prescribed set. -/
def single (i : ι) (hc : IsClosed (P i)) (hr : R i i) : Sheet P R where
  region j := {x | x ∈ P i ∧ j = i}
  closed j := by
    by_cases h : j = i
    · simpa only [h, and_true, ofPred_mem_eq] using hc
    · simp [h]
  valid j := by
    rintro x ⟨hx, rfl⟩
    exact hx
  narrow := by
    rintro _ _ ⟨_, ⟨_, rfl⟩, ⟨_, rfl⟩⟩
    exact hr

/-- Restrict a choice to a closed subset. -/
def restrict (S : Sheet P R) {A : Set X} (h : IsClosed A) : Sheet P R where
  region i := S.region i ∩ A
  closed i := (S.closed i).inter h
  valid i := inter_subset_left.trans (S.valid i)
  narrow := by
    rintro i j ⟨x, hi, hj⟩
    exact S.narrow ⟨x, hi.1, hj.1⟩

/-- Unite two sheets that are everywhere mutually compatible. -/
def join (S T : Sheet P R) (h : ∀ x, x ∈ S.compatible T) : Sheet P R where
  region i := S.region i ∪ T.region i
  closed i := (S.closed i).union (T.closed i)
  valid i := union_subset (S.valid i) (T.valid i)
  narrow := by
    rintro i j ⟨x, hi | hi, hj | hj⟩
    · exact S.narrow ⟨x, hi, hj⟩
    · exact (h x hi hj).1
    · exact (h x hj hi).2
    · exact T.narrow ⟨x, hi, hj⟩

end Sheet

end TopologyByExample.HISpanZero
