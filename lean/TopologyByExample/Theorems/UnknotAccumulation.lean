/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.TypeStar

/-!
# Compact unions and neighbourhoods shrinking to a point

A compact limit set together with compact sets eventually contained in every
open neighbourhood of it is compact. We also separate the terms of a convergent
family by disjoint neighbourhoods that converge to the same limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Filter TopologicalSpace

namespace TopologyByExample.Unknot

variable {ι X : Type*} [TopologicalSpace X]

/-- A compact union criterion for families with a prescribed compact limit set. -/
theorem compact_union_limit {C : ι → Set X} {A : Set X} (ha : IsCompact A)
    (hc : ∀ i, IsCompact (C i))
    (ht : ∀ V : Set X, IsOpen V → A ⊆ V → ∀ᶠ i in cofinite, C i ⊆ V) :
    IsCompact (A ∪ ⋃ i, C i) := by
  classical
  apply isCompact_of_finite_subcover
  intro J U ho hu
  obtain ⟨s, hs⟩ := ha.elim_finite_subcover U ho (subset_union_left.trans hu)
  let V := ⋃ j ∈ s, U j
  have hv : IsOpen V := isOpen_biUnion fun j _ ↦ ho j
  let E := {i | ¬ C i ⊆ V}
  have he : E.Finite := ht V hv hs
  have he' := he.isCompact_biUnion (f := C) fun i _ ↦ hc i
  have hes : (⋃ i ∈ E, C i) ⊆ ⋃ j, U j := iUnion₂_subset fun i _ ↦
    (subset_iUnion C i).trans (subset_union_right.trans hu)
  obtain ⟨t, ht'⟩ := he'.elim_finite_subcover U ho hes
  have hs' : V ⊆ ⋃ j ∈ s ∪ t, U j := iUnion₂_subset fun j hj ↦
    subset_iUnion₂_of_subset j (Finset.mem_union_left t hj) Subset.rfl
  refine ⟨s ∪ t, union_subset (hs.trans hs') (iUnion_subset fun i ↦ ?_)⟩
  by_cases hi : C i ⊆ V
  · exact hi.trans hs'
  exact (subset_iUnion₂_of_subset i (show i ∈ E from hi) Subset.rfl).trans
    (ht'.trans (iUnion₂_subset fun j hj ↦
      subset_iUnion₂_of_subset j (Finset.mem_union_right s hj) Subset.rfl))

/-- Disjoint neighbourhoods of a convergent family of distinct points can be
chosen to shrink to the limit. -/
theorem shrinking_neighbourhoods [MetrizableSpace X] {p : ι → X} {x : X}
    (hp : Injective p) (hne : ∀ i, p i ≠ x) (ht : Tendsto p cofinite (𝓝 x)) :
    ∃ V : ι → Set X, (∀ i, V i ∈ 𝓝 (p i)) ∧ Pairwise (Disjoint on V) ∧
      (∀ i, x ∉ V i) ∧ ∀ U ∈ 𝓝 x, ∀ᶠ i in cofinite, V i ⊆ U := by
  let := metrizableSpaceMetric X
  have hs (i : ι) : ∃ r : ℝ, 0 < r ∧ r ≤ dist x (p i) ∧ ∀ j, j ≠ i → r ≤ dist (p j) (p i) := by
    let W := insert x (p '' ({i}ᶜ))
    have hc : IsCompact W := by
      have ht' : Tendsto (p ∘ (Subtype.val : ({i}ᶜ : Set ι) → ι)) cofinite (𝓝 x) :=
        ht.comp Subtype.val_injective.tendsto_cofinite
      rw [show W = insert x (range (p ∘ (Subtype.val : ({i}ᶜ : Set ι) → ι))) by
        rw [range_comp, Subtype.range_coe]]
      exact ht'.isCompact_insert_range_of_cofinite
    have hi : p i ∉ W := by
      rintro (h | ⟨j, hj, he⟩)
      · exact hne i h
      · exact hj (hp he)
    obtain ⟨r, hr, h⟩ := Metric.mem_nhds_iff.mp (hc.isClosed.isOpen_compl.mem_nhds hi)
    refine ⟨r, hr, le_of_not_gt fun he ↦ h (Metric.mem_ball.mpr he) (mem_insert _ _), ?_⟩
    exact fun j hj ↦ le_of_not_gt fun he ↦ h (Metric.mem_ball.mpr he) (Or.inr ⟨j, hj, rfl⟩)
  choose r hr hx hsep using hs
  refine ⟨fun i ↦ Metric.ball (p i) (r i / 2),
    fun i ↦ Metric.ball_mem_nhds _ (half_pos (hr i)), ?_, ?_, ?_⟩
  · intro i j hij
    apply Set.disjoint_left.mpr
    intro y hy hy'
    rw [Metric.mem_ball] at hy hy'
    linarith [hsep j i hij, hsep i j hij.symm, dist_comm (p j) (p i),
      dist_triangle_left (p i) (p j) y]
  · intro i hi
    exact (half_lt_self (hr i)).not_ge ((hx i).trans (Metric.mem_ball.mp hi).le)
  · intro U hu
    obtain ⟨ε, hε, h⟩ := Metric.mem_nhds_iff.mp hu
    filter_upwards [ht.eventually (Metric.ball_mem_nhds x (half_pos hε))] with i hi
    intro y hy
    apply h
    rw [Metric.mem_ball] at hy ⊢
    linarith [hx i, dist_comm x (p i), dist_triangle y (p i) x]

end TopologyByExample.Unknot
