/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsNoethCriterion
public import TopologyByExample.Theorems.AlphaCrossedLabels

/-!
# Two sides of the labelled family as Noetherian closed blocks

Use one copy of the integers for each side, keeping a single extra
point outside both copies. The special point sees the two orthogonality
tests simultaneously. Each reserved block converges to every point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace Topology Function

namespace TopologyByExample.Alpha.NoethLabels

open Crossed.Labels MADSlicing

/-- Two copies of the integers with one extra point. -/
def Point := Option (Bool × ℕ)

/-- The extra point. -/
def apex : Point := none

/-- A point in one of the two copies. -/
def cell (i : Bool) (n : ℕ) : Point := some (i, n)

theorem cell_inj (i) : Injective (cell i) := fun _ _ h ↦ (Prod.mk.inj (Option.some.inj h)).2

theorem cell_ne {i j : Bool} (h : i ≠ j) (m n) : cell i m ≠ cell j n :=
  fun he ↦ h (Prod.mk.inj (Option.some.inj he)).1

instance : Countable Point := inferInstanceAs (Countable (Option (Bool × ℕ)))
instance : Nonempty Point := ⟨apex⟩
instance : Infinite Point := Infinite.of_injective (cell false) (cell_inj _)

/-- The infinite blocks on both sides, and the one-point blocks. -/
abbrev Index := (Σ i : Bool, side i) ⊕ Point

/-- A closed subbasic block. -/
def piece : Index → Set Point
  | .inl ⟨i, a⟩ => cell i '' a.val
  | .inr z => {z}

instance : TopologicalSpace Point := ClosedBlocks.topology piece

theorem presentation : ClosedBlocks.Presentation piece := by
  refine ⟨rfl, ?_⟩
  rintro (⟨i, a⟩ | p) (⟨j, b⟩ | q) hn
  · by_cases he : i = j
    · subst j
      have hne : a.val ≠ b.val := fun h ↦ hn (by rw [Subtype.ext h])
      rw [piece, piece, ← image_inter (cell_inj i)]
      exact (labelledFamily.maximal.finite_inter a.property.1 b.property.1 hne).image _
    refine finite_empty.subset ?_
    rintro _ ⟨⟨n, -, rfl⟩, m, -, hm⟩
    exact (cell_ne he n m hm.symm).elim
  · exact (finite_singleton _).subset inter_subset_right
  · exact (finite_singleton _).subset inter_subset_left
  exact (finite_singleton _).subset inter_subset_left

instance : T1Space Point where
  t1 z := presentation.closed (.inr z)

instance : NoetherianSpace Point := presentation.noetherian

theorem apex_out (i) (a : side i) : apex ∉ piece (.inl ⟨i, a⟩) := by
  rintro ⟨n, -, h⟩
  change some (i, n) = (none : Option (Bool × ℕ)) at h
  contradiction

/-- On a single side, avoiding all the tests gives a set with only
finite traces on all the blocks, even those containing the limit. -/
theorem finite_traces {i : Bool} {A : Set ℕ} (h : Orthogonal.Avoids (side i) A) :
    ∀ j, (cell i '' A ∩ piece j).Finite := by
  rintro (⟨j, a⟩ | p)
  · by_cases he : i = j
    · subst j
      rw [piece, ← image_inter (cell_inj i)]
      exact (h _ a.property).image _
    refine finite_empty.subset ?_
    rintro _ ⟨⟨n, -, rfl⟩, m, -, hm⟩
    exact (cell_ne he n m hm.symm).elim
  exact (finite_singleton _).subset inter_subset_right

theorem converges_iff (i : Bool) (A : Set ℕ) :
    Converges apex (cell i '' A) ↔ Orthogonal.Avoids (side i) A := by
  rw [presentation.converges_iff]
  refine ⟨fun h a ha ↦ ?_, fun h j _ ↦ finite_traces h j⟩
  have hf := h _ (apex_out i ⟨a, ha⟩)
  rw [piece, ← image_inter (cell_inj i)] at hf
  exact hf.of_finite_image (cell_inj i).injOn

instance : PreirreducibleSpace Point := by
  obtain ⟨b, hb⟩ := (pair false).many.nonempty
  exact presentation.hyperconnected
    (((pair false).infinite _ hb).image (cell_inj false).injOn)
    (finite_traces ((pair false).orthogonal b hb))

end TopologyByExample.Alpha.NoethLabels
