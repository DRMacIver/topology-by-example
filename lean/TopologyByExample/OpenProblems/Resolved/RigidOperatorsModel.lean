/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RigidOperatorsBlocks
public import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.UniformSpace.Pi
import Mathlib.Topology.UniformSpace.HeineCantor

/-!
# Compactifying two columns with asymptotic identifications

As in Koszmider (Studia Math. 212, 2012), bounded sequences of rows are admitted
when their oscillations on prescribed pairs tend uniformly to zero. We compactify
by simultaneous evaluation, using the uniformity argument from SlowRay.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open scoped Uniformity

namespace TopologyByExample.OpenProblems.Resolved.Koszmider

/-- A row of continuous functions. -/
abbrev Row (D : Type) [TopologicalSpace D] := C(D, ℝ) × C(D, ℝ)

variable {D I : Type} [TopologicalSpace D] [CompactSpace D]

/-- Evaluation on one of the two cells. -/
def atCell (x : Bool × D) : Row D →L[ℝ] ℝ :=
  (ContinuousMap.evalCLM ℝ x.2).comp
    (if x.1 then ContinuousLinearMap.snd ℝ _ _ else ContinuousLinearMap.fst ℝ _ _)

/-- Evaluation does not increase the norm. -/
theorem cell_le (x : Bool × D) (y : Row D) : |atCell x y| ≤ ‖y‖ := by
  rw [← Real.norm_eq_abs]
  rcases x with ⟨_ | _, a⟩
  · exact (y.1.norm_coe_le_norm a).trans (norm_fst_le y)
  · exact (y.2.norm_coe_le_norm a).trans (norm_snd_le y)

/-- The compact model of all bounded sequences whose prescribed differences are null. -/
theorem model (l r : I → Bool × D) :
    ∃ (H : Type) (_ : TopologicalSpace H) (_ : CompactSpace H) (_ : T2Space H)
      (p : Rows C(H, ℝ) (Row D) I),
      ∀ i y, p.gap i y = atCell (l i) y - atCell (r i) y := by
  let gap (i : I) := (atCell (l i) - atCell (r i)).toLinearMap
  let B := {z : ℝ × (ℕ → Row D) // (∀ n, ‖z.2 n‖ ≤ z.1) ∧
    ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, ∀ i, |gap i (z.2 n)| < ε}
  let Y := ∀ z : B, Icc (-z.val.1) z.val.1
  let e (u : ℕ × Bool × D) : Y := fun z ↦ ⟨atCell u.2 (z.val.2 u.1),
    abs_le.mp ((cell_le _ _).trans (z.property.1 _))⟩
  let H := ↥(closure (range e))
  have : CompactSpace H := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  let d (u : ℕ × Bool × D) : H := ⟨e u, subset_closure (mem_range_self u)⟩
  have hd : DenseRange d := by
    intro x
    rw [closure_subtype, ← range_comp]
    exact x.property
  let cell (n : ℕ) (b : Bool) : C(D, H) :=
    ⟨fun x ↦ d (n, b, x), continuous_induced_rng.mpr (continuous_pi fun z ↦
      continuous_induced_rng.mpr (by
        cases b
        · exact (z.val.2 n).1.continuous
        · exact (z.val.2 n).2.continuous))⟩
  let row (n : ℕ) := (ContinuousMap.compCLM ℝ ℝ (cell n false)).prod
    (ContinuousMap.compCLM ℝ ℝ (cell n true))
  have eval (x : C(H, ℝ)) (n : ℕ) (u : Bool × D) :
      atCell u (row n x) = x (d (n, u)) := by rcases u with ⟨_ | _, a⟩ <;> rfl
  have eq (x : C(H, ℝ)) (n : ℕ) (i : I) :
      gap i (row n x) = x (d (n, l i)) - x (d (n, r i)) :=
    congrArg₂ (· - ·) (eval x n _) (eval x n _)
  have hnull (x : C(H, ℝ)) (ε : ℝ) (hε : 0 < ε) :
      ∀ᶠ n in atTop, ∀ i, |gap i (row n x)| < ε := by
    by_contra h
    obtain ⟨s, hs, he⟩ := extraction_of_frequently_atTop (not_eventually.mp h)
    push Not at he
    choose i hi using he
    have ht : Tendsto (fun j ↦ (d (s j, l (i j)), d (s j, r (i j)))) atTop (𝓤 H) := by
      rw [uniformity_subtype, tendsto_comap_iff, Pi.uniformity, tendsto_iInf]
      intro z
      rw [tendsto_comap_iff, Metric.uniformity_basis_dist.tendsto_right_iff]
      intro δ hδ
      filter_upwards [hs.tendsto_atTop.eventually (z.property.2 δ hδ)] with j hj
      change dist (e (s j, l (i j)) z) (e (s j, r (i j)) z) < δ
      rw [Subtype.dist_eq, Real.dist_eq]
      exact hj (i j)
    have h' := (show Tendsto _ _ _ from
      CompactSpace.uniformContinuous_of_continuous x.continuous).comp ht
    rw [Metric.uniformity_basis_dist.tendsto_right_iff] at h'
    obtain ⟨j, hj⟩ := (h' ε hε).exists
    apply (hi j).not_gt
    rw [eq, ← Real.dist_eq]
    exact hj
  refine ⟨H, inferInstance, inferInstance, inferInstance,
    ⟨row, gap, ?_, ?_, hnull, ?_⟩, fun _ _ ↦ rfl⟩
  · intro x C hC h
    apply (ContinuousMap.norm_le _ hC).mpr
    intro a
    refine hd.induction_on (p := fun y ↦ ‖x y‖ ≤ C) a
      (isClosed_le x.continuous.norm continuous_const) fun u ↦ ?_
    rw [Real.norm_eq_abs, ← eval x u.1 u.2]
    exact (cell_le _ _).trans (h u.1)
  · intro n x
    rw [Prod.norm_def]
    exact max_le ((ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun _ ↦ x.norm_coe_le_norm _)
      ((ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun _ ↦ x.norm_coe_le_norm _)
  · rintro x ⟨C, hC⟩ hx
    let z : B := ⟨(C, x), hC, hx⟩
    exact ⟨⟨fun a ↦ (a.val z).val, continuous_subtypeVal.comp
      ((continuous_apply z).comp continuous_subtypeVal)⟩, fun _ ↦ rfl⟩

/-- A family of branch tests and their colors. -/
structure Marking (D A : Type) where
  /-- The common limit. -/
  base : D
  /-- A branch point. -/
  pt : A → D
  /-- A selected column, or both columns in the diagonal test. -/
  color : A → Option Bool

namespace Marking

omit [CompactSpace D]

variable {A : Type} (m : Marking D A)

/-- First endpoint of each test. -/
def left : Option A → Bool × D
  | none => (false, m.base)
  | some a => ((m.color a).getD false, m.pt a)

/-- Second endpoint of each test. -/
def right : Option A → Bool × D
  | none => (true, m.base)
  | some a => match m.color a with
    | none => (true, m.pt a)
    | some b => (b, m.base)

/-- The branch evaluation centered at the common limit. -/
def q (a : A) : C(D, ℝ) →L[ℝ] ℝ :=
  ContinuousMap.evalCLM ℝ (m.pt a) - ContinuousMap.evalCLM ℝ m.base

/-- The test for a single row. -/
def diff (i : Option A) : Row D →ₗ[ℝ] ℝ :=
  (atCell (m.left i) - atCell (m.right i)).toLinearMap

/-- Difference at the two base points. -/
theorem diff_none (x : Row D) : m.diff none x = x.1 m.base - x.2 m.base := rfl

/-- Test on the first column. -/
theorem diff_left {a : A} (h : m.color a = some false) (x : Row D) :
    m.diff (some a) x = m.q a x.1 := by
  simp only [diff, left, right, h]
  rfl

/-- Test on the second column. -/
theorem diff_right {a : A} (h : m.color a = some true) (x : Row D) :
    m.diff (some a) x = m.q a x.2 := by
  simp only [diff, left, right, h]
  rfl

/-- Test across columns. -/
theorem diff_diag {a : A} (h : m.color a = none) (x : Row D) :
    m.diff (some a) x = x.1 (m.pt a) - x.2 (m.pt a) := by
  simp only [diff, left, right, h]
  rfl

end Marking

end TopologyByExample.OpenProblems.Resolved.Koszmider
