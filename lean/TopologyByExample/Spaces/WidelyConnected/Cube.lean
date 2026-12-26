/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WidelyConnected.Fold
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Data.Finset.Max

/-!
# The folded cube over a linear order

The compactum is given by pairwise closed conditions on coordinates. Non-cut coordinates
force a constant earlier string, but an arbitrary tail of cut values can be attached to
any admissible initial segment. This replaces transfinite iteration by finite projections.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.LiphamLarge

variable {ι : Type*} [LinearOrder ι]

/-- Permitted coordinate vectors. A coordinate scaled to the interval from zero to
four determines the preceding coordinates except at the three intermediate integers. -/
def patterns (ι : Type*) [LinearOrder ι] : Set (ι → unitInterval) :=
  {x | ∀ i j : ι, j < i → Fits (4 * (x i : ℝ)) (x j)}

private theorem closed_fits {X : Type*} [TopologicalSpace X] {f g : X → ℝ}
    (hf : Continuous f) (hg : Continuous g) : IsClosed {x | Fits (f x) (g x)} := by
  have hl : IsOpen {x | f x < 1 ∨ 2 < f x ∧ f x < 3} :=
    (isOpen_lt hf continuous_const).union
      ((isOpen_lt continuous_const hf).inter (isOpen_lt hf continuous_const))
  have hu : IsOpen {x | 1 < f x ∧ f x < 2 ∨ 3 < f x} :=
    ((isOpen_lt continuous_const hf).inter (isOpen_lt hf continuous_const)).union
      (isOpen_lt continuous_const hf)
  have h₀ := isClosed_eq hg (continuous_const (y := (0 : ℝ)))
  have h₁ := isClosed_eq hg (continuous_const (y := (1 : ℝ)))
  convert! (hl.isClosed_compl.union h₀).inter (hu.isClosed_compl.union h₁) using 1
  ext x
  simp only [Fits, mem_ofPred_eq, mem_inter_iff, mem_union, mem_compl_iff]
  tauto

theorem isClosed_patterns (ι : Type*) [LinearOrder ι] : IsClosed (patterns ι) := by
  have he : patterns ι = ⋂ i : ι, ⋂ j : ι, ⋂ _ : j < i,
      {x : ι → unitInterval | Fits (4 * (x i : ℝ)) (x j)} := by
    ext x
    simp only [patterns, mem_ofPred_eq, mem_iInter]
  rw [he]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
    closed_fits (continuous_const.mul (continuous_subtypeVal.comp (continuous_apply i)))
      (continuous_subtypeVal.comp (continuous_apply j))

/-- The compact subspace of permitted patterns. -/
abbrev Cube (ι : Type*) [LinearOrder ι] := ↥(patterns ι)

instance : CompactSpace (Cube ι) := isCompact_iff_compactSpace.mp (isClosed_patterns ι).isCompact

/-- The lower endpoint of every finite projection. -/
def low (ι : Type*) [LinearOrder ι] : Cube ι :=
  ⟨fun _ ↦ 0, fun _ _ _ ↦ by norm_num [Fits]⟩

/-- The upper endpoint of every finite projection. -/
def high (ι : Type*) [LinearOrder ι] : Cube ι :=
  ⟨fun _ ↦ 1, fun _ _ _ ↦ by norm_num [Fits]⟩

@[simp] theorem low_apply (i : ι) : (low ι).val i = 0 := rfl

@[simp] theorem high_apply (i : ι) : (high ι).val i = 1 := rfl

theorem continuous_entry (i : ι) : Continuous (fun x : Cube ι ↦ (x.val i : ℝ)) :=
  continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal)

/-- Two cuts, one on either side of the middle passage. -/
def mark : Bool → unitInterval
  | false => ⟨1 / 4, by norm_num⟩
  | true => ⟨3 / 4, by norm_num⟩

theorem fits_mark (b : Bool) (u : ℝ) : Fits (4 * (mark b : ℝ)) u := by
  cases b
  · norm_num [mark]
    exact fits_one _
  · norm_num [mark]
    exact fits_three _

theorem mark_injective : Injective mark := by
  intro a b h
  have he := congrArg Subtype.val h
  cases a <;> cases b <;> first | rfl | norm_num [mark] at he

/-- An admissible initial segment can be followed by a new coordinate whenever it
obeys its two possible endpoint constraints. -/
theorem insert_entry (x : Cube ι) (i : ι) (t : unitInterval)
    (h : ∀ k < i, Fits (4 * (t : ℝ)) (x.val k)) :
    ∃ y : Cube ι, y.val i = t ∧ ∀ k < i, y.val k = x.val k := by
  let y (k : ι) := if k < i then x.val k else if k = i then t else mark false
  have hy : y ∈ patterns ι := by
    intro j k hk
    rcases lt_trichotomy j i with hj | rfl | hj
    · simpa only [y, ite_eq_left hj, ite_eq_left (hk.trans hj)] using x.property j k hk
    · simpa only [y, lt_self_iff_false, ↓reduceIte, ite_eq_left hk] using h k hk
    · rw [show y j = mark false from by simp only [y, ite_eq_right hj.not_gt, ite_eq_right hj.ne']]
      exact fits_mark _ _
  exact ⟨⟨y, hy⟩, by simp [y], fun k hk ↦ ite_eq_left hk⟩

theorem exists_entry (i : ι) (t : unitInterval) : ∃ x : Cube ι, x.val i = t := by
  let r : ℝ := 4 * (t : ℝ)
  by_cases h : r < 1 ∨ 2 < r ∧ r < 3
  · have hf (k : ι) (_ : k < i) : Fits r ((low ι).val k) := by
      change Fits r 0
      unfold Fits
      grind
    obtain ⟨x, hx, _⟩ := insert_entry (low ι) i t hf
    exact ⟨x, hx⟩
  · have hf (k : ι) (_ : k < i) : Fits r ((high ι).val k) :=
      ⟨fun h' ↦ (h h').elim, fun _ ↦ rfl⟩
    obtain ⟨x, hx, _⟩ := insert_entry (high ι) i t hf
    exact ⟨x, hx⟩

/-- The compact set of points with a specified tail of cuts. -/
def fixedTail (f : ι → Bool) (i : ι) : Set (Cube ι) :=
  {x | ∀ j, i ≤ j → x.val j = mark (f j)}

theorem closed_fixedTail (f : ι → Bool) (i : ι) : IsClosed (fixedTail f i) := by
  have he : fixedTail f i = ⋂ j : ι, ⋂ _ : i ≤ j, {x : Cube ι | x.val j = mark (f j)} := by
    ext x
    simp only [fixedTail, mem_ofPred_eq, mem_iInter]
  rw [he]
  exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
    isClosed_eq ((continuous_apply j).comp continuous_subtypeVal) continuous_const

theorem splice (f : ι → Bool) (i : ι) (x : Cube ι) :
    ∃ y ∈ fixedTail f i, ∀ k < i, y.val k = x.val k := by
  let y (k : ι) := if k < i then x.val k else mark (f k)
  have hy : y ∈ patterns ι := by
    intro j k hk
    by_cases hj : j < i
    · simpa only [y, ite_eq_left hj, ite_eq_left (hk.trans hj)] using x.property j k hk
    · rw [show y j = mark (f j) from ite_eq_right hj]
      exact fits_mark _ _
  exact ⟨⟨y, hy⟩, fun _ h ↦ ite_eq_right h.not_gt, fun _ h ↦ ite_eq_left h⟩

end TopologyByExample.LiphamLarge
