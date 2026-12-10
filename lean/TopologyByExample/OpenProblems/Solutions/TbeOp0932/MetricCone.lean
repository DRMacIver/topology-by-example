/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/

module

public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.MetricSpace.Closeds
public import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Tactic

/-!
# Continuous metrics above a background metric

A closed subset of the space of continuous functions on the square parametrizes compatible
metrics. Their diameters vary continuously with both the metric and the compact set.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0932

/-- Continuous metrics on the square that dominate the original distance. -/
abbrev MetricKernel (X : Type) [MetricSpace X] :=
  {d : C(X × X, ℝ) // (∀ x, d (x, x) = 0) ∧ (∀ x y, d (x, y) = d (y, x)) ∧
    (∀ x y z, d (x, z) ≤ d (x, y) + d (y, z)) ∧ (∀ x y, dist x y ≤ d (x, y))}

variable {X : Type} [MetricSpace X]

/-- The original distance is a member of the metric cone. -/
instance : Nonempty (MetricKernel X) :=
  ⟨⟨⟨fun p ↦ dist p.1 p.2, continuous_fst.dist continuous_snd⟩,
    dist_self, dist_comm, dist_triangle, fun _ _ ↦ le_rfl⟩⟩

variable [CompactSpace X]

/-- Uniform limits within the cone satisfy the metric constraints. -/
instance : CompleteSpace (MetricKernel X) := by
  let S := {d : C(X × X, ℝ) | (∀ x, d (x, x) = 0) ∧ (∀ x y, d (x, y) = d (y, x)) ∧
    (∀ x y z, d (x, z) ≤ d (x, y) + d (y, z)) ∧ (∀ x y, dist x y ≤ d (x, y))}
  suffices hs : IsClosed S from hs.completeSpace_coe
  change IsClosed {d : C(X × X, ℝ) | _ ∧ _ ∧ _ ∧ _}
  simp only [ofPred_and, ofPred_forall]
  apply IsClosed.inter _ (IsClosed.inter _ (IsClosed.inter _ _))
  · exact isClosed_iInter fun x ↦ isClosed_eq (continuous_eval_const (x, x)) continuous_const
  · exact isClosed_iInter fun x ↦ isClosed_iInter fun y ↦
      isClosed_eq (continuous_eval_const (x, y)) (continuous_eval_const (y, x))
  · exact isClosed_iInter fun x ↦ isClosed_iInter fun y ↦ isClosed_iInter fun z ↦
      isClosed_le (continuous_eval_const (x, z))
        ((continuous_eval_const (x, y)).add (continuous_eval_const (y, z)))
  · exact isClosed_iInter fun x ↦ isClosed_iInter fun y ↦
      isClosed_le continuous_const (continuous_eval_const (x, y))

/-- The kernel is the distance on the graph of its distance functions in the sup norm. -/
theorem kernel_realization (d : MetricKernel X) :
    ∃ (Y : Type) (_ : MetricSpace Y) (e : X ≃ₜ Y), ∀ x y, dist (e x) (e y) = d.val (x, y) := by
  let g (x : X) := (x, d.val.curry x)
  let e : X ≃ₜ range g := (isEmbedding_graph d.val.curry.continuous).toHomeomorph
  refine ⟨range g, inferInstance, e, fun x y ↦ ?_⟩
  change max (dist x y) (dist (d.val.curry x) (d.val.curry y)) = d.val (x, y)
  have h₀ : 0 ≤ d.val (x, y) := dist_nonneg.trans (d.property.2.2.2 x y)
  refine le_antisymm (max_le (d.property.2.2.2 x y) ?_) ?_
  · apply (ContinuousMap.dist_le h₀).2
    intro z
    change |d.val (x, z) - d.val (y, z)| ≤ d.val (x, y)
    have h := d.property.2.2.1 y x z
    rw [d.property.2.1 y x] at h
    exact abs_sub_le_iff.mpr ⟨by linarith [d.property.2.2.1 x y z], by linarith⟩
  · apply le_trans _ (le_max_right _ _)
    have h := ContinuousMap.dist_apply_le_dist (f := d.val.curry x) (g := d.val.curry y) y
    simpa only [ContinuousMap.curry_apply, Real.dist_eq, d.property.1 y, sub_zero,
      abs_of_nonneg h₀] using h

private noncomputable def maxVal (K : NonemptyCompacts ℝ) : ℝ := sSup (K : Set ℝ)

private theorem greatest_maxVal (K : NonemptyCompacts ℝ) : IsGreatest (K : Set ℝ) (maxVal K) :=
  ⟨K.isCompact.sSup_mem K.nonempty, fun _ hx ↦ le_csSup K.isCompact.bddAbove hx⟩

private theorem continuous_maxVal : Continuous maxVal := by
  rw [OrderTopology.continuous_iff]
  intro a
  constructor
  · convert NonemptyCompacts.isOpen_inter_nonempty_of_isOpen (isOpen_Ioi (a := a)) using 1
    ext K
    change a < maxVal K ↔ ∃ x, x ∈ K ∧ a < x
    exact ⟨fun h ↦ ⟨_, (greatest_maxVal K).1, h⟩, fun ⟨_, hx, h⟩ ↦
      h.trans_le ((greatest_maxVal K).2 hx)⟩
  · convert NonemptyCompacts.isOpen_subsets_of_isOpen (isOpen_Iio (a := a)) using 1
    ext K
    change maxVal K < a ↔ ∀ ⦃x⦄, x ∈ K → x < a
    exact ⟨fun h _ hx ↦ ((greatest_maxVal K).2 hx).trans_lt h, fun h ↦ h (greatest_maxVal K).1⟩

/-- The largest value of a metric kernel on a nonempty compact square. -/
noncomputable def kernelDiam (d : MetricKernel X) (K : NonemptyCompacts X) : ℝ :=
  sSup (((K ×ˢ K).map d.val d.val.continuous : NonemptyCompacts ℝ) : Set ℝ)

omit [CompactSpace X] in
/-- A compact set contains a pair at maximum kernel distance. -/
theorem kernelDiam_attained (d : MetricKernel X) (K : NonemptyCompacts X) :
    ∃ x ∈ K, ∃ y ∈ K, d.val (x, y) = kernelDiam d K := by
  obtain ⟨⟨x, y⟩, ⟨hx, hy⟩, he⟩ := (greatest_maxVal ((K ×ˢ K).map d.val d.val.continuous)).1
  exact ⟨x, hx, y, hy, he⟩

omit [CompactSpace X] in
/-- Every distance between two points of a compactum is at most its kernel diameter. -/
theorem le_kernelDiam (d : MetricKernel X) (K : NonemptyCompacts X) {x y : X}
    (hx : x ∈ K) (hy : y ∈ K) : d.val (x, y) ≤ kernelDiam d K :=
  (greatest_maxVal ((K ×ˢ K).map d.val d.val.continuous)).2 ⟨(x, y), ⟨hx, hy⟩, rfl⟩

/-- Diameter is jointly continuous in the uniform metric on kernels and the Vietoris topology. -/
theorem continuous_kernelDiam :
    Continuous (fun p : MetricKernel X × NonemptyCompacts X ↦ kernelDiam p.1 p.2) := by
  apply continuous_maxVal.comp
  apply Continuous.nonemptyCompacts_map' (NonemptyCompacts.continuous_prod.comp
    (continuous_snd.prodMk continuous_snd))
  exact continuous_eval.comp ((continuous_subtypeVal.comp (continuous_fst.comp continuous_fst))
    |>.prodMk continuous_snd)

end TopologyByExample.OpenProblems.Solutions.TbeOp0932
