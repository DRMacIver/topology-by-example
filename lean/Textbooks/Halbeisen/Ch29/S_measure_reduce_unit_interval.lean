/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# Halbeisen 29.S.measure_reduce_unit_interval: Measures on the unit interval suffice

The item is a parenthetical remark in the chapter's historical prelude: when showing that the Continuum Hypothesis
rules out a finite, σ-additive, non-vanishing measure on all subsets of `ℝ` that is zero for points, it is enough
to look at measures on subsets of the unit interval. We formalize this as an equivalence between the existence of
such a measure on `ℝ` and the existence of one on the subsets of `Set.Icc 0 1` with the same three properties.
The two directions are both included; the reading and its alternative are recorded in the flags of the
translation record.

The notions on the unit interval (a measure on the subsets of `I`, finite, zero for points, vanishing identically)
are used only by this item, so they are local definitions: they are the glossary notions with every quantifier
restricted to subsets of `I`, and values outside `I` are ignored. The σ-additivity clause is the glossary clause
restricted to countable families of pairwise disjoint subsets of `I`. The glossary notions on all subsets of `ℝ`
(`Halbeisen.IsFiniteSigmaMeasure`, `Halbeisen.IsZeroForPoints`, `Halbeisen.VanishesIdentically`) are used unchanged.
The statement does not depend on any result of the book. The proof uses no translation invariance: a measure on
`ℝ` that does not vanish identically has a positive value on some piece `X ∩ [n, n+1)`; the sets `Z ⊆ [0, 1]`
are assigned the measure of their shift `Z + n`, which lies in that piece (the shift is injective, so images of
disjoint families stay disjoint). Conversely, a measure on the subsets of `[0, 1]` is extended to `ℝ` by
restriction: `X ↦ ν (X ∩ [0, 1])`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF

/-- Halbeisen 29.S.measure_reduce_unit_interval (local). A function `μ : Set ℝ → ENNReal` is σ-additive on the
subsets of `I` when the measure of a union of a countable, pairwise disjoint family of subsets of `I` is the sum of
the measures of its members. Values on sets not contained in `I` are ignored. -/
def IsSigmaAdditiveOn (I : Set ℝ) (μ : Set ℝ → ENNReal) : Prop :=
  ∀ (ι : Type) [Countable ι] (X : ι → Set ℝ), (∀ i, X i ⊆ I) →
    Pairwise (fun i j => Disjoint (X i) (X j)) → μ (⋃ i, X i) = ∑' i, μ (X i)

/-- Halbeisen 29.S.measure_reduce_unit_interval (local). A finite measure on the subsets of `I`: it is σ-additive on
the subsets of `I` and its value on `I` is not infinite. -/
def IsFiniteSigmaMeasureOn (I : Set ℝ) (μ : Set ℝ → ENNReal) : Prop :=
  IsSigmaAdditiveOn I μ ∧ μ I ≠ ⊤

/-- Halbeisen 29.S.measure_reduce_unit_interval (local). A function on the subsets of `I` is zero for points of `I`
when every singleton contained in `I` has measure zero. -/
def IsZeroForPointsOn (I : Set ℝ) (μ : Set ℝ → ENNReal) : Prop :=
  ∀ x ∈ I, μ {x} = 0

/-- Halbeisen 29.S.measure_reduce_unit_interval (local). A function on the subsets of `I` vanishes identically on
`I` when it is zero on every subset of `I`. Non-vanishing is the negation. -/
def VanishesIdenticallyOn (I : Set ℝ) (μ : Set ℝ → ENNReal) : Prop :=
  ∀ X ⊆ I, μ X = 0

/-- A σ-additive function on `ℝ` stays σ-additive on the subsets of `I` after an injective change of variable
`f`: the images of a countable disjoint family are a countable disjoint family. -/
private lemma isSigmaAdditiveOn_comp_image (I : Set ℝ) {μ : Set ℝ → ENNReal} (hμ : Halbeisen.IsSigmaAdditive μ)
    (f : ℝ → ℝ) (hf : Function.Injective f) : IsSigmaAdditiveOn I (fun Z => μ (f '' Z)) := by
  intro ι _ X _ hX
  simp only [Set.image_iUnion]
  exact hμ ι (fun i => f '' X i) (fun i j hij => (Set.disjoint_image_iff hf).2 (hX hij))

/-- The measure of the empty set is zero for a σ-additive function on the subsets of `I`. -/
private lemma measure_empty_of_isSigmaAdditiveOn {I : Set ℝ} {ν : Set ℝ → ENNReal}
    (h : IsSigmaAdditiveOn I ν) : ν ∅ = 0 := by
  have h0 := h PEmpty (fun _ => ∅) (fun i => i.elim) (by intro i j _; exact i.elim)
  simpa using h0

/-- A σ-additive function on `ℝ` with a non-zero value on some set has a non-zero value on some piece
`X ∩ [n, n+1)` for an integer `n`. -/
private lemma exists_piece_ne_zero {μ : Set ℝ → ENNReal} (hμ : Halbeisen.IsSigmaAdditive μ) {X : Set ℝ}
    (hX : μ X ≠ 0) : ∃ n : ℤ, μ (X ∩ Ico (n : ℝ) ((n : ℝ) + 1)) ≠ 0 := by
  by_contra hc
  simp only [ne_eq, not_exists, not_not] at hc
  apply hX
  have hU : X = ⋃ n : ℤ, X ∩ Ico (n : ℝ) ((n : ℝ) + 1) := by
    ext x
    simp only [mem_iUnion, mem_inter_iff, mem_Ico]
    constructor
    · intro hx
      exact ⟨⌊x⌋, hx, Int.floor_le x, Int.lt_floor_add_one x⟩
    · rintro ⟨n, hx, -⟩
      exact hx
  have hd : Pairwise (fun m n : ℤ => Disjoint (X ∩ Ico (m : ℝ) ((m : ℝ) + 1))
      (X ∩ Ico (n : ℝ) ((n : ℝ) + 1))) := by
    intro m n hmn
    have key : (m : ℝ) + 1 ≤ n ∨ (n : ℝ) + 1 ≤ m := by
      rcases lt_or_gt_of_ne hmn with h | h
      · left
        exact_mod_cast Int.add_one_le_of_lt h
      · right
        exact_mod_cast Int.add_one_le_of_lt h
    have hd0 : Disjoint (Ico (m : ℝ) ((m : ℝ) + 1)) (Ico (n : ℝ) ((n : ℝ) + 1)) := by
      rw [Set.disjoint_left]
      intro x hx hy
      rcases key with h | h <;> linarith [hx.1, hx.2, hy.1, hy.2]
    exact Disjoint.mono inter_subset_right inter_subset_right hd0
  have h2 : μ (⋃ n : ℤ, X ∩ Ico (n : ℝ) ((n : ℝ) + 1)) =
      ∑' n : ℤ, μ (X ∩ Ico (n : ℝ) ((n : ℝ) + 1)) :=
    hμ ℤ (fun n : ℤ => X ∩ Ico (n : ℝ) ((n : ℝ) + 1)) hd
  rw [hU, h2]
  simp only [hc, tsum_zero]

/-- Halbeisen 29.S.measure_reduce_unit_interval. It is enough to consider measures on the unit interval: there is a
finite σ-additive measure on all subsets of `ℝ` that is zero for points and does not vanish identically if and only
if there is one on the subsets of `[0, 1]` with the same three properties. -/
theorem exists_measure_real_iff_exists_measure_unit_interval :
    (∃ μ : Set ℝ → ENNReal,
        IsFiniteSigmaMeasure μ ∧ IsZeroForPoints μ ∧ ¬ VanishesIdentically μ) ↔
      (∃ ν : Set ℝ → ENNReal,
        IsFiniteSigmaMeasureOn (Icc 0 1) ν ∧ IsZeroForPointsOn (Icc 0 1) ν ∧
          ¬ VanishesIdenticallyOn (Icc 0 1) ν) := by
  constructor
  · rintro ⟨μ, ⟨hσ, htop⟩, hzero, hnv⟩
    have hz : ∀ x : ℝ, μ {x} = 0 := hzero
    obtain ⟨X, hX⟩ : ∃ X : Set ℝ, μ X ≠ 0 := by
      by_contra hc
      simp only [ne_eq, not_exists, not_not] at hc
      exact hnv hc
    obtain ⟨n, hn⟩ := exists_piece_ne_zero hσ hX
    have hφ : Function.Injective (fun x : ℝ => x + (n : ℝ)) := add_left_injective _
    have hsurj : Function.Surjective (fun x : ℝ => x + (n : ℝ)) := fun y => ⟨y - n, by simp⟩
    obtain ⟨ρ, hρ⟩ := (isSigmaAdditive_iff_exists_measure μ).1 hσ
    refine ⟨fun Z => μ ((fun x : ℝ => x + (n : ℝ)) '' Z), ⟨isSigmaAdditiveOn_comp_image _ hσ _ hφ, ?_⟩,
      ?_, ?_⟩
    · show μ ((fun x : ℝ => x + (n : ℝ)) '' Icc 0 1) ≠ ⊤
      have hle : ρ ((fun x : ℝ => x + (n : ℝ)) '' Icc 0 1) ≤ ρ univ :=
        MeasureTheory.measure_mono (μ := ρ) (subset_univ _)
      simp only [hρ] at hle
      exact ne_top_of_le_ne_top htop hle
    · intro x _
      show μ ((fun x : ℝ => x + (n : ℝ)) '' {x}) = 0
      rw [Set.image_singleton]
      exact hz _
    · unfold VanishesIdenticallyOn
      intro h
      have hsub : (fun x : ℝ => x + (n : ℝ)) ⁻¹' (X ∩ Ico (n : ℝ) ((n : ℝ) + 1)) ⊆ Icc 0 1 := by
        intro x hx
        simp only [Set.mem_preimage, Set.mem_inter_iff, Set.mem_Ico] at hx
        exact ⟨by linarith [hx.2.1], by linarith [hx.2.2]⟩
      have h1 := h _ hsub
      simp only at h1
      rw [Set.image_preimage_eq _ hsurj] at h1
      exact hn h1
  · rintro ⟨ν, ⟨hσ, htop⟩, hzero, hnv⟩
    have hempty := measure_empty_of_isSigmaAdditiveOn hσ
    refine ⟨fun X => ν (X ∩ Icc 0 1), ⟨⟨?_, ?_⟩, ?_, ?_⟩⟩
    · intro ι _ X hX
      show ν ((⋃ i, X i) ∩ Icc 0 1) = ∑' i, ν (X i ∩ Icc 0 1)
      rw [Set.iUnion_inter]
      exact hσ ι (fun i => X i ∩ Icc 0 1) (fun i => inter_subset_right)
        (fun i j hij => Disjoint.mono inter_subset_left inter_subset_left (hX hij))
    · show ν (univ ∩ Icc 0 1) ≠ ⊤
      rw [univ_inter]
      exact htop
    · intro x
      show ν ({x} ∩ Icc 0 1) = 0
      by_cases hx : x ∈ Icc 0 1
      · rw [Set.inter_eq_left.2 (singleton_subset_iff.2 hx)]
        exact hzero x hx
      · rw [Set.singleton_inter_eq_empty.2 hx]
        exact hempty
    · simp only [VanishesIdenticallyOn, not_forall] at hnv
      obtain ⟨Y, hYI, hY⟩ := hnv
      intro h
      have h' := h Y
      simp only [Set.inter_eq_left.2 hYI] at h'
      exact hY h'

end Halbeisen
