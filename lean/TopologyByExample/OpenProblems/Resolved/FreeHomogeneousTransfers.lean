/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FreeHomogeneous
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Separation.GDelta
import TopologyByExample.Theorems.CozeroComplements
import Mathlib.Topology.Order.Real

/-!
# Properties of free homogeneous extensions

If all compact sets of a `T₁` space `A` are closed, or if all convergent sequences of `A` are
eventually constant, then the free homogeneous extension of `A` has the same property. If `A` is
perfectly normal, then so is its free homogeneous extension: a continuous function with a given zero
set is constructed block by block, starting from the root.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.FreeHomogeneous

variable {A : Type} [TopologicalSpace A]

/-- Closedness of compact sets passes to the free homogeneous extension. -/
theorem kcSpace [T1Space A] [KCSpace A] : KCSpace (Point A) := by
  refine ⟨fun K hK ↦ isClosed_iff.mpr fun β ↦ ?_⟩
  exact KCSpace.isClosed_of_isCompact _ ((isClosedEmbedding_pt β).isCompact_preimage hK)

/-- Sequential discreteness passes to the free homogeneous extension. -/
theorem sequentiallyDiscreteSpace [T1Space A] [SequentiallyDiscreteSpace A] :
    SequentiallyDiscreteSpace (Point A) := by
  refine ⟨fun u x hu ↦ ?_⟩
  by_contra hne
  -- a block that contains infinitely many terms different from the limit
  by_cases h : ∃ β : Block A, {n | u n ≠ x ∧ u n ∈ range (pt β)}.Infinite
  · obtain ⟨β, hβ⟩ := h
    obtain ⟨φ, hφ, hφ'⟩ := extraction_of_frequently_atTop
      (Nat.frequently_atTop_iff_infinite.mpr hβ)
    choose a ha using fun n ↦ (hφ' n).2
    have h1 : Tendsto (fun n ↦ pt β (a n)) atTop (𝓝 x) :=
      (hu.comp hφ.tendsto_atTop).congr fun n ↦ (ha n).symm
    obtain ⟨b, rfl⟩ := (isClosedEmbedding_pt β).isClosed_range.mem_of_tendsto h1
      (Eventually.of_forall fun n ↦ mem_range_self _)
    obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto a b
      ((isClosedEmbedding_pt β).tendsto_nhds_iff.mpr h1)).exists
    exact (hφ' n).1 (by rw [← ha n, hn])
  · push Not at h
    have h1 : IsClosed (u '' {n | u n ≠ x}) := by
      refine isClosed_iff.mpr fun β ↦ Set.Finite.isClosed ?_
      refine Set.Finite.of_finite_image (f := pt β) (((h β).image u).subset ?_)
        (pt_injective β).injOn
      rintro _ ⟨a, ⟨n, hn, hna⟩, rfl⟩
      exact ⟨n, ⟨hn, a, hna.symm⟩, hna⟩
    refine hne ((hu.eventually (h1.isOpen_compl.mem_nhds ?_)).mono fun n hn ↦ ?_)
    · rintro ⟨n, hn, h2⟩
      exact hn h2
    · by_contra h2
      exact hn ⟨n, h2, rfl⟩

section Perfect

variable (g : List (A × A) × A → A → ℝ)

open Classical in
/-- Glue functions on the blocks, starting from the root. -/
private def glue (C : Set (Point A)) : List (A × A) → ℝ
  | [] => if root ∈ C then 0 else 1
  | p :: x => g (x, p.1) p.2 *
      (if g (x, p.1) p.1 = 0 then 1 else glue C x / g (x, p.1) p.1)

end Perfect

/-- A closed set is the zero set of a continuous function without negative values. -/
private theorem exists_zero_function [PerfectlyNormalSpace A] {C : Set (Point A)}
    (hC : IsClosed C) : ∃ f : Point A → ℝ, Continuous f ∧ (∀ x, 0 ≤ f x) ∧
      ∀ x, f x = 0 ↔ x ∈ C := by
  classical
  have h1 (β : List (A × A) × A) : ∃ g : A → ℝ, Continuous g ∧ (∀ a, 0 ≤ g a) ∧
      ∀ h, ∀ a, g a = 0 ↔ pt (⟨β, h⟩ : Block A) a ∈ C := by
    by_cases h : Reduced β.1 ∧ tip β.1 ≠ some β.2
    · obtain ⟨f, hf, hf'⟩ := isZeroSet_of_closed_perfectlyNormal
        (isClosed_iff.mp hC (⟨β, h⟩ : Block A))
      refine ⟨fun a ↦ |f a|, hf.abs, fun a ↦ abs_nonneg _, fun _ a ↦ abs_eq_zero.trans ?_⟩
      exact Set.ext_iff.mp hf' a
    · exact ⟨fun _ ↦ 0, continuous_const, fun _ ↦ le_rfl, fun h' ↦ absurd h' h⟩
  choose g hg hg0 hgC using h1
  let f : Point A → ℝ := fun x ↦ glue g C x.val
  have hgC' (β : Block A) (a : A) : g β.val a = 0 ↔ pt β a ∈ C := hgC β.val β.property a
  have hcons (β : Block A) (a : A) (ha : a ≠ β.entry) : f (pt β a) = g β.val a *
      (if g β.val β.entry = 0 then 1 else f β.base / g β.val β.entry) := by
    change glue g C (pt β a).val = _
    rw [pt_of_ne ha]
    rfl
  have hf (x : Point A) : 0 ≤ f x ∧ (f x = 0 ↔ x ∈ C) := by
    induction x using induction with
    | h0 =>
      change 0 ≤ (if root ∈ C then (0 : ℝ) else 1) ∧ ((if root ∈ C then (0 : ℝ) else 1) = 0 ↔ _)
      by_cases h : root ∈ C
      · rw [ite_eq_left h]
        exact ⟨le_rfl, fun _ ↦ h, fun _ ↦ rfl⟩
      · rw [ite_eq_right h]
        exact ⟨zero_le_one, fun h' ↦ absurd h' one_ne_zero, fun h' ↦ absurd h' h⟩
    | h1 β a ha ih =>
      rw [hcons β a ha, ← hgC' β a]
      by_cases h : g β.val β.entry = 0
      · rw [ite_eq_left h, mul_one]
        exact ⟨hg0 _ _, Iff.rfl⟩
      · rw [ite_eq_right h]
        have h2 : f β.base ≠ 0 := fun h' ↦ h ((hgC' β _).mpr (pt_entry β ▸ ih.2.mp h'))
        have h3 := div_ne_zero h2 h
        exact ⟨mul_nonneg (hg0 _ _) (div_nonneg ih.1 (hg0 _ _)),
          mul_eq_zero.trans (or_iff_left h3)⟩
  refine ⟨f, continuous_iff.mpr fun β ↦ ?_, fun x ↦ (hf x).1, fun x ↦ (hf x).2⟩
  let c : ℝ := if g β.val β.entry = 0 then 1 else f β.base / g β.val β.entry
  refine ((hg β.val).mul (continuous_const (y := c))).congr fun a ↦ Eq.symm ?_
  by_cases ha : a = β.entry
  · subst ha
    change f (pt β β.entry) = _
    rw [pt_entry]
    change f β.base = g β.val β.entry *
      if g β.val β.entry = 0 then 1 else f β.base / g β.val β.entry
    by_cases h : g β.val β.entry = 0
    · rw [h, zero_mul]
      exact (hf β.base).2.mpr (pt_entry β ▸ (hgC' β _).mp h)
    · rw [ite_eq_right h, mul_div_cancel₀ _ h]
  · exact hcons β a ha

/-- Perfect normality passes to the free homogeneous extension. -/
theorem perfectlyNormalSpace [PerfectlyNormalSpace A] : PerfectlyNormalSpace (Point A) where
  normal C D hC hD hCD := by
    obtain ⟨f, hf, hf0, hfC⟩ := exists_zero_function hC
    obtain ⟨g, hg, hg0, hgD⟩ := exists_zero_function hD
    refine ⟨{x | f x < g x}, {x | g x < f x}, isOpen_lt hf hg, isOpen_lt hg hf, fun x hx ↦ ?_,
      fun x hx ↦ ?_, disjoint_left.mpr fun x (h : f x < g x) h' ↦ lt_asymm h h'⟩
    · change f x < g x
      rw [(hfC x).mpr hx]
      exact lt_of_le_of_ne (hg0 x) fun h ↦ disjoint_left.mp hCD hx ((hgD x).mp h.symm)
    · change g x < f x
      rw [(hgD x).mpr hx]
      exact lt_of_le_of_ne (hf0 x) fun h ↦ disjoint_left.mp hCD ((hfC x).mp h.symm) hx
  closed_gdelta C hC := by
    obtain ⟨f, hf, -, hfC⟩ := exists_zero_function hC
    have h1 : C = f ⁻¹' {0} := Set.ext fun x ↦ (hfC x).symm
    rw [h1]
    exact (isClosed_singleton.isGδ).preimage hf

end TopologyByExample.OpenProblems.Resolved.FreeHomogeneous
