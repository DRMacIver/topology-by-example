/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Paths.Tuples.Basic
public import TopologyByExample.Theorems.TinyBundle004
public import TopologyByExample.Theorems.Transversal.Tests

/-!
# Tuples with prescribed scale indices

An assignment records scale indices on some coordinates. The compact
set of centres consists of the labels matching the assignment at
which every common prefix admits infinite traces on infinitely many
rows, using only points below the assigned bounds.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.Transversal.Paths.Tuples

open CardinalCharacteristics ScaleSets

variable {I : Type} {f : BoundingIndex → ℕ → ℕ}

/-- Scale indices prescribed in some coordinates. -/
abbrev Assignment (I : Type) := Set (I × BoundingIndex)

/-- The coordinates with no prescribed index. -/
def free (a : Assignment I) : Set I := {j | ∀ i, (j, i) ∉ a}

/-- The extended words in the coordinates of a tuple. -/
def labels (x : I → D) : I → Path := fun j ↦ extend (x j).1

/-- Each coordinate of the label is either of finite support or a scale code. -/
def Valid (f : BoundingIndex → ℕ → ℕ) (z : I → Path) : Prop :=
  ∀ j, z j ∈ ScaleSets.finiteSupport ∪ range (code f)

/-- A label agrees with each assigned code. -/
def Matches (f : BoundingIndex → ℕ → ℕ) (a : Assignment I) (z : I → Path) : Prop :=
  ∀ j i, (j, i) ∈ a → z j = code f i

/-- Points that are low enough in every assigned coordinate. -/
def low (f : BoundingIndex → ℕ → ℕ) (a : Assignment I) : Set (I → D) :=
  {x | ∀ j i, (j, i) ∈ a → (x j).2 ≤ f i (x j).1.1}

/-- Restrict the low points to the common prefix of length `n`. -/
def test (f : BoundingIndex → ℕ → ℕ) (a : Assignment I) (z : I → Path) (n : ℕ) :
    Set (I → D) := low f a ∩ labels ⁻¹' prefixBox z n

/-- Matching labels at which the tests remain large at every depth. -/
def centres (f : BoundingIndex → ℕ → ℕ) (s : ℕ → Set (I → D)) (a : Assignment I) :
    Set (I → Path) := {z | Matches f a z ∧ ∀ n, Large s (test f a z n)}

private theorem closed_matches (f : BoundingIndex → ℕ → ℕ) (a : Assignment I) :
    IsClosed {z | Matches f a z} := by
  simp only [Matches, ofPred_forall]
  exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply j) continuous_const

private theorem test_eq {a : Assignment I} {z w : I → Path} {n : ℕ}
    (h : w ∈ prefixBox z n) : test f a w n = test f a z n := by
  have he : prefixBox w n = prefixBox z n := by
    ext y
    exact ⟨fun hy j k hk ↦ (hy j k hk).trans (h j k hk),
      fun hy j k hk ↦ (hy j k hk).trans (h j k hk).symm⟩
  rw [test, test, he]

variable [Finite I]

/-- The set of centres is closed in a finite power of Cantor space. -/
theorem closed_centres (f : BoundingIndex → ℕ → ℕ) (s : ℕ → Set (I → D)) (a : Assignment I) :
    IsClosed (centres f s a) := by
  change IsClosed ({z | Matches f a z} ∩ {z | ∀ n, Large s (test f a z n)})
  refine (closed_matches f a).inter ?_
  simp only [ofPred_forall]
  apply isClosed_iInter
  intro n
  apply isOpen_compl_iff.mp
  refine isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
  apply mem_of_superset ((isOpen_prefixBox z n).mem_nhds (fun _ _ _ ↦ rfl))
  intro w hw
  change ¬Large s (test f a w n)
  rwa [test_eq hw]

/-- There are only countably many distinct tests at any one assignment. -/
theorem countable_tests (f : BoundingIndex → ℕ → ℕ) (a : Assignment I) :
    (⋃ n, range fun z ↦ test f a z n).Countable := by
  refine countable_iUnion fun n ↦ ?_
  let T (w : I → Fin n → Bool) := {x ∈ low f a | ∀ j (k : Fin n), labels x j k = w j k}
  refine (countable_range T).mono ?_
  rintro _ ⟨z, rfl⟩
  refine ⟨fun j k ↦ z j k, ?_⟩
  ext x
  exact and_congr_right fun _ ↦
    ⟨fun h j k hk ↦ h j ⟨k, hk⟩, fun h j k ↦ h j k k.isLt⟩

end TopologyByExample.Alpha.Transversal.Paths.Tuples
