/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSecants
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas

/-!
# Finite charts and secant estimates

Choose from finitely many charts at the points of a compact metric space.
Every reference chart has a neighbourhood on which the finitely many
relevant changes of coordinates satisfy a common secant estimate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Filter Topology

namespace TopologyByExample.FixedPointIndex

variable {X E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The changes between the given charts are strictly differentiable on their domains. -/
@[expose] def StrictAtlas [TopologicalSpace X] (e : X → OpenPartialHomeomorph X E) : Prop :=
  (∀ x, x ∈ (e x).source) ∧ ∀ i j x, x ∈ (e i).source → x ∈ (e j).source →
    ∃ A : E →L[ℝ] E, HasStrictFDerivAt (e j ∘ (e i).symm) A (e i x)

variable [MetricSpace X] [CompactSpace X] {e : X → OpenPartialHomeomorph X E}

/-- Choose directions in finitely many charts, with a uniform two-point estimate locally. -/
theorem StrictAtlas.local_estimates (h : StrictAtlas e) :
    ∃ k : X → X, (∀ b, b ∈ (e (k b)).source) ∧
      ∀ x, ∃ U ∈ 𝓝 x, U ⊆ (e x).source ∧ ∀ b ∈ U, U ⊆ (e (k b)).source ∧
        ∃ A : E →L[ℝ] E, ∀ y ∈ U, ∀ z ∈ U,
          ‖e x z - e x y - A (e (k b) z - e (k b) y)‖ ≤ ‖e x z - e x y‖ / 8 := by
  classical
  choose r hr hs using fun x ↦ nhds_basis_closedBall.mem_iff.mp
    ((e x).open_source.mem_nhds (h.1 x))
  obtain ⟨s, hcov⟩ := isCompact_univ.elim_finite_subcover (fun x ↦ ball x (r x))
    (fun _ ↦ isOpen_ball) (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_ball_self (hr x)⟩)
  have hball (b : X) : ∃ i : s, b ∈ closedBall i.val (r i.val) := by
    obtain ⟨i, hi, hb⟩ := mem_iUnion₂.mp (hcov (mem_univ b))
    exact ⟨⟨i, hi⟩, ball_subset_closedBall hb⟩
  choose k hk using hball
  refine ⟨fun b ↦ (k b).val, fun b ↦ hs _ (hk b), fun x ↦ ?_⟩
  have hi (i : s) : ∃ V ∈ 𝓝 x, ∀ b ∈ V, b ∈ closedBall i.val (r i.val) →
      V ⊆ (e i.val).source ∧ ∃ A : E →L[ℝ] E, ∀ y ∈ V, ∀ z ∈ V,
        ‖e x z - e x y - A (e i.val z - e i.val y)‖ ≤ ‖e x z - e x y‖ / 8 := by
    by_cases hx : x ∈ closedBall i.val (r i.val)
    · have hx' := hs _ hx
      obtain ⟨A, ha⟩ := h.2 i.val x x hx' (h.1 x)
      obtain ⟨B, hb⟩ := h.2 x i.val x (h.1 x) hx'
      obtain ⟨V, hV, hv⟩ := secant_bound _ _ hx' (h.1 x) ha hb
      refine ⟨V ∩ (e i.val).source, inter_mem hV ((e i.val).open_source.mem_nhds hx'),
        fun _ _ _ ↦ ⟨inter_subset_right, A, fun y hy z hz ↦ hv y hy.1 z hz.1⟩⟩
    · exact ⟨_, isClosed_closedBall.isOpen_compl.mem_nhds hx, fun _ h₁ h₂ ↦ (h₁ h₂).elim⟩
  choose V hV hv using hi
  refine ⟨(e x).source ∩ ⋂ i, V i,
    inter_mem ((e x).open_source.mem_nhds (h.1 x)) (iInter_mem.mpr hV),
    inter_subset_left, fun b hb ↦ ?_⟩
  have hsub : (e x).source ∩ ⋂ i, V i ⊆ V (k b) :=
    inter_subset_right.trans (iInter_subset _ _)
  obtain ⟨hv', A, ha⟩ := hv (k b) b (hsub hb) (hk b)
  exact ⟨hsub.trans hv', A, fun y hy z hz ↦ ha y (hsub hy) z (hsub hz)⟩

end TopologyByExample.FixedPointIndex
