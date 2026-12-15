/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Connected.LocallyPathConnected
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# A locally path connected space with unique sequential limits that is not KC

The space `TopologyByExample.Strands`.

Take two points `a` and `b` joined by uncountably many open arcs (strands) `{i} × (0, 1)`,
`i ∈ ℝ`. Strand points have their usual neighbourhoods inside their strand.

* A neighbourhood of `a` contains `{i} × (0, εᵢ)` for every `i`, and `{i} × (0, 1/2 + εᵢ)` for all
  `i` outside a finite set.
* A neighbourhood of `b` contains `{i} × (1 - εᵢ, 1)` for every `i`, and `{i} × (1/2 - εᵢ, 1)`
  for all `i` outside a countable set.

These basic neighbourhoods are unions of arcs ending at `a` (or `b`), so the space is locally
path connected. Strand points are separated from every other point by disjoint open sets. A
sequence meets only countably many strands, and the basic neighbourhoods of `a` and of `b` with
`εᵢ = 1/4` that exclude those strands at `b` are disjoint on the sequence; so limits of sequences
are unique. The set `K` made of `a` and the first halves of all strands is compact (a
neighbourhood of `a` contains all but finitely many of the first halves), but `b` lies in its
closure, since a neighbourhood of `b` reaches the midpoints of uncountably many strands. So `K` is
a compact set that is not closed, and `K × {a}` is a compact subset of the square that is not
closed.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- Two points joined by strands indexed by `ℝ`. -/
inductive Strands : Type
  /-- The first end point. -/
  | a : Strands
  /-- The second end point. -/
  | b : Strands
  /-- The point with parameter `t` on strand `i`. -/
  | pt (i : ℝ) (t : Ioo (0 : ℝ) 1) : Strands

namespace Strands

/-- The topology described in the module docstring. -/
instance instTopologicalSpace : TopologicalSpace Strands where
  IsOpen U := (∀ i t, pt i t ∈ U → ∃ δ > 0, ∀ s : Ioo (0 : ℝ) 1, |(s : ℝ) - t| < δ → pt i s ∈ U) ∧
    (a ∈ U → ∃ F : Finset ℝ, ∃ ε : ℝ → ℝ, (∀ i, 0 < ε i) ∧
      ∀ i (t : Ioo (0 : ℝ) 1), ((t : ℝ) < ε i ∨ (i ∉ F ∧ (t : ℝ) < 1 / 2 + ε i)) → pt i t ∈ U) ∧
    (b ∈ U → ∃ C : Set ℝ, C.Countable ∧ ∃ ε : ℝ → ℝ, (∀ i, 0 < ε i) ∧
      ∀ i (t : Ioo (0 : ℝ) 1), (1 - ε i < (t : ℝ) ∨ (i ∉ C ∧ 1 / 2 - ε i < (t : ℝ))) →
        pt i t ∈ U)
  isOpen_univ := ⟨fun _ _ _ ↦ ⟨1, one_pos, fun _ _ ↦ mem_univ _⟩,
    fun _ ↦ ⟨∅, fun _ ↦ 1, fun _ ↦ one_pos, fun _ _ _ ↦ mem_univ _⟩,
    fun _ ↦ ⟨∅, countable_empty, fun _ ↦ 1, fun _ ↦ one_pos, fun _ _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun i t h ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨δ₁, hδ₁, h₁⟩ := hU.1 i t h.1
      obtain ⟨δ₂, hδ₂, h₂⟩ := hV.1 i t h.2
      exact ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun s hs ↦
        ⟨h₁ s (hs.trans_le (min_le_left _ _)), h₂ s (hs.trans_le (min_le_right _ _))⟩⟩
    · obtain ⟨F₁, ε₁, hε₁, h₁⟩ := hU.2.1 h.1
      obtain ⟨F₂, ε₂, hε₂, h₂⟩ := hV.2.1 h.2
      refine ⟨F₁ ∪ F₂, fun i ↦ min (ε₁ i) (ε₂ i), fun i ↦ lt_min (hε₁ i) (hε₂ i),
        fun i t ht ↦ ⟨h₁ i t ?_, h₂ i t ?_⟩⟩
      · rcases ht with ht | ⟨hF, ht⟩
        · exact Or.inl (ht.trans_le (min_le_left _ _))
        · exact Or.inr ⟨fun hi ↦ hF (Finset.mem_union_left _ hi),
            ht.trans_le (add_le_add_right (min_le_left _ _) _)⟩
      · rcases ht with ht | ⟨hF, ht⟩
        · exact Or.inl (ht.trans_le (min_le_right _ _))
        · exact Or.inr ⟨fun hi ↦ hF (Finset.mem_union_right _ hi),
            ht.trans_le (add_le_add_right (min_le_right _ _) _)⟩
    · obtain ⟨C₁, hC₁, ε₁, hε₁, h₁⟩ := hU.2.2 h.1
      obtain ⟨C₂, hC₂, ε₂, hε₂, h₂⟩ := hV.2.2 h.2
      refine ⟨C₁ ∪ C₂, hC₁.union hC₂, fun i ↦ min (ε₁ i) (ε₂ i), fun i ↦ lt_min (hε₁ i) (hε₂ i),
        fun i t ht ↦ ⟨h₁ i t ?_, h₂ i t ?_⟩⟩
      · rcases ht with ht | ⟨hC, ht⟩
        · exact Or.inl (lt_of_le_of_lt (sub_le_sub_left (min_le_left _ _) 1) ht)
        · exact Or.inr ⟨fun hi ↦ hC (Or.inl hi),
            lt_of_le_of_lt (sub_le_sub_left (min_le_left _ _) _) ht⟩
      · rcases ht with ht | ⟨hC, ht⟩
        · exact Or.inl (lt_of_le_of_lt (sub_le_sub_left (min_le_right _ _) 1) ht)
        · exact Or.inr ⟨fun hi ↦ hC (Or.inr hi),
            lt_of_le_of_lt (sub_le_sub_left (min_le_right _ _) _) ht⟩
  isOpen_sUnion S hS := by
    refine ⟨fun i t ⟨U, hUS, h⟩ ↦ ?_, fun ⟨U, hUS, h⟩ ↦ ?_, fun ⟨U, hUS, h⟩ ↦ ?_⟩
    · obtain ⟨δ, hδ, h'⟩ := (hS U hUS).1 i t h
      exact ⟨δ, hδ, fun s hs ↦ ⟨U, hUS, h' s hs⟩⟩
    · obtain ⟨F, ε, hε, h'⟩ := (hS U hUS).2.1 h
      exact ⟨F, ε, hε, fun i t ht ↦ ⟨U, hUS, h' i t ht⟩⟩
    · obtain ⟨C, hC, ε, hε, h'⟩ := (hS U hUS).2.2 h
      exact ⟨C, hC, ε, hε, fun i t ht ↦ ⟨U, hUS, h' i t ht⟩⟩

theorem isOpen_iff {U : Set Strands} : IsOpen U ↔
    (∀ i t, pt i t ∈ U → ∃ δ > 0, ∀ s : Ioo (0 : ℝ) 1, |(s : ℝ) - t| < δ → pt i s ∈ U) ∧
    (a ∈ U → ∃ F : Finset ℝ, ∃ ε : ℝ → ℝ, (∀ i, 0 < ε i) ∧
      ∀ i (t : Ioo (0 : ℝ) 1), ((t : ℝ) < ε i ∨ (i ∉ F ∧ (t : ℝ) < 1 / 2 + ε i)) → pt i t ∈ U) ∧
    (b ∈ U → ∃ C : Set ℝ, C.Countable ∧ ∃ ε : ℝ → ℝ, (∀ i, 0 < ε i) ∧
      ∀ i (t : Ioo (0 : ℝ) 1), (1 - ε i < (t : ℝ) ∨ (i ∉ C ∧ 1 / 2 - ε i < (t : ℝ))) →
        pt i t ∈ U) :=
  Iff.rfl

/-- The closed strand `i` as a map from `ℝ`, constant `a` on `(-∞, 0]` and `b` on `[1, ∞)`. -/
noncomputable def strand (i : ℝ) (s : ℝ) : Strands :=
  if h : s ∈ Ioo (0 : ℝ) 1 then pt i ⟨s, h⟩ else if s ≤ 0 then a else b

theorem strand_of_mem {i s : ℝ} (h : s ∈ Ioo (0 : ℝ) 1) : strand i s = pt i ⟨s, h⟩ := by
  simp only [strand, h, ↓reduceDIte]

theorem strand_of_nonpos {i s : ℝ} (h : s ≤ 0) : strand i s = a := by
  have h' : s ∉ Ioo (0 : ℝ) 1 := fun h' ↦ (not_lt.mpr h) h'.1
  simp only [strand, h', h, ↓reduceDIte, ↓reduceIte]

theorem strand_of_one_le {i s : ℝ} (h : 1 ≤ s) : strand i s = b := by
  have h' : s ∉ Ioo (0 : ℝ) 1 := fun h' ↦ (not_lt.mpr h) h'.2
  have h'' : ¬ s ≤ 0 := by linarith
  simp only [strand, h', h'', ↓reduceDIte, ↓reduceIte]

theorem continuous_strand (i : ℝ) : Continuous (strand i) := by
  refine continuous_def.mpr fun U hU ↦ isOpen_iff_mem_nhds.mpr fun s hs ↦ ?_
  have hU' := isOpen_iff.mp hU
  rcases lt_or_ge 0 s with h0 | h0
  · rcases lt_or_ge s 1 with h1 | h1
    · have hm : s ∈ Ioo (0 : ℝ) 1 := ⟨h0, h1⟩
      rw [mem_preimage, strand_of_mem hm] at hs
      obtain ⟨δ, hδ, hδU⟩ := hU'.1 i _ hs
      refine Filter.mem_of_superset (Ioo_mem_nhds (show max 0 (s - δ) < s from
        max_lt h0 (by linarith)) (show s < min 1 (s + δ) from lt_min h1 (by linarith)))
        fun r hr ↦ ?_
      have hr1 := hr.1
      have hr2 := hr.2
      have hr' : r ∈ Ioo (0 : ℝ) 1 :=
        ⟨(le_max_left _ _).trans_lt hr1, hr2.trans_le (min_le_left _ _)⟩
      rw [mem_preimage, strand_of_mem hr']
      refine hδU ⟨r, hr'⟩ (abs_sub_lt_iff.mpr ⟨?_, ?_⟩)
      · have := min_le_right 1 (s + δ)
        change r - s < δ
        linarith
      · have := le_max_right 0 (s - δ)
        change s - r < δ
        linarith
    · rw [mem_preimage, strand_of_one_le h1] at hs
      obtain ⟨C, -, ε, hε, hεU⟩ := hU'.2.2 hs
      have hεi := hε i
      refine Filter.mem_of_superset (Ioi_mem_nhds (show max 0 (1 - ε i) < s from
        max_lt (by linarith) (by linarith))) fun r hr ↦ ?_
      have hr' : max 0 (1 - ε i) < r := hr
      have hr0 : 0 < r := (le_max_left _ _).trans_lt hr'
      rw [mem_preimage]
      by_cases hr1 : r < 1
      · rw [strand_of_mem ⟨hr0, hr1⟩]
        exact hεU i ⟨r, hr0, hr1⟩ (Or.inl ((le_max_right _ _).trans_lt hr'))
      · rw [strand_of_one_le (not_lt.mp hr1)]
        exact hs
  · rw [mem_preimage, strand_of_nonpos h0] at hs
    obtain ⟨F, ε, hε, hεU⟩ := hU'.2.1 hs
    have hεi := hε i
    refine Filter.mem_of_superset (Iio_mem_nhds (show s < min 1 (ε i) from
      lt_min (by linarith) (by linarith))) fun r hr ↦ ?_
    have hr' : r < min 1 (ε i) := hr
    rw [mem_preimage]
    by_cases hr0 : 0 < r
    · rw [strand_of_mem ⟨hr0, hr'.trans_le (min_le_left _ _)⟩]
      exact hεU i _ (Or.inl (hr'.trans_le (min_le_right _ _)))
    · rw [strand_of_nonpos (not_lt.mp hr0)]
      exact hs

/-- A basic neighbourhood of `a`. -/
def nbhdA (F : Finset ℝ) (ε : ℝ → ℝ) : Set Strands := {x | match x with
  | a => True
  | b => False
  | pt i t => (t : ℝ) < ε i ∨ (i ∉ F ∧ (t : ℝ) < 1 / 2 + ε i)}

/-- A basic neighbourhood of `b`. -/
def nbhdB (C : Set ℝ) (ε : ℝ → ℝ) : Set Strands := {x | match x with
  | a => False
  | b => True
  | pt i t => 1 - ε i < (t : ℝ) ∨ (i ∉ C ∧ 1 / 2 - ε i < (t : ℝ))}

/-- An open interval of radius `r` around the point with parameter `t` on strand `i`. -/
def interval (i t r : ℝ) : Set Strands := {x | match x with
  | a => False
  | b => False
  | pt j s => j = i ∧ |(s : ℝ) - t| < r}

theorem isOpen_nbhdA (F : Finset ℝ) {ε : ℝ → ℝ} (hε : ∀ i, 0 < ε i) : IsOpen (nbhdA F ε) := by
  refine isOpen_iff.mpr ⟨fun i t h ↦ ?_, fun _ ↦ ⟨F, ε, hε, fun i t ht ↦ ht⟩, fun h ↦ h.elim⟩
  change (t : ℝ) < ε i ∨ (i ∉ F ∧ (t : ℝ) < 1 / 2 + ε i) at h
  rcases h with h | ⟨hF, h⟩
  · refine ⟨ε i - t, by linarith, fun s hs ↦ Or.inl ?_⟩
    have := (abs_sub_lt_iff.mp hs).1
    linarith
  · refine ⟨1 / 2 + ε i - t, by linarith, fun s hs ↦ Or.inr ⟨hF, ?_⟩⟩
    have := (abs_sub_lt_iff.mp hs).1
    linarith

theorem isOpen_nbhdB {C : Set ℝ} (hC : C.Countable) {ε : ℝ → ℝ} (hε : ∀ i, 0 < ε i) :
    IsOpen (nbhdB C ε) := by
  refine isOpen_iff.mpr ⟨fun i t h ↦ ?_, fun h ↦ h.elim, fun _ ↦ ⟨C, hC, ε, hε, fun i t ht ↦ ht⟩⟩
  change 1 - ε i < (t : ℝ) ∨ (i ∉ C ∧ 1 / 2 - ε i < (t : ℝ)) at h
  rcases h with h | ⟨hC', h⟩
  · refine ⟨t - (1 - ε i), by linarith, fun s hs ↦ Or.inl ?_⟩
    have := (abs_sub_lt_iff.mp hs).2
    linarith
  · refine ⟨t - (1 / 2 - ε i), by linarith, fun s hs ↦ Or.inr ⟨hC', ?_⟩⟩
    have := (abs_sub_lt_iff.mp hs).2
    linarith

theorem isOpen_interval (i t r : ℝ) : IsOpen (interval i t r) := by
  refine isOpen_iff.mpr ⟨fun j s h ↦ ?_, fun h ↦ h.elim, fun h ↦ h.elim⟩
  obtain ⟨rfl, h⟩ := (h : j = i ∧ |(s : ℝ) - t| < r)
  refine ⟨r - |(s : ℝ) - t|, by linarith, fun s' hs' ↦ ⟨rfl, ?_⟩⟩
  calc |(s' : ℝ) - t| ≤ |(s' : ℝ) - s| + |(s : ℝ) - t| := abs_sub_le _ _ _
    _ < r := by linarith

instance : LocallyPathConnectedSpace Strands := by
  refine ⟨fun x ↦ hasBasis_self.mpr fun W hW ↦ ?_⟩
  obtain ⟨U, hUW, hU, hxU⟩ := mem_nhds_iff.mp hW
  have hU' := isOpen_iff.mp hU
  cases x with
  | a =>
    obtain ⟨F, ε, hε, hF⟩ := hU'.2.1 hxU
    refine ⟨nbhdA F ε, (isOpen_nbhdA F hε).mem_nhds trivial, ⟨a, trivial, fun y hy ↦ ?_⟩,
      fun y hy ↦ hUW ?_⟩
    · cases y with
      | a => exact JoinedIn.refl trivial
      | b => exact hy.elim
      | pt i t =>
        have ht : (t : ℝ) < ε i ∨ (i ∉ F ∧ (t : ℝ) < 1 / 2 + ε i) := hy
        refine ⟨⟨⟨fun s ↦ strand i ((s : ℝ) * t),
          (continuous_strand i).comp (continuous_subtypeVal.mul continuous_const)⟩, ?_, ?_⟩,
          fun s ↦ ?_⟩
        · change strand i ((0 : ℝ) * t) = a
          rw [zero_mul]; exact strand_of_nonpos le_rfl
        · change strand i ((1 : ℝ) * t) = pt i t
          rw [one_mul]; exact strand_of_mem t.property
        · change strand i ((s : ℝ) * t) ∈ nbhdA F ε
          have hle : (s : ℝ) * t ≤ t := mul_le_of_le_one_left t.property.1.le s.property.2
          by_cases hr : 0 < (s : ℝ) * t
          · rw [strand_of_mem ⟨hr, hle.trans_lt t.property.2⟩]
            change (s : ℝ) * t < ε i ∨ (i ∉ F ∧ (s : ℝ) * t < 1 / 2 + ε i)
            rcases ht with ht | ⟨hiF, ht⟩
            · exact Or.inl (hle.trans_lt ht)
            · exact Or.inr ⟨hiF, hle.trans_lt ht⟩
          · rw [strand_of_nonpos (not_lt.mp hr)]; trivial
    · cases y with
      | a => exact hxU
      | b => exact hy.elim
      | pt i t => exact hF i t hy
  | b =>
    obtain ⟨C, hC, ε, hε, hF⟩ := hU'.2.2 hxU
    refine ⟨nbhdB C ε, (isOpen_nbhdB hC hε).mem_nhds trivial, ⟨b, trivial, fun y hy ↦ ?_⟩,
      fun y hy ↦ hUW ?_⟩
    · cases y with
      | a => exact hy.elim
      | b => exact JoinedIn.refl trivial
      | pt i t =>
        have ht : 1 - ε i < (t : ℝ) ∨ (i ∉ C ∧ 1 / 2 - ε i < (t : ℝ)) := hy
        refine ⟨⟨⟨fun s ↦ strand i (1 - (s : ℝ) * (1 - t)),
          (continuous_strand i).comp (continuous_const.sub
            (continuous_subtypeVal.mul continuous_const))⟩, ?_, ?_⟩, fun s ↦ ?_⟩
        · change strand i (1 - (0 : ℝ) * (1 - t)) = b
          rw [zero_mul, sub_zero]; exact strand_of_one_le le_rfl
        · change strand i (1 - (1 : ℝ) * (1 - t)) = pt i t
          rw [one_mul, sub_sub_cancel]; exact strand_of_mem t.property
        · change strand i (1 - (s : ℝ) * (1 - t)) ∈ nbhdB C ε
          have h1t : 0 < 1 - (t : ℝ) := by linarith [t.property.2]
          have hle : (t : ℝ) ≤ 1 - (s : ℝ) * (1 - t) := by
            have := mul_le_of_le_one_left h1t.le s.property.2
            linarith
          by_cases hr : 1 - (s : ℝ) * (1 - t) < 1
          · rw [strand_of_mem ⟨t.property.1.trans_le hle, hr⟩]
            change 1 - ε i < 1 - (s : ℝ) * (1 - t) ∨
              (i ∉ C ∧ 1 / 2 - ε i < 1 - (s : ℝ) * (1 - t))
            rcases ht with ht | ⟨hiC, ht⟩
            · exact Or.inl (ht.trans_le hle)
            · exact Or.inr ⟨hiC, ht.trans_le hle⟩
          · rw [strand_of_one_le (not_lt.mp hr)]; trivial
    · cases y with
      | a => exact hy.elim
      | b => exact hxU
      | pt i t => exact hF i t hy
  | pt i t =>
    obtain ⟨δ, hδ, hδU⟩ := hU'.1 i t hxU
    have ht0 := t.property.1
    have ht1 := t.property.2
    set r := min δ (min (t : ℝ) (1 - t)) with hr
    have hr0 : 0 < r := lt_min hδ (lt_min ht0 (by linarith))
    have hrδ : r ≤ δ := min_le_left _ _
    have hrt : r ≤ t := (min_le_right _ _).trans (min_le_left _ _)
    have hrt' : r ≤ 1 - t := (min_le_right _ _).trans (min_le_right _ _)
    refine ⟨interval i t r, (isOpen_interval i t r).mem_nhds ⟨rfl, by simpa using hr0⟩,
      ⟨pt i t, ⟨rfl, by simpa using hr0⟩, fun y hy ↦ ?_⟩, fun y hy ↦ hUW ?_⟩
    · cases y with
      | a => exact hy.elim
      | b => exact hy.elim
      | pt j s =>
        obtain ⟨rfl, hs⟩ := (hy : j = i ∧ |(s : ℝ) - t| < r)
        have key : ∀ σ : unitInterval, |((t : ℝ) + σ * (s - t)) - t| < r := fun σ ↦ by
          rw [add_sub_cancel_left, abs_mul, abs_of_nonneg σ.property.1]
          exact (mul_le_of_le_one_left (abs_nonneg _) σ.property.2).trans_lt hs
        have hmem : ∀ σ : unitInterval, (t : ℝ) + σ * (s - t) ∈ Ioo (0 : ℝ) 1 := fun σ ↦ by
          have := abs_sub_lt_iff.mp (key σ)
          constructor <;> linarith [this.1, this.2]
        refine ⟨⟨⟨fun σ ↦ strand j ((t : ℝ) + σ * (s - t)), (continuous_strand j).comp
          (continuous_const.add (continuous_subtypeVal.mul continuous_const))⟩, ?_, ?_⟩,
          fun σ ↦ ?_⟩
        · change strand j ((t : ℝ) + (0 : ℝ) * (s - t)) = pt j t
          rw [zero_mul, add_zero]; exact strand_of_mem t.property
        · change strand j ((t : ℝ) + (1 : ℝ) * (s - t)) = pt j s
          rw [one_mul, add_sub_cancel]; exact strand_of_mem s.property
        · change strand j ((t : ℝ) + σ * (s - t)) ∈ interval j t r
          rw [strand_of_mem (hmem σ)]
          exact ⟨rfl, key σ⟩
    · cases y with
      | a => exact hy.elim
      | b => exact hy.elim
      | pt j s =>
        obtain ⟨rfl, hs⟩ := (hy : j = i ∧ |(s : ℝ) - t| < r)
        exact hδU s (hs.trans_le hrδ)

/-- A strand point is separated from any other point by disjoint open sets. -/
theorem exists_separation (i : ℝ) (t : Ioo (0 : ℝ) 1) (y : Strands) (hy : y ≠ pt i t) :
    ∃ U V : Set Strands, IsOpen U ∧ IsOpen V ∧ pt i t ∈ U ∧ y ∈ V ∧ Disjoint U V := by
  have ht0 := t.property.1
  have ht1 := t.property.2
  cases y with
  | a =>
    refine ⟨interval i t (t / 2), nbhdA {i} (fun _ ↦ t / 2), isOpen_interval _ _ _,
      isOpen_nbhdA _ (fun _ ↦ by linarith), ⟨rfl, by rw [sub_self, abs_zero]; linarith⟩,
      trivial,
      disjoint_left.mpr fun z hzU hzV ↦ ?_⟩
    cases z with
    | a => exact hzU
    | b => exact hzU
    | pt j s =>
      obtain ⟨rfl, hs⟩ := (hzU : j = i ∧ |(s : ℝ) - t| < t / 2)
      have hzV' : (s : ℝ) < t / 2 ∨ (j ∉ ({j} : Finset ℝ) ∧ (s : ℝ) < 1 / 2 + t / 2) := hzV
      have := (abs_sub_lt_iff.mp hs).2
      rcases hzV' with h | ⟨h, -⟩
      · linarith
      · exact h (Finset.mem_singleton_self j)
  | b =>
    refine ⟨interval i t ((1 - t) / 2), nbhdB {i} (fun _ ↦ (1 - t) / 2), isOpen_interval _ _ _,
      isOpen_nbhdB (countable_singleton i) (fun _ ↦ by linarith),
      ⟨rfl, by rw [sub_self, abs_zero]; linarith⟩, trivial, disjoint_left.mpr fun z hzU hzV ↦ ?_⟩
    cases z with
    | a => exact hzU
    | b => exact hzU
    | pt j s =>
      obtain ⟨rfl, hs⟩ := (hzU : j = i ∧ |(s : ℝ) - t| < (1 - t) / 2)
      have hzV' : 1 - (1 - t) / 2 < (s : ℝ) ∨
          (j ∉ ({j} : Set ℝ) ∧ 1 / 2 - (1 - t) / 2 < (s : ℝ)) := hzV
      have := (abs_sub_lt_iff.mp hs).1
      rcases hzV' with h | ⟨h, -⟩
      · linarith
      · exact h rfl
  | pt j s =>
    by_cases hji : j = i
    · subst hji
      have hst : (s : ℝ) ≠ t := fun h ↦ hy (by rw [Subtype.ext h])
      have hpos : 0 < |(s : ℝ) - t| := abs_pos.mpr (sub_ne_zero.mpr hst)
      refine ⟨interval j t (|(s : ℝ) - t| / 2), interval j s (|(s : ℝ) - t| / 2),
        isOpen_interval _ _ _, isOpen_interval _ _ _, ⟨rfl, by rw [sub_self, abs_zero]; linarith⟩,
        ⟨rfl, by rw [sub_self, abs_zero]; linarith⟩, disjoint_left.mpr fun z hzU hzV ↦ ?_⟩
      cases z with
      | a => exact hzU
      | b => exact hzU
      | pt k w =>
        obtain ⟨-, h₁⟩ := (hzU : k = j ∧ |(w : ℝ) - t| < |(s : ℝ) - t| / 2)
        obtain ⟨-, h₂⟩ := (hzV : k = j ∧ |(w : ℝ) - s| < |(s : ℝ) - t| / 2)
        have : |(s : ℝ) - t| ≤ |(w : ℝ) - t| + |(w : ℝ) - s| := by
          calc |(s : ℝ) - t| = |((w : ℝ) - t) - ((w : ℝ) - s)| := by ring_nf
            _ ≤ |(w : ℝ) - t| + |(w : ℝ) - s| := abs_sub _ _
        linarith
    · refine ⟨interval i t 1, interval j s 1, isOpen_interval _ _ _, isOpen_interval _ _ _,
        ⟨rfl, by rw [sub_self, abs_zero]; linarith⟩, ⟨rfl, by simp⟩,
        disjoint_left.mpr fun z hzU hzV ↦ ?_⟩
      cases z with
      | a => exact hzU
      | b => exact hzU
      | pt k w =>
        obtain ⟨rfl, -⟩ := (hzU : k = i ∧ |(w : ℝ) - t| < 1)
        exact hji (hzV : k = j ∧ _).1.symm

/-- The index of the strand of a point (`0` for the end points). -/
def index : Strands → ℝ
  | pt i _ => i
  | _ => 0

/-- No sequence converges to both `a` and `b`. -/
theorem not_tendsto_a_b {u : ℕ → Strands} (ha : Tendsto u atTop (𝓝 a))
    (hb : Tendsto u atTop (𝓝 b)) : False := by
  have hC : (range (index ∘ u)).Countable := countable_range _
  obtain ⟨n, hn₁, hn₂⟩ := ((ha.eventually ((isOpen_nbhdA ∅ (ε := fun _ ↦ 1 / 4)
    (fun _ ↦ by norm_num)).mem_nhds trivial)).and (hb.eventually ((isOpen_nbhdB hC
    (ε := fun _ ↦ 1 / 4) (fun _ ↦ by norm_num)).mem_nhds trivial))).exists
  have hi : index (u n) ∈ range (index ∘ u) := ⟨n, rfl⟩
  revert hn₁ hn₂ hi
  cases u n with
  | a => exact fun _ h _ ↦ h
  | b => exact fun h _ _ ↦ h
  | pt i t =>
    intro hn₁ hn₂ hi
    have h₁ : (t : ℝ) < 1 / 4 ∨ (i ∉ (∅ : Finset ℝ) ∧ (t : ℝ) < 1 / 2 + 1 / 4) := hn₁
    have h₂ : 1 - 1 / 4 < (t : ℝ) ∨ (i ∉ range (index ∘ u) ∧ 1 / 2 - 1 / 4 < (t : ℝ)) := hn₂
    rcases h₂ with h₂ | ⟨h₂, -⟩
    · rcases h₁ with h₁ | ⟨-, h₁⟩ <;> linarith
    · exact h₂ hi

instance : UniqueSequentialLimitsSpace Strands := by
  refine ⟨fun {u x y} hx hy ↦ ?_⟩
  by_contra hxy
  have key : ∀ U V : Set Strands, IsOpen U → IsOpen V → x ∈ U → y ∈ V → Disjoint U V → False :=
    fun U V hU hV hxU hyV hUV ↦
      let ⟨_, hn₁, hn₂⟩ :=
        ((hx.eventually (hU.mem_nhds hxU)).and (hy.eventually (hV.mem_nhds hyV))).exists
      disjoint_left.mp hUV hn₁ hn₂
  cases x with
  | pt i t =>
    obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := exists_separation i t y (Ne.symm hxy)
    exact key U V hU hV hxU hyV hUV
  | a =>
    cases y with
    | pt j s =>
      obtain ⟨U, V, hU, hV, hyU, hxV, hUV⟩ := exists_separation j s a hxy
      exact key V U hV hU hxV hyU hUV.symm
    | a => exact hxy rfl
    | b => exact not_tendsto_a_b hx hy
  | b =>
    cases y with
    | pt j s =>
      obtain ⟨U, V, hU, hV, hyU, hxV, hUV⟩ := exists_separation j s b hxy
      exact key V U hV hU hxV hyU hUV.symm
    | a => exact not_tendsto_a_b hy hx
    | b => exact hxy rfl

/-- The point `a` together with the first halves of all strands. -/
def firstHalves : Set Strands := {x | match x with
  | a => True
  | b => False
  | pt _ t => (t : ℝ) ≤ 1 / 2}

theorem isCompact_firstHalves : IsCompact firstHalves := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (show a ∈ firstHalves from trivial))
  obtain ⟨F, ε, hε, hF⟩ := (isOpen_iff.mp (hU i₀)).2.1 hi₀
  have hL : IsCompact (⋃ i ∈ F, strand i '' Icc 0 (1 / 2)) :=
    F.isCompact_biUnion fun i _ ↦ isCompact_Icc.image (continuous_strand i)
  have hLK : (⋃ i ∈ F, strand i '' Icc 0 (1 / 2)) ⊆ firstHalves := by
    intro x hx
    obtain ⟨i, -, r, hr, rfl⟩ := mem_iUnion₂.mp hx
    by_cases hr0 : 0 < r
    · rw [strand_of_mem ⟨hr0, by linarith [hr.2]⟩]
      exact hr.2
    · rw [strand_of_nonpos (not_lt.mp hr0)]
      trivial
  obtain ⟨t, ht⟩ := hL.elim_finite_subcover U hU (hLK.trans hcov)
  refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
  cases x with
  | a => exact mem_biUnion (Finset.mem_insert_self _ _) hi₀
  | b => exact hx.elim
  | pt i s =>
    have hs : (s : ℝ) ≤ 1 / 2 := hx
    by_cases hiF : i ∈ F
    · have hmem : pt i s ∈ ⋃ i ∈ F, strand i '' Icc 0 (1 / 2) :=
        mem_biUnion hiF ⟨s, ⟨s.property.1.le, hs⟩, strand_of_mem s.property⟩
      obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (ht hmem)
      exact mem_biUnion (Finset.mem_insert_of_mem hj) hxj
    · exact mem_biUnion (Finset.mem_insert_self _ _)
        (hF i s (Or.inr ⟨hiF, by linarith [hε i]⟩))

theorem b_mem_closure_firstHalves : b ∈ closure firstHalves := by
  refine mem_closure_iff.mpr fun o ho hbo ↦ ?_
  obtain ⟨C, hC, ε, hε, hU⟩ := (isOpen_iff.mp ho).2.2 hbo
  obtain ⟨i, hi⟩ : ∃ i, i ∉ C := by
    by_contra h
    push Not at h
    exact Cardinal.not_countable_real (hC.mono fun i _ ↦ h i)
  let t : Ioo (0 : ℝ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩
  refine ⟨pt i t, hU i t (Or.inr ⟨hi, ?_⟩), show (1 / 2 : ℝ) ≤ 1 / 2 from le_rfl⟩
  change 1 / 2 - ε i < 1 / 2
  linarith [hε i]

theorem not_kcSpace : ¬ KCSpace Strands := fun h ↦ by
  have := (h.isClosed_of_isCompact _ isCompact_firstHalves).closure_eq ▸
    b_mem_closure_firstHalves
  exact this

theorem not_kcSquare : ¬ KCSquare Strands := fun h ↦ by
  have hc := h.kc.isClosed_of_isCompact (firstHalves ×ˢ {a})
    (isCompact_firstHalves.prod isCompact_singleton)
  have hmem : (b, a) ∈ closure (firstHalves ×ˢ ({a} : Set Strands)) := by
    rw [closure_prod_eq]
    exact ⟨b_mem_closure_firstHalves, subset_closure rfl⟩
  rw [hc.closure_eq] at hmem
  exact hmem.1

end Strands

end TopologyByExample
