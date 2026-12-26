/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.TkachukCpVol4
import Mathlib.SetTheory.Cardinal.Finsupp
import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Monolithic uniformly dense subspaces from marked approximants

Adjoin a clopen copy of the one-point compactification of a large discrete
space to an uncountable discrete space. Approximate functions on the compact
summand by functions constant off a finite set. Each approximant receives its
own coordinate at which it differs from the constant. Consequently one can
recover countably many candidates for points in the closure of a countable
set by looking at the union of its supports.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

noncomputable section

open Set Topology Filter Cardinal
open scoped OnePoint Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CpMarkedApproximants

open TkachukCpOpenProblems

/-- The discrete summand. -/
abbrev A := WithDiscreteTopology ℝ

/-- The set of marker positions, with the discrete topology. -/
abbrev D := WithDiscreteTopology (A → ℝ)

/-- The example domain. -/
abbrev X := A ⊕ _root_.OnePoint D

private abbrev P := (A → ℝ) × (D →₀ ℝ) × ℝ × ℕ

private theorem enough : #P ≤ #D := by
  have h : #(A → ℝ) = #D := (mk_congr (WithTopology.equiv (A → ℝ) ⊥)).symm
  have hr : #ℝ ≤ #D := by
    rw [← h]
    exact mk_le_of_injective (f := fun t : ℝ ↦ fun _ : A ↦ t)
      fun _ _ he ↦ congrFun he ((WithTopology.equiv ℝ ⊥).symm 0)
  have ha := aleph0_le_mk ℝ
  have hd := ha.trans hr
  have : Nonempty D := ⟨(WithTopology.equiv (A → ℝ) ⊥).symm (fun _ ↦ 0)⟩
  have hf : #(D →₀ ℝ) = #D := (mk_finsupp_of_infinite' D ℝ).trans (max_eq_left hr)
  unfold P
  rw [mk_prod, mk_prod, mk_prod]
  simp only [lift_uzero, h, hf, mk_nat]
  rw [mul_eq_max ha le_rfl, max_eq_left ha, mul_eq_max hd ha, max_eq_left hr,
    mul_eq_max hd hd, max_self]

private def mark : P ↪ D := ((le_def _ _).mp enough).some

private def step (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)

private theorem step_pos (n : ℕ) : 0 < step n := Nat.one_div_pos_of_nat

private def adjust (p : P) : D →₀ ℝ :=
  if p.2.1 (mark p) = 0 then p.2.1.update (mark p) (step p.2.2.2) else p.2.1

private theorem adjust_ne (p : P) : adjust p (mark p) ≠ 0 := by
  unfold adjust
  split_ifs with h
  · classical
    rw [Finsupp.update_apply, ite_eq_left rfl]
    exact (step_pos p.2.2.2).ne'
  · exact h

private theorem adjust_close (p : P) (d : D) :
    |adjust p d - p.2.1 d| ≤ step p.2.2.2 := by
  classical
  have hs := step_pos p.2.2.2
  unfold adjust
  split_ifs with h
  · rw [Finsupp.update_apply]
    split_ifs with he
    · rw [he, h, sub_zero, abs_of_pos hs]
    · simpa using hs.le
  · simpa using hs.le

private def generated (p : P) : CpSpace X := by
  let t := p.2.2.1
  have ht : Tendsto (fun d ↦ t + adjust p d) cofinite (𝓝 t) := by
    apply tendsto_const_nhds.congr'
    filter_upwards [(adjust p).support.eventually_cofinite_notMem] with d hd
    rw [Finsupp.notMem_support_iff.mp hd, add_zero]
  let g := _root_.OnePoint.continuousMapMkDiscrete _ _ ht
  exact ⟨Sum.elim p.1 g, continuous_of_discreteTopology.sumElim g.continuous⟩

/-- The uniformly dense subspace. -/
def Y : Set (CpSpace X) := range generated

private theorem trunc (f : CpSpace X) (n : ℕ) :
    ∃ u : D →₀ ℝ, ∀ d : D, |f.val (.inr ∞) + u d - f.val (.inr d)| < step n := by
  classical
  have ht := (_root_.OnePoint.continuous_iff_from_discrete
    (fun t : _root_.OnePoint D ↦ f.val (.inr t))).mp (f.property.comp continuous_inr)
  have he := eventually_cofinite.mp (Metric.tendsto_nhds.mp ht (step n) (step_pos n))
  let F := he.toFinset
  let u : D →₀ ℝ := Finsupp.onFinset F
    (fun d ↦ if d ∈ F then f.val (.inr d) - f.val (.inr ∞) else 0)
    (by intro d hd; by_contra h; simp [h] at hd)
  refine ⟨u, fun d ↦ ?_⟩
  by_cases hd : d ∈ F
  · simp [u, hd, step_pos]
  · have hh : dist (f.val (.inr d)) (f.val (.inr ∞)) < step n := by
      by_contra hh
      exact hd (he.mem_toFinset.mpr hh)
    simpa [u, hd, Real.dist_eq, abs_sub_comm] using hh

/-- The perturbation and finite truncation together cost at most twice the
chosen step. -/
theorem uniform : IsUniformlyDenseInCp Y := by
  intro f
  choose u hu using trunc f
  let p (n : ℕ) : P := (fun a ↦ f.val (.inl a), u n, f.val (.inr ∞), n)
  refine ⟨fun n ↦ generated (p n), fun n ↦ mem_range_self _, fun ε hε ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually_lt_const
      (show 0 < ε / 2 by positivity))
  refine ⟨N, fun n hn x ↦ ?_⟩
  cases x with
  | inl a =>
    change |f.val (.inl a) - f.val (.inl a)| < ε
    simpa using hε
  | inr x =>
    induction x using _root_.OnePoint.rec with
    | infty =>
      change |f.val (.inr ∞) - f.val (.inr ∞)| < ε
      simpa using hε
    | coe d =>
      have hs : step n < ε / 2 := hN n hn
      have h₁ : |adjust (p n) d - u n d| ≤ step n := adjust_close (p n) d
      have h₂ := hu n d
      change |f.val (.inr ∞) + adjust (p n) d - f.val (.inr d)| < ε
      rw [abs_le] at h₁
      rw [abs_lt] at h₂ ⊢
      constructor <;> linarith

private def pack : P → Y := rangeFactorization generated

private def support (y : Y) : Set D := {d | y.val.val (.inr d) ≠ y.val.val (.inr ∞)}

private theorem finite (y : Y) : (support y).Finite := by
  obtain ⟨p, rfl⟩ := (show Function.Surjective pack from rangeFactorization_surjective) y
  refine (adjust p).support.finite_toSet.subset fun d hd ↦ Finsupp.mem_support_iff.mpr ?_
  change (p.2.2.1 + adjust p d ≠ p.2.2.1) at hd
  exact fun h ↦ hd (by rw [h, add_zero])

private theorem open_support (d : D) : IsOpen {y : Y | d ∈ support y} := by
  have h : Continuous (fun y : Y ↦ y.val.val) :=
    (continuous_subtypeVal : Continuous (Subtype.val : CpSpace X → X → ℝ)).comp
      continuous_subtypeVal
  exact isOpen_ne_fun ((continuous_apply (Sum.inr d : X)).comp h)
    ((continuous_apply (Sum.inr ∞ : X)).comp h)

private def pool (B : Set Y) : Set Y :=
  pack '' (mark ⁻¹' (⋃ y ∈ B, support y))

private theorem pool_countable {B : Set Y} (h : B.Countable) : (pool B).Countable :=
  ((h.biUnion fun y _ ↦ (finite y).countable).preimage mark.injective).image _

private theorem closure_pool (B : Set Y) : closure B ⊆ pool B := by
  intro y hy
  obtain ⟨p, rfl⟩ := (show Function.Surjective pack from rangeFactorization_surjective) y
  have hm : mark p ∈ support (pack p) := by
    change p.2.2.1 + adjust p (mark p) ≠ p.2.2.1
    exact fun he ↦ adjust_ne p (by linarith)
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hy _ (open_support (mark p)) hm
  exact ⟨p, mem_iUnion₂.mpr ⟨y, hy', hy⟩, rfl⟩

/-- Every countable set in the chosen subspace has countable closure. -/
theorem monolithic : IsOmegaMonolithic Y := by
  intro B hB
  have : Countable (closure B) := ((pool_countable hB).mono (closure_pool B)).to_subtype
  exact ⟨range (fun x : closure B ↦ ({x} : Set (closure B))), countable_range _,
    fun U _ x hx ↦ ⟨_, mem_range_self x, rfl, singleton_subset_iff.mpr hx⟩⟩

/-- The pool of possible closure points respects inclusion and countable unions. -/
theorem monotone : TkachukCpVol4.IsMonotonicallyOmegaMonolithic Y := by
  let O := fun B : Set Y ↦ (fun x ↦ ({x} : Set Y)) '' pool B
  refine ⟨O, fun B hB ↦ ⟨(pool_countable hB).image _, fun x hx U _ hu ↦
    ⟨_, mem_image_of_mem _ (closure_pool B hx), rfl, singleton_subset_iff.mpr hu⟩⟩,
    fun B C _ _ h ↦ ?_, fun B _ _ ↦ ?_⟩
  · apply image_mono
    apply image_mono
    apply preimage_mono
    intro d hd
    obtain ⟨y, hy, hd⟩ := mem_iUnion₂.mp hd
    exact mem_iUnion₂.mpr ⟨y, h hy, hd⟩
  · have he : (⋃ y ∈ ⋃ n, B n, support y) = ⋃ n, ⋃ y ∈ B n, support y := by
      ext d
      simp only [mem_iUnion, exists_prop]
      grind
    unfold O pool
    rw [he, preimage_iUnion, image_iUnion, image_iUnion]

end TopologyByExample.OpenProblems.Resolved.CpMarkedApproximants
