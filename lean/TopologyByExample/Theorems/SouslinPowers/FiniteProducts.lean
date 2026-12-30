/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FunctionallyCountableMetric
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Functional countability of Lindelöf subspaces of finite products

Around each point choose a rectangle controlling a continuous
function and shrink it by one test function on each factor.
Lindelöfness reduces all tests to countably many. Each factor
contributes only countably many patterns of values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FunctionallyCountable

open Metric

variable {X : Type*} [TopologicalSpace X] {I : Type*} [Finite I]
variable {Y : I → Type*} [∀ i, TopologicalSpace (Y i)] [∀ i, CompletelyRegularSpace (Y i)]
variable {f : X → ∀ i, Y i}

omit [Finite I] in
/-- A neighbourhood induced from the product is controlled by
one continuous interval-valued test on each factor. -/
theorem factor_tests (hf : IsInducing f) {U : Set X} (ho : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ F : ∀ i, Y i → unitInterval, (∀ i, Continuous (F i)) ∧
      (∀ i, F i (f x i) = 0) ∧ ∀ y, (∀ i, F i (f y i) ≠ 1) → y ∈ U := by
  classical
  obtain ⟨W,hw,rfl⟩ := hf.isOpen_iff.mp ho
  obtain ⟨K,V,hv,hs⟩ := isOpen_pi_iff.mp hw (f x) hx
  let A (i) := if i ∈ K then V i else univ
  have ha (i) : IsOpen (A i) ∧ f x i ∈ A i := by
    by_cases h : i ∈ K
    · rw [show A i = V i from ite_eq_left h]
      exact hv i h
    rw [show A i = univ from ite_eq_right h]
    exact ⟨isOpen_univ,trivial⟩
  choose F hc hz he using fun i ↦
    CompletelyRegularSpace.completely_regular_isOpen _ _ (ha i).1 (ha i).2
  refine ⟨F,hc,hz,fun y hy ↦ hs fun i hi ↦ ?_⟩
  have hm : f y i ∈ A i := by_contra fun h ↦ hy i (he i h)
  rwa [show A i = V i from ite_eq_left hi] at hm

/-- Lindelöf subspaces of finite products of completely regular
functionally countable spaces are functionally countable. -/
theorem lindelof_induced [LindelofSpace X] (hf : IsInducing f)
    (hy : ∀ i, FunctionallyCountable (Y i)) : FunctionallyCountable X := by
  intro g hg
  rcases isEmpty_or_nonempty X with h | h
  · exact countable_range _
  let r (n : ℕ) := (1 / (n + 1 : ℝ)) / 2
  have hr (n) : 0 < r n := by unfold r; positivity
  choose F hc hz he using fun n x ↦ factor_tests hf
    (isOpen_ball.preimage hg) (show x ∈ g ⁻¹' ball (g x) (r n) from mem_ball_self (hr n))
  let W (n : ℕ) (x : X) := ⋂ i, {y | F n x i (f y i) ≠ 1}
  have hw (n x) : IsOpen (W n x) :=
    isOpen_iInter_of_finite fun i ↦ isOpen_ne_fun
      ((hc n x i).comp ((continuous_apply i).comp hf.continuous)) continuous_const
  choose b hb using fun n ↦
    isLindelof_univ.indexed_countable_subcover (W n) (hw n) fun x _ ↦
      mem_iUnion.mpr ⟨x,mem_iInter.mpr fun i ↦ (hz n x i).trans_ne zero_ne_one⟩
  let p (i) (y : Y i) (n k : ℕ) := F n (b n k) i y
  have hp (i) : Continuous (p i) :=
    continuous_pi fun n ↦ continuous_pi fun k ↦ hc _ _ _
  have hcount (i) := ((hy i).metric_image (hp i)).to_subtype
  let q (x : X) (i : I) := rangeFactorization (p i) (f x i)
  have heq (x y) (hxy : q x = q y) : g x = g y := by
    by_contra hn
    obtain ⟨n,hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hn)
    obtain ⟨k,hk⟩ := mem_iUnion.mp (hb n (mem_univ x))
    have h₁ := he n (b n k) x (mem_iInter.mp hk)
    have h₂ := he n (b n k) y fun i ↦ by
      have h' : F n (b n k) i (f x i) = F n (b n k) i (f y i) :=
        congrFun (congrFun (congrArg Subtype.val (congrFun hxy i)) n) k
      rw [← h']
      exact mem_iInter.mp hk i
    have hh := dist_triangle_right (g x) (g y) (g (b n k))
    exact hn.not_ge ((hh.trans_lt (add_lt_add (mem_ball.mp h₁) (mem_ball.mp h₂))).le.trans_eq
      (add_halves _))
  have := (to_countable (range q)).to_subtype
  refine (countable_range (fun z : range q ↦ g (rangeSplitting q z))).mono ?_
  rintro _ ⟨x,rfl⟩
  exact ⟨rangeFactorization q x,heq _ _ (apply_rangeSplitting q _)⟩

end TopologyByExample.FunctionallyCountable
