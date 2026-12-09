/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpFiniteImage.FiniteCoordinates
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.ContinuousMap.Compact

/-!
# The pointwise function space on a one-point compactification of a discrete space

A function on the discrete part extends continuously with value zero at infinity exactly
when, for each positive threshold, only finitely many coordinates exceed it in absolute
value. Record a sequence of bounds on the numbers of such coordinates. For a fixed bound
the condition is closed in a compact cube. All continuous functions are recovered by
rescaling and adding their value at infinity.

This file was written by Codex (OpenAI's GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace Set Filter Function
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Solutions.OnePointLindelofSigma

open FiniteCoordinates

private abbrev K (D : Type) := D → Icc (-1 : ℝ) 1
private abbrev M := (ℕ → ℕ) × ℝ × ℝ
private def threshold (k : ℕ) : ℝ := 1 / (k + 1)
private def large {D : Type} (k : ℕ) (h : K D) (d : D) : Prop := threshold k < |(h d : ℝ)|

private def F (D : Type) : Set (K D × M) := {p | ∀ k, p.1 ∈ atMost D (large k) (p.2.1 k)}

private theorem closed (D : Type) : IsClosed (F D) := by
  have key (k n : ℕ) : IsClosed (atMost D (large k) n) :=
    isClosed_atMost D _ (fun d => isOpen_lt continuous_const
      ((continuous_subtypeVal.comp (continuous_apply d)).abs)) n
  have h (k n : ℕ) : IsClosed {p : K D × M | p.2.1 k ≠ n} := by
    have hc : Continuous (fun p : K D × M => p.2.1 k) := by fun_prop
    exact (isClosed_discrete ({j : ℕ | j ≠ n})).preimage hc
  have heq : F D = ⋂ k : ℕ, ⋂ n : ℕ, {p : K D × M | p.2.1 k ≠ n} ∪
      Prod.fst ⁻¹' atMost D (large k) n := by
    ext p
    simp only [F, mem_ofPred_eq, mem_iInter, mem_union, mem_preimage]
    exact ⟨fun h k n => or_iff_not_imp_left.mpr (fun hh => (not_not.mp hh) ▸ h k),
      fun h k => (h k _).resolve_left (not_not.mpr rfl)⟩
  rw [heq]
  exact isClosed_iInter fun k => isClosed_iInter fun n => (h k n).union ((key k n).preimage
    continuous_fst)

private theorem tends {D : Type} {p : K D × M} (hp : p ∈ F D) :
    Tendsto (fun d => (p.1 d : ℝ)) cofinite (𝓝 0) := by
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
  have hfin := finite_of_mem_atMost D (hp k)
  filter_upwards [hfin.compl_mem_cofinite] with d hd
  have hle : |(p.1 d : ℝ)| ≤ threshold k := le_of_not_gt hd
  simpa only [Real.dist_eq, sub_zero] using hle.trans_lt hk

private def convertPoint {D : Type} [TopologicalSpace D] [DiscreteTopology D]
    (p : F D) : CpSpace (OnePoint D) := by
  let f : C(OnePoint D, ℝ) := OnePoint.continuousMapMkDiscrete (fun d => (p.val.1 d : ℝ)) 0
    (tends p.property)
  exact ⟨fun x => p.val.2.2.1 * f x + p.val.2.2.2,
    (continuous_const.mul f.continuous).add continuous_const⟩

private theorem cont {D : Type} [TopologicalSpace D] [DiscreteTopology D] :
    Continuous (convertPoint (D := D)) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro x
  induction x using OnePoint.rec with
  | infty =>
    change Continuous (fun p : F D => p.val.2.2.1 * 0 + p.val.2.2.2)
    fun_prop
  | coe d =>
    change Continuous (fun p : F D => p.val.2.2.1 * (p.val.1 d : ℝ) + p.val.2.2.2)
    fun_prop

private theorem onto {D : Type} [TopologicalSpace D] [DiscreteTopology D] :
    Surjective (convertPoint (D := D)) := by
  intro g
  let v : C(OnePoint D, ℝ) := ⟨fun x => g.val x - g.val ∞, g.property.sub continuous_const⟩
  let s : ℝ := ‖v‖ + 1
  have hs : 0 < s := by dsimp [s]; positivity
  have bound (d : D) : v d / s ∈ Icc (-1 : ℝ) 1 := by
    have h := v.norm_coe_le_norm (d : OnePoint D)
    rw [Real.norm_eq_abs, abs_le] at h
    exact ⟨(le_div_iff₀ hs).mpr (by dsimp [s]; linarith),
      (div_le_iff₀ hs).mpr (by dsimp [s]; linarith)⟩
  let h : K D := fun d => ⟨_, bound d⟩
  have hlim : Tendsto (fun d : D => (h d : ℝ)) cofinite (𝓝 0) := by
    have ht := ((OnePoint.continuous_iff_from_discrete v).mp v.continuous).div_const s
    simpa [h, v] using ht
  have finite (k : ℕ) : {i | large k h i}.Finite := by
    have hk : 0 < threshold k := by unfold threshold; positivity
    have hh := (Metric.tendsto_nhds.mp hlim) _ hk
    rw [Filter.eventually_cofinite] at hh
    exact hh.subset fun i hi hn => by
      change threshold k < |(h i : ℝ)| at hi
      exact hi.not_gt (by simpa [Real.dist_eq] using hn)
  choose b hb using fun k => mem_atMost_of_finite D (P := large k) (z := h) (finite k)
  let p : F D := ⟨(h, b, s, g.val ∞), hb⟩
  refine ⟨p, Subtype.ext (funext fun x => ?_)⟩
  induction x using OnePoint.rec with
  | infty => change s * 0 + g.val ∞ = g.val ∞; ring
  | coe d =>
    change s * ((g.val d - g.val ∞) / s) + g.val ∞ = g.val d
    field_simp
    ring

/-- The pointwise real-valued function space on a discrete one-point compactification
is a Lindelöf Σ-space. -/
theorem lindelofSigma_cp_onePoint (D : Type) [TopologicalSpace D] [DiscreteTopology D] :
    IsLindelofSigmaSpace (CpSpace (OnePoint D)) :=
  ⟨(inferInstance : T35Space {f : OnePoint D → ℝ // Continuous f}), K D, M, inferInstance,
    inferInstance, F D, convertPoint, inferInstance, inferInstance, inferInstance, inferInstance,
    closed D, cont, onto⟩

end TopologyByExample.OpenProblems.Solutions.OnePointLindelofSigma
