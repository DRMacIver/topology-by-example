/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRowIdeals
public import TopologyByExample.Theorems.AlphaDisjoint
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Full and tall row ideals

The five α-properties at a point have uniform tests on disjoint matrices.
For an infinite-subfamily requirement it suffices to test that the ideal
is larger than Fin on every matrix. Passing to subfamilies upgrades this
to tallness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function TallIdeal

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X} {q : Portion}

/-- The one-point version of the three tallness tests. The quantifiers
range over all disjoint matrices converging at the same point. -/
theorem rowIdeal.tall_iff :
    (∀ s : ℕ → Set X, Rows x s → Pairwise (Disjoint on s) → Tall (rowIdeal q x s)) ↔
    ∀ s : ℕ → Set X, Rows x s → Pairwise (Disjoint on s) →
      ∃ A, Converges x A ∧ {i | q.Takes (s i) A}.Infinite := by
  constructor
  · intro h s hs hd
    obtain ⟨I, -, hi, A, ha, ht⟩ := h s hs hd univ infinite_univ
    exact ⟨A, ha, hi.mono fun i h ↦ ht i h⟩
  intro h s hs hd I hi
  let e := hi.natEmbedding _
  let f (i) := (e i).val
  have hf : Injective f := Subtype.val_injective.comp e.injective
  obtain ⟨A, ha, ht⟩ := h (s ∘ f) (hs.reindex f) fun _ _ h ↦ hd (hf.ne h)
  refine ⟨_, image_subset_iff.mpr fun i _ ↦ (e i).property,
    ht.image hf.injOn, A, ha, ?_⟩
  rintro _ ⟨i, hm, rfl⟩
  exact hm

/-- Failure of a tallness test can always be witnessed by the smallest
possible ideal on a suitable submatrix. -/
theorem rowIdeal.not_tall_iff :
    ¬ (∀ s : ℕ → Set X, Rows x s → Pairwise (Disjoint on s) → Tall (rowIdeal q x s)) ↔
    ∃ s : ℕ → Set X, Rows x s ∧ Pairwise (Disjoint on s) ∧
      rowIdeal q x s = {I | I.Finite} := by
  rw [tall_iff]
  push Not
  exact exists_congr fun s ↦ and_congr_right fun hs ↦ and_congr_right fun _ ↦ (fin_iff hs).symm

/-- α₁ means that the cofinite-capture ideal is always full. -/
theorem one_iff_full :
    Selects .one x ↔ ∀ s : ℕ → Set X, Rows x s → Pairwise (Disjoint on s) →
      rowIdeal .cofinite x s = univ := by
  simp only [selects_iff_disjoint, rowIdeal.full_iff_takes, Captures, Portion.Takes]

/-- α₁.₅ means that the cofinite-capture ideal is always tall. -/
theorem half_iff_tall :
    Selects .half x ↔ ∀ s : ℕ → Set X, Rows x s → Pairwise (Disjoint on s) →
      Tall (rowIdeal .cofinite x s) := by
  rw [rowIdeal.tall_iff, selects_iff_disjoint]
  rfl

/-- α₂ means that the infinite-intersection ideal is always full. -/
theorem two_iff_full :
    Selects .two x ↔ ∀ s : ℕ → Set X, Rows x s → Pairwise (Disjoint on s) →
      rowIdeal .infinite x s = univ := by
  simp only [selects_iff_disjoint, rowIdeal.full_iff_takes, Captures, Portion.Takes]

/-- α₃ means that the infinite-intersection ideal is always tall. -/
theorem three_iff_tall :
    Selects .three x ↔ ∀ s : ℕ → Set X, Rows x s → Pairwise (Disjoint on s) →
      Tall (rowIdeal .infinite x s) := by
  rw [rowIdeal.tall_iff, selects_iff_disjoint]
  rfl

/-- α₄ means that the nonempty-intersection ideal is always tall. -/
theorem four_iff_tall :
    Selects .four x ↔ ∀ s : ℕ → Set X, Rows x s → Pairwise (Disjoint on s) →
      Tall (rowIdeal .hit x s) := by
  rw [rowIdeal.tall_iff, selects_iff_disjoint]
  rfl

end TopologyByExample.Alpha
