/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.DisjointCover
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Sections of open surjections onto compact zero-dimensional spaces

Use clopen refinements to construct continuous approximate choices of
points in the fibres, with summable successive changes. Their limit in
the complete metric on the continuous maps is an exact section.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.ConnectedUpper

variable {X M : Type*} [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X]

/-- If the set of base points at which a fixed choice is allowed is open,
a choice at every point can be made continuous on the whole compact space. -/
theorem continuous_choice [TopologicalSpace M] (R : X → M → Prop)
    (ho : ∀ y, IsOpen {x | R x y}) (h : ∀ x, ∃ y, R x y) :
    ∃ f : C(X, M), ∀ x, R x (f x) := by
  have hu : ⋃ y, {x | R x y} = univ := eq_univ_of_forall fun x ↦ mem_iUnion.mpr (h x)
  obtain ⟨n, W, hw, hc, hd⟩ :=
    (IsOpenCover.of_sets ho hu).exists_finite_nonempty_disjoint_clopen_cover
  choose y hy using fun j ↦ (hw j).2
  choose j hj using fun x ↦ mem_iUnion.mp (hc (mem_univ x))
  have hcon : Continuous (fun x ↦ y (j x)) := by
    apply continuous_iff_continuousAt.mpr
    intro x
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [(W (j x)).isOpen.mem_nhds (hj x)] with z hz
    exact congrArg y (by_contra fun hn ↦
      disjoint_left.mp (Clopens.coe_disjoint.mpr (hd hn)) hz (hj z))
  exact ⟨⟨_, hcon⟩, fun x ↦ hy _ (hj x)⟩

section Metric

variable [MetricSpace M] {p : M → X}

private def Approx (p : M → X) (r : ℝ) (f : C(X, M)) : Prop :=
  ∀ x, ∃ y, dist (f x) y < r ∧ p y = x

private theorem approximate (ho : IsOpenMap p) {r : ℝ} (hr : 0 < r)
    (V : X → Set M) (hv : ∀ y, IsOpen {x | y ∈ V x}) (he : ∀ x, ∃ y ∈ V x, p y = x) :
    ∃ f : C(X, M), Approx p r f ∧ ∀ x, f x ∈ V x := by
  let R (x : X) (y : M) := y ∈ V x ∧ x ∈ p '' Metric.ball y r
  have hro (y) : IsOpen {x | R x y} := (hv y).inter (ho _ Metric.isOpen_ball)
  have h (x) : ∃ y, R x y := by
    obtain ⟨y, hy, h⟩ := he x
    exact ⟨y, hy, y, Metric.mem_ball_self hr, h⟩
  obtain ⟨f, hf⟩ := continuous_choice R hro h
  refine ⟨f, fun x ↦ ?_, fun x ↦ (hf x).1⟩
  obtain ⟨y, hy, h⟩ := (hf x).2
  exact ⟨y, (dist_comm _ _).trans_lt (Metric.mem_ball.mp hy), h⟩

private theorem approximations (ho : IsOpenMap p) (hs : Surjective p)
    (r : ℕ → ℝ) (hr : ∀ n, 0 < r n) :
    ∃ f : ℕ → C(X, M), (∀ n, Approx p (r n) (f n)) ∧
      ∀ n, dist (f n) (f (n+1)) ≤ r n := by
  let B (n : ℕ) := {f : C(X, M) // Approx p (r n) f}
  obtain ⟨f, hf, -⟩ := approximate ho (hr 0) (fun _ ↦ univ) (fun _ ↦ isOpen_univ)
    (fun x ↦ (hs x).imp fun _ h ↦ ⟨mem_univ _, h⟩)
  have step (n) (g : B n) : ∃ v : B (n+1), dist g.val v.val ≤ r n := by
    let V := fun x ↦ {y | dist (g.val x) y < r n}
    obtain ⟨v, hv, hd⟩ := approximate ho (hr (n+1)) V
      (fun _ ↦ isOpen_lt (g.val.continuous.dist continuous_const) continuous_const) g.property
    exact ⟨⟨v, hv⟩, (ContinuousMap.dist_le (hr n).le).mpr fun x ↦ le_of_lt (hd x)⟩
  let seq : ∀ n, B n := Nat.rec ⟨f, hf⟩ (fun n g ↦ (step n g).choose)
  exact ⟨fun n ↦ (seq n).val, fun n ↦ (seq n).property,
    fun n ↦ (step n (seq n)).choose_spec⟩

/-- Metric form of the continuous section theorem. -/
theorem exists_section_metric [CompleteSpace M] [T2Space X] (hp : Continuous p)
    (ho : IsOpenMap p) (hs : Surjective p) :
    ∃ f : X → M, Continuous f ∧ RightInverse f p := by
  let r := fun n : ℕ ↦ (1 / 2 : ℝ) ^ n
  have hsum : Summable r := summable_geometric_two
  obtain ⟨f, hf, hd⟩ := approximations ho hs r (by intro n; unfold r; positivity)
  obtain ⟨g, hg⟩ := cauchySeq_tendsto_of_complete (cauchySeq_of_dist_le_of_summable r hd hsum)
  refine ⟨g, g.continuous, fun x ↦ ?_⟩
  choose y hy he using fun n ↦ hf n x
  have h1 : Tendsto (fun n ↦ f n x) atTop (𝓝 (g x)) :=
    ((continuous_eval_const x).tendsto _).comp hg
  have h2 : Tendsto y atTop (𝓝 (g x)) :=
    h1.congr_dist (squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ (hy n).le)
      hsum.tendsto_atTop_zero)
  exact tendsto_nhds_unique ((hp.tendsto _).comp h2)
    (tendsto_const_nhds.congr fun n ↦ (he n).symm)

end Metric

/-- An open continuous surjection from a completely metrizable space
onto a compact zero-dimensional Hausdorff space admits a continuous section. -/
theorem exists_section [TopologicalSpace M] [IsCompletelyMetrizableSpace M] [T2Space X]
    {p : M → X} (hp : Continuous p) (ho : IsOpenMap p) (hs : Surjective p) :
    ∃ f : X → M, Continuous f ∧ RightInverse f p := by
  let : MetricSpace M := completelyMetrizableMetric M
  have : CompleteSpace M := complete_completelyMetrizableMetric M
  exact exists_section_metric hp ho hs

end TopologyByExample.ConnectedUpper
