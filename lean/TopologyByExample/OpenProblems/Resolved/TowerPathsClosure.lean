/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsCylinder
public import TopologyByExample.OpenProblems.Resolved.TowerPathsEdges

/-!
# The closure of the finite paths

Going backwards through the labels connects every selected edge to the origin.
The closure contains the vertices of the long interval and inherits separation
and radiality from the full image of the cylinder.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TowerPaths.Paths

open Set Filter Topology TopologicalSpace Function GammaNSpace
open scoped _root_.OnePoint

variable {A : OmegaOne → Set ℕ} (P : Paths A)

/-- The union of the selected edges. -/
def body : Set (OmegaOne → ℝ) :=
  ⋃ n : P.used, range (fun t ↦ P.edge (pt A n.val, t))

/-- The closure of the union of the selected edges. -/
def hull : Set (OmegaOne → ℝ) := closure P.body

/-- Every selected segment lies in the union. -/
theorem mem_body {n : ℕ} (hn : n ∈ P.used) (t : unitInterval) :
    P.edge (pt A n, t) ∈ P.body := mem_iUnion.mpr ⟨⟨n, hn⟩, t, rfl⟩

variable (h : OrdinalCombinatorics.IsIncreasingOmega1Tower A) [T2Space (Base A)]

include h

/-- Following predecessors gives a connected set back to the origin. -/
theorem connected : PreconnectedSpace P.hull := by
  apply isPreconnected_iff_preconnectedSpace.mp
  apply IsPreconnected.closure
  apply isPreconnected_of_forall (0 : OmegaOne → ℝ)
  intro y hy
  obtain ⟨⟨n, hn⟩, t, rfl⟩ := mem_iUnion.mp hy
  change ∃ s, s ⊆ P.body ∧ 0 ∈ s ∧ P.edge (pt A n, t) ∈ s ∧ IsPreconnected s
  clear hy
  induction n using Nat.strong_induction_on generalizing t with
  | ind n ih =>
    let e := fun t ↦ P.edge (pt A n, t)
    have he : IsPreconnected (range e) :=
      isPreconnected_range ((P.continuous_edge h).comp (continuous_const.prodMk continuous_id))
    have hs : range e ⊆ P.body := range_subset_iff.mpr (P.mem_body hn)
    cases heq : P.prev n hn with
    | none =>
      exact ⟨_, hs, ⟨0, (P.edge_zero _).trans (P.source_first heq)⟩, mem_range_self t, he⟩
    | some m =>
      obtain ⟨hm, hmn⟩ := P.prev_lt heq
      obtain ⟨s, hsub, hz, hx, hp⟩ := ih m hmn hm 1
      have he₀ : e 0 ∈ s := by
        rw [P.edge_one] at hx
        simpa only [e, P.edge_zero, P.source_next heq] using hx
      exact ⟨_, union_subset hsub hs, Or.inl hz, Or.inr (mem_range_self t),
        hp.union _ he₀ (mem_range_self 0) he⟩

/-- Countably many separable segments have dense union. -/
theorem separable : SeparableSpace P.hull := by
  let f (n : P.used) (t : unitInterval) : P.hull :=
    ⟨P.edge (pt A n.val, t), subset_closure (P.mem_body n.property t)⟩
  have hf (n : P.used) : Continuous (f n) :=
    ((P.continuous_edge h).comp (continuous_const.prodMk continuous_id)).subtype_mk _
  have hd : Dense (⋃ n, range (f n)) := by
    intro y
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    apply closure_mono _ (show y.val ∈ closure P.body from y.property)
    intro z hz
    obtain ⟨n, t, rfl⟩ := mem_iUnion.mp hz
    exact ⟨_, mem_iUnion.mpr ⟨n, mem_range_self t⟩, rfl⟩
  exact hd.isSeparable_iff.mp (IsSeparable.iUnion fun n ↦ isSeparable_range (hf n))

/-- The compact image of the cylinder contains the closure. -/
theorem subset_range : P.hull ⊆ range P.edge := by
  refine closure_minimal ?_ (isCompact_range (P.continuous_edge h)).isClosed
  intro z hz
  obtain ⟨n, t, rfl⟩ := mem_iUnion.mp hz
  exact ⟨(pt A n, t), rfl⟩

/-- The hull is a closed subset of the compact image. -/
theorem compact : CompactSpace P.hull :=
  isCompact_iff_compactSpace.mp ((isCompact_range (P.continuous_edge h)).of_isClosed_subset
    isClosed_closure (P.subset_range h))

/-- Complete normality passes from the image to the hull. -/
theorem normal [CompletelyNormalSpace (Base A)] : CompletelyNormalSpace P.hull := by
  have := active_perfect h
  have hn : CompletelyNormalSpace (range P.edge) :=
    cylinder_normal (active_open h) (P.continuous_edge h).rangeFactorization
      rangeFactorization_surjective (fun x hx r t ↦ Subtype.ext (P.constant_edge x hx r t))
  exact (IsEmbedding.inclusion (P.subset_range h)).isInducing.completelyNormalSpace

/-- The hull inherits radiality from the image. -/
theorem radial [RadialSpace (Base A)] : RadialSpace P.hull := by
  have := active_first h
  have hr : RadialSpace (range P.edge) :=
    cylinder_radial (active_open h) (P.continuous_edge h).rangeFactorization
      rangeFactorization_surjective (fun x hx r t ↦ Subtype.ext (P.constant_edge x hx r t))
  exact RadialSpace.of_isInducing (IsEmbedding.inclusion (P.subset_range h)).isInducing

/-- Every successor vertex is approximated by selected ends. -/
theorem contains_stage (α : OmegaOne) : vertex (stage A (Order.succ α)) ∈ P.hull := by
  have hi : (idx (Order.succ α) : GammaN A) ∈ closure (nat '' P.used) := by
    rw [mem_closure_iff_nhds_basis (hasBasis_nhds_idx h _)]
    rintro ⟨g, F⟩ hg
    have hle : g ≤ (α : WithBot OmegaOne) := by
      induction g with
      | bot => exact bot_le
      | coe β => exact WithBot.coe_le_coe.mpr (Order.lt_succ_iff.mp (WithBot.coe_lt_coe.mp hg))
    obtain ⟨b, hb⟩ := ((lowA_almostSubset h hle).union F.finite_toSet).bddAbove
    obtain ⟨i, hi, k, hk, ht⟩ := ((P.high b).and (P.crosses α)).exists
    obtain ⟨he, he'⟩ := ht k hk
    refine ⟨nat k, ⟨k, ⟨i, hk⟩, rfl⟩, nat_mem_basic.mpr ⟨he'.mpr le_rfl, ?_, ?_⟩⟩
    · exact fun ha ↦ (hi k hk).not_ge (hb (Or.inl ⟨ha, fun h' ↦ lt_irrefl k (he.mp h')⟩))
    exact fun ha ↦ (hi k hk).not_ge (hb (Or.inr ha))
  have hf : Continuous (fun y : GammaN A ↦ vertex (y : Base A)) :=
    (continuous_vertex h).comp OnePoint.continuous_coe
  refine closure_mono ?_ (image_closure_subset_closure_image hf (mem_image_of_mem _ hi))
  rintro _ ⟨_, ⟨n, hn, rfl⟩, rfl⟩
  change vertex (pt A n) ∈ P.body
  rw [← P.edge_one]
  exact P.mem_body hn 1

end TopologyByExample.OpenProblems.Resolved.TowerPaths.Paths
