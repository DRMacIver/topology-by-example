/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRowSpectrum.Matrix
public import TopologyByExample.Theorems.AlphaRowSpectrum.Preservation
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The complete spectrum of successful unions of rows

There are exactly two restrictions beyond the nested ideal laws.
At the half level the first ideal must admit infinite subunions
of disjoint families on the given support. At levels three and
four the ideals must be Fréchet. Necessity is unconditional. Under
the indicated cardinal hypothesis, one countable Hausdorff space
realizes the entire prescribed spectrum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.Alpha.RowSpectrum

open TopologyByExample.Alpha.Matrix Triple CardinalCharacteristics Timing

variable {W : Kind → Set (Set ℕ)}

/-- The tests for the last level preserve the computed profile on its
positive supports and force all properties to fail elsewhere. -/
theorem refine_iff {T : Set (Set D)} {f : Set ℕ → ℕ → ℕ} (hw : Laws W)
    (ht : ∀ i, Avoids T (row i))
    (hm : ∀ L k, L ∈ success (Raw.origin T) visible k ↔ k = .four ∨ L ∈ W k)
    (k : Kind) (L : Set ℕ) :
    L ∈ success (Raw.origin (T ∪ extraTests (W .four) f)) visible k ↔ L ∈ W k := by
  by_cases hl : L ∈ W .four
  · have he : L ∈ success (Raw.origin (T ∪ extraTests (W .four) f)) visible k ↔
        L ∈ success (Raw.origin T) visible k :=
      ⟨fun h ↦ SelectsOn.congr h (fun _ ha ↦ same hl ha),
        fun h ↦ SelectsOn.congr h (fun _ ha ↦ (same hl ha).symm)⟩
    rw [he, hm L k]
    exact ⟨fun h ↦ h.elim (fun e ↦ e.symm ▸ hl) id, Or.inr⟩
  have hi : k.index ≤ Kind.four.index := by cases k <;> decide
  refine ⟨fun h ↦ (fails (f := f) ht hw.fourth hl ?_).elim,
    fun h ↦ (hl (hw.nested _ _ hi h)).elim⟩
  exact nested _ _ _ _ hi h

/-- Realization on a matrix, with the same standard partition for every
possible input. When the fourth ideal is full we may also require
strong Fréchet selection in the entire countable power. -/
theorem realize (h : pseudoIntersectionNumber = 𝔠) (hw : Laws W) :
    ∃ T : Set (Set D), (∀ i, Avoids T (row i)) ∧
      BaseOne (Raw.origin T) visible ∧
      (univ ∈ W .four → Model (Raw.origin T)) ∧
      success (Raw.origin T) visible = W := by
  obtain ⟨T, ht, hm, hb, he⟩ := matrix h hw
  by_cases hf : univ ∈ W .four
  · refine ⟨T, ht, visible_base hb, fun _ ↦ hm, funext fun k ↦ Set.ext fun L ↦ ?_⟩
    rw [he]
    exact ⟨fun h ↦ h.elim (fun e ↦ e.symm ▸ (hw.ideal _).lower (subset_univ _) hf) id,
      Or.inr⟩
  have hc := boundingNumber_le_continuum.antisymm
    (h.ge.trans pseudoIntersectionNumber_le_boundingNumber)
  obtain ⟨f, hs⟩ := sparse_exists hc
  exact ⟨T ∪ extraTests (W .four) f, extra_rows ht, visible_base (hs.base hb),
    fun h' ↦ (hf h').elim, funext fun k ↦ Set.ext fun L ↦ refine_iff hw ht he k L⟩

/-- The ideal conditions characterize simultaneous realization. In the
reverse direction the space is countable Hausdorff and Fréchet–Urysohn,
with at most one nonisolated point. -/
theorem spectrum (h : pseudoIntersectionNumber = 𝔠) (W : Kind → Set (Set ℕ)) :
    Laws W ↔ ∃ (X : Type) (_ : TopologicalSpace X) (x : X) (s : ℕ → Set X),
      Ground x ∧ Rows x s ∧ Pairwise (Disjoint on s) ∧ (⋃ i, s i) = univ ∧
      BaseOne x s ∧ (univ ∈ W .four → Model x) ∧ success x s = W := by
  constructor
  · intro hw
    obtain ⟨T, ht, hb, hm, he⟩ := realize h hw
    refine ⟨_, _, _, _, Raw.ground T ht, visible_rows T ht, visible_disjoint,
      eq_univ_of_forall fun a ↦ ?_, hb, hm, he⟩
    exact mem_iUnion.mpr ⟨_, mem_visible.mpr rfl⟩
  rintro ⟨X, t, x, s, -, hs, hd, -, hb, -, rfl⟩
  exact laws hs hd hb

end TopologyByExample.Alpha.RowSpectrum
