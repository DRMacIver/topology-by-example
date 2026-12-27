/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactBounded
import all TopologyByExample.Theorems.PracompactnessMaps
import all TopologyByExample.Theorems.PracompactnessSums
import Mathlib.Tactic.TypeStar

/-!
# Compact-boundedness under maps and sums

The image of a compact witness is compact. The section of an inducing
surjection is a continuous map with dense range, which gives the reverse
transfer. For sums, work on those terms which meet each summand.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace CompactBoundedSpace

/-- Equivalence along surjections inducing the topology. -/
theorem induced_iff {f : X → Y} (hi : IsInducing f) (hs : Function.Surjective f) :
    CompactBoundedSpace X ↔ CompactBoundedSpace Y := by
  obtain ⟨g, hg, hd⟩ := dense_section hi hs
  exact ⟨fun h ↦ h.dense_image hi.continuous hs.denseRange, fun h ↦ h.dense_image hg hd⟩

/-- Compact-boundedness of the Kolmogorov quotient. -/
theorem quotient_iff : CompactBoundedSpace (SeparationQuotient X) ↔ CompactBoundedSpace X :=
  (induced_iff SeparationQuotient.isInducing_mk SeparationQuotient.surjective_mk).symm

private theorem on_part (h : CompactBoundedSpace X) {f : X → Y} (hf : Continuous f)
    {W : ℕ → Set Y} (ho : ∀ n, IsOpen (W n)) :
    ∃ K : Set Y, IsCompact K ∧ ∀ n, (f ⁻¹' W n).Nonempty → (W n ∩ K).Nonempty := by
  classical
  rcases isEmpty_or_nonempty X with he | hn
  · exact ⟨∅, isCompact_empty, fun _ hm ↦ isEmptyElim hm.choose⟩
  let U := fun n ↦ if (f ⁻¹' W n).Nonempty then f ⁻¹' W n else univ
  have hu (n) : IsOpen (U n) := by
    unfold U
    split
    · exact (ho n).preimage hf
    · exact isOpen_univ
  have hm (n) : (U n).Nonempty := by
    unfold U
    split
    · assumption
    · exact univ_nonempty
  obtain ⟨K, hk, hi⟩ := h U hu hm
  refine ⟨_, hk.image hf, fun n hne ↦ ?_⟩
  obtain ⟨x, hx, hx'⟩ := hi n
  rw [show U n = f ⁻¹' W n from ite_eq_left hne] at hx
  exact ⟨f x, hx, mem_image_of_mem _ hx'⟩

/-- Compact-boundedness of a disjoint sum. -/
theorem sum_iff : CompactBoundedSpace (X ⊕ Y) ↔ CompactBoundedSpace X ∧ CompactBoundedSpace Y := by
  constructor
  · intro h
    constructor
    · rcases isEmpty_or_nonempty X with he | ⟨⟨x⟩⟩
      · exact fun _ _ hn ↦ isEmptyElim (hn 0).choose
      exact h.dense_image (f := Sum.elim id (fun _ ↦ x)) (continuous_id.sumElim continuous_const)
        (Function.Surjective.denseRange fun z ↦ ⟨.inl z, rfl⟩)
    · rcases isEmpty_or_nonempty Y with he | ⟨⟨y⟩⟩
      · exact fun _ _ hn ↦ isEmptyElim (hn 0).choose
      exact h.dense_image (f := Sum.elim (fun _ ↦ y) id) (continuous_const.sumElim continuous_id)
        (Function.Surjective.denseRange fun z ↦ ⟨.inr z, rfl⟩)
  rintro ⟨hx, hy⟩ W ho hn
  obtain ⟨K, hk, hi⟩ := hx.on_part continuous_inl ho
  obtain ⟨L, hl, hj⟩ := hy.on_part continuous_inr ho
  refine ⟨_, hk.union hl, fun n ↦ ?_⟩
  obtain ⟨x | y, hm⟩ := hn n
  · exact (hi n ⟨x, hm⟩).mono (inter_subset_inter Subset.rfl subset_union_left)
  exact (hj n ⟨y, hm⟩).mono (inter_subset_inter Subset.rfl subset_union_right)

end CompactBoundedSpace

namespace WeaklyCompactBoundedSpace

/-- Equivalence along surjections inducing the topology. -/
theorem induced_iff {f : X → Y} (hi : IsInducing f) (hs : Function.Surjective f) :
    WeaklyCompactBoundedSpace X ↔ WeaklyCompactBoundedSpace Y := by
  obtain ⟨g, hg, hd⟩ := dense_section hi hs
  exact ⟨fun h ↦ h.dense_image hi.continuous hs.denseRange, fun h ↦ h.dense_image hg hd⟩

/-- Weak compact-boundedness of the Kolmogorov quotient. -/
theorem quotient_iff :
    WeaklyCompactBoundedSpace (SeparationQuotient X) ↔ WeaklyCompactBoundedSpace X :=
  (induced_iff SeparationQuotient.isInducing_mk SeparationQuotient.surjective_mk).symm

private theorem on_part (h : WeaklyCompactBoundedSpace X) {f : X → Y} (hf : Continuous f)
    {W : ℕ → Set Y} (ho : ∀ n, IsOpen (W n)) (hi : ∃ φ : ℕ → ℕ, StrictMono φ ∧
      ∀ n, (f ⁻¹' W (φ n)).Nonempty) :
    ∃ K : Set Y, IsCompact K ∧ ∃ᶠ n in atTop, (W n ∩ K).Nonempty := by
  obtain ⟨φ, hφ, hm⟩ := hi
  obtain ⟨K, hk, hs⟩ := h _ (fun n ↦ (ho (φ n)).preimage hf) hm
  exact ⟨_, hk.image hf, hφ.tendsto_atTop.frequently
    (hs.mono fun _ ⟨x, hx, hx'⟩ ↦ ⟨f x, hx, mem_image_of_mem _ hx'⟩)⟩

/-- Weak compact-boundedness of a disjoint sum. -/
theorem sum_iff : WeaklyCompactBoundedSpace (X ⊕ Y) ↔
    WeaklyCompactBoundedSpace X ∧ WeaklyCompactBoundedSpace Y := by
  constructor
  · intro h
    constructor
    · rcases isEmpty_or_nonempty X with he | ⟨⟨x⟩⟩
      · exact fun _ _ hn ↦ isEmptyElim (hn 0).choose
      exact h.dense_image (f := Sum.elim id (fun _ ↦ x)) (continuous_id.sumElim continuous_const)
        (Function.Surjective.denseRange fun z ↦ ⟨.inl z, rfl⟩)
    · rcases isEmpty_or_nonempty Y with he | ⟨⟨y⟩⟩
      · exact fun _ _ hn ↦ isEmptyElim (hn 0).choose
      exact h.dense_image (f := Sum.elim (fun _ ↦ y) id) (continuous_const.sumElim continuous_id)
        (Function.Surjective.denseRange fun z ↦ ⟨.inr z, rfl⟩)
  rintro ⟨hx, hy⟩ W ho hn
  exact (sum_subsequence hn).elim (hx.on_part continuous_inl ho) (hy.on_part continuous_inr ho)

end WeaklyCompactBoundedSpace

end TopologyByExample
