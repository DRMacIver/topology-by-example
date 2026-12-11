/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import Mathlib.Topology.NatEmbedding
import Mathlib.Topology.Algebra.Monoid

/-!
# Resolution of TBE-OP-2318

This file was written by Claude (Anthropic's AI model) and extended with the sibling
corollary by Antigravity (Google's AI model), working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2318

/-- Core: an infinite Hausdorff pseudocompact space has a countable set admitting no continuous
extender `C*_p(A) → C_p(X)`. Stated positively: continuous extenders from all countable sets plus
pseudocompactness and T2 force finiteness. Linearity is not used. -/
theorem finite_of_continuousExtender (X : Type) [TopologicalSpace X] [T2Space X]
    (hpc : PseudocompactSpace X)
    (hext : ∀ A : Set X, A.Countable → ∃ φ : boundedCpSet A → CpSpace X, IsContinuousExtender φ) :
    Finite X := by
  by_contra hfin
  have : Infinite X := not_finite_iff_infinite.mp hfin
  obtain ⟨a, ha⟩ := exists_topology_isEmbedding_nat X
  have hinj : Injective a := ha.injective
  set A : Set X := range a with hA
  have : DiscreteTopology A := ha.toHomeomorph.symm.isEmbedding.discreteTopology
  obtain ⟨φ, hφc, hφe⟩ := hext A (countable_range a)
  -- the test functions
  let y : ℕ → boundedCpSet A := fun n =>
    ⟨⟨fun z => Set.indicator (a '' {k | n < k}) (fun _ => (1 : ℝ)) z.val,
        continuous_of_discreteTopology⟩, by
      refine ⟨1, fun z ↦ ?_⟩
      simp only [Set.indicator]
      split <;> norm_num⟩
  let y0 : boundedCpSet A := ⟨⟨fun _ => 0, continuous_const⟩, ⟨0, by simp⟩⟩
  have hy : ∀ n k, (y n).val.val ⟨a k, mem_range_self k⟩ = if n < k then 1 else 0 := by
    intro n k
    simp only [y, Set.indicator, hinj.mem_set_image, mem_ofPred_eq]
  let h : ℕ → X → ℝ := fun n x => (φ (y n)).val x - (φ y0).val x
  have hcont : ∀ n, Continuous (h n) := fun n => (φ (y n)).property.sub (φ y0).property
  have hval : ∀ n k, h n (a k) = if n < k then 1 else 0 := by
    intro n k
    have h1 := hφe (y n) ⟨a k, mem_range_self k⟩
    have h2 := hφe y0 ⟨a k, mem_range_self k⟩
    simp only [h, h1, h2, hy, y0, sub_zero]
  -- pointwise convergence to 0
  have htend : ∀ x, Tendsto (fun n => h n x) atTop (𝓝 0) := by
    intro x
    have hy_t : Tendsto y atTop (𝓝 y0) := by
      have hCp : IsInducing (fun g : CpSpace A => g.val) := ⟨rfl⟩
      have hbounded : IsInducing (Subtype.val : boundedCpSet A → CpSpace A) := ⟨rfl⟩
      have hind : IsInducing (fun g : boundedCpSet A => g.val.val) := hCp.comp hbounded
      rw [hind.tendsto_nhds_iff, tendsto_pi_nhds]
      rintro ⟨z, k, rfl⟩
      apply tendsto_atTop_of_eventually_const (i₀ := k)
      intro n hn
      have := hy n k
      exact this.trans (ite_eq_right (by omega))
    have h1 : Tendsto (fun n => φ (y n)) atTop (𝓝 (φ y0)) :=
      (hφc.tendsto y0).comp hy_t
    have h2 : Continuous fun g : CpSpace X => g.val x :=
      (continuous_apply x).comp (continuous_subtypeVal (p := fun f : X → ℝ => Continuous f))
    have h3 := (h2.tendsto (φ y0)).comp h1
    have := h3.sub_const ((φ y0).val x)
    simpa [h, Function.comp_def] using this
  -- bump functions
  let p : ℕ → X → ℝ := fun n x =>
    max 0 (2 / 3 - h n x) * ∏ k ∈ Finset.range n, max 0 (h k x - 5 / 6)
  have hpcont : ∀ n, Continuous (p n) := by
    intro n
    refine (continuous_const.max (continuous_const.sub (hcont n))).mul ?_
    exact continuous_finsetProd _ fun k _ => continuous_const.max ((hcont k).sub continuous_const)
  have hpan : ∀ n, p n (a n) = 2 / 3 * (1 / 6) ^ n := by
    intro n
    simp only [p, hval, lt_irrefl, ite_false]
    rw [Finset.prod_congr rfl (g := fun _ => (1 / 6 : ℝ))]
    · simp; norm_num
    · intro k hk
      rw [Finset.mem_range] at hk
      rw [ite_eq_left hk]; norm_num
  have hpam : ∀ n m, m ≠ n → p n (a m) = 0 := by
    intro n m hmn
    rcases lt_or_gt_of_ne hmn with hlt | hgt
    · simp only [p]
      apply mul_eq_zero_of_right
      apply Finset.prod_eq_zero (i := m) (Finset.mem_range.mpr hlt)
      rw [hval, ite_eq_right (lt_irrefl m)]; norm_num
    · simp only [p]
      apply mul_eq_zero_of_left
      rw [hval, ite_eq_left hgt]; norm_num
  have hqpos : ∀ n : ℕ, (0 : ℝ) < 2 / 3 * (1 / 6) ^ n := fun n => by positivity
  let g : ℕ → X → ℝ := fun n x => ((n : ℝ) / (2 / 3 * (1 / 6) ^ n)) * p n x
  have hgcont : ∀ n, Continuous (g n) := fun n => continuous_const.mul (hpcont n)
  -- local finiteness
  have hlf : LocallyFinite fun n => support (g n) := by
    intro x0
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      ((tendsto_order.1 (htend x0)).2 (1 / 2) (by norm_num))
    refine ⟨{x | h N x < 1 / 2}, ((hcont N).isOpen_preimage _ isOpen_Iio).mem_nhds (hN N le_rfl),
      ?_⟩
    apply (finite_Iic N).subset
    rintro n ⟨x, hxs, hxW⟩
    simp only [mem_Iic]
    by_contra hnN
    push Not at hnN
    apply hxs
    simp only [g, p]
    apply mul_eq_zero_of_right
    apply mul_eq_zero_of_right
    apply Finset.prod_eq_zero (i := N) (Finset.mem_range.mpr hnN)
    have : h N x < 1 / 2 := hxW
    apply max_eq_left
    linarith
  let F : C(X, ℝ) := ⟨fun x => ∑ᶠ n, g n x, continuous_finsum hgcont hlf⟩
  have hF : ∀ n, F (a n) = n := by
    intro n
    change ∑ᶠ m, g m (a n) = n
    rw [finsum_eq_single _ n]
    · simp only [g, hpan]
      field_simp [(hqpos n).ne']
    · intro m hm
      simp only [g, hpam m n (Ne.symm hm), mul_zero]
  obtain ⟨B, hB⟩ := (hpc.bddAbove_and_bddBelow_range F).1
  obtain ⟨n, hn⟩ := exists_nat_gt B
  have := hB (mem_range_self (a n))
  rw [hF] at this
  linarith

/-- Verified resolution of TBE-OP-2318. -/
public theorem proved : PseudocompactCountableLinearExtenderImpliesFinite := by
  intro X _ hT35 hpc hext
  have := hT35
  exact finite_of_continuousExtender X hpc fun A hA =>
    let ⟨φ, hφ⟩ := hext A hA
    ⟨φ, hφ.1⟩

/-- Resolution of TBE-OP-1900: the same proof without linearity shows that a pseudocompact
Tychonoff space whose countable subsets all admit continuous extenders is finite. -/
public theorem proved_continuousExtender :
    PseudocompactCountableContinuousExtenderImpliesFinite :=
  fun X _ _ hpc hext => finite_of_continuousExtender X hpc hext

end TopologyByExample.OpenProblems.Solutions.TbeOp2318
