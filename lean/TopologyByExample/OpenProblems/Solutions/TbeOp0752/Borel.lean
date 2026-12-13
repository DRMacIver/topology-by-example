/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0752.Matrix
public import Mathlib.MeasureTheory.Constructions.Polish.Basic

/-!
# Branches and the Borel matrix test

Following the almost disjoint family argument of Koszmider and Laustsen, we code the
finite prefixes of branches by natural numbers. Membership of any fixed number is Borel.
For a fixed matrix, diagonal convergence and uniform off-diagonal tails on a union of
two branches can each be tested by countably many conditions involving membership.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0752

open Set Filter Topology MeasureTheory

/-- Code of a finite prefix, including its length. -/
def prefixCode (x : ℕ → ℕ) (n : ℕ) : ℕ :=
  Encodable.encode (⟨n, fun i ↦ x i⟩ : Σ n : ℕ, Fin n → ℕ)

/-- A member of the almost disjoint family of all branches through the tree of
finite sequences of natural numbers. -/
def branch (x : ℕ → ℕ) : Set ℕ := range (prefixCode x)

/-- The prefix codes along one branch have distinct lengths. -/
theorem branch_infinite (x : ℕ → ℕ) : (branch x).Infinite := by
  refine infinite_range_of_injective (fun n m h ↦ ?_)
  exact congrArg Sigma.fst (Encodable.encode_injective h)

/-- The first differing digit bounds the lengths of common prefixes. -/
theorem branch_ad {x y : ℕ → ℕ} (hne : x ≠ y) : (branch x ∩ branch y).Finite := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
  refine ((finite_Iic i).image (prefixCode x)).subset ?_
  rintro k ⟨⟨n, rfl⟩, m, hm⟩
  have he : (⟨m, fun j ↦ y j⟩ : Σ n : ℕ, Fin n → ℕ) = ⟨n, fun j ↦ x j⟩ :=
    Encodable.encode_injective hm
  obtain ⟨rfl, hv⟩ := Sigma.mk.inj he
  refine ⟨m, mem_Iic.mpr (le_of_not_gt fun h ↦ hi ?_), rfl⟩
  exact (congrFun (eq_of_heq hv) ⟨i, h⟩).symm

private theorem continuous_prefixCode (n : ℕ) : Continuous fun x ↦ prefixCode x n := by
  let f : (Fin n → ℕ) → ℕ := fun v ↦ Encodable.encode (⟨n, v⟩ : Σ n : ℕ, Fin n → ℕ)
  have hc : Continuous f := continuous_of_discreteTopology
  exact hc.comp (continuous_pi (f := fun (x : ℕ → ℕ) (i : Fin n) ↦ x i)
    fun i ↦ continuous_apply i.val)

private theorem measurable_mem_branch (k : ℕ) : Measurable fun x ↦ k ∈ branch x := by
  refine Measurable.exists fun n ↦ measurableSet_setOfPred.mp ?_
  exact (isClosed_eq (continuous_prefixCode n) continuous_const).measurableSet

private theorem diag_iff (f : ℕ → ℝ) {D : Set ℕ} (hD : D.Infinite) :
    (∃ c, Tendsto f (atTop ⊓ 𝓟 D) (𝓝 c)) ↔
      ∀ m : ℕ, ∃ N : ℕ, ∀ k ∈ D, ∀ l ∈ D, N ≤ k → N ≤ l →
        dist (f k) (f l) < 1 / ((m : ℝ) + 1) := by
  have hn : NeBot (atTop ⊓ 𝓟 D) := by
    refine frequently_mem_iff_neBot.mp (frequently_atTop.mpr fun m ↦ ?_)
    obtain ⟨k, hk, hmk⟩ := hD.exists_gt m
    exact ⟨k, hmk.le, hk⟩
  constructor
  · rintro ⟨c, hc⟩ m
    obtain ⟨s, hs, ht⟩ := (Metric.cauchy_iff.mp hc.cauchy_map).2
      (1 / ((m : ℝ) + 1)) (by positivity)
    rw [mem_map, mem_inf_principal, mem_atTop_sets] at hs
    obtain ⟨N, hN⟩ := hs
    exact ⟨N, fun k hk l hl hnk hnl ↦ ht _ (hN k hnk hk) _ (hN l hnl hl)⟩
  · intro h
    apply CompleteSpace.complete
    refine Metric.cauchy_iff.mpr ⟨inferInstance, fun ε hε ↦ ?_⟩
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
    obtain ⟨N, hN⟩ := h m
    have hs : D ∩ Ici N ∈ atTop ⊓ 𝓟 D := by
      rw [mem_inf_principal, mem_atTop_sets]
      exact ⟨N, fun k hk hkd ↦ ⟨hkd, hk⟩⟩
    refine ⟨_, image_mem_map hs, ?_⟩
    rintro _ ⟨k, ⟨hk, hnk⟩, rfl⟩ _ ⟨l, ⟨hl, hnl⟩, rfl⟩
    exact (hN k hk l hl hnk hnl).trans hm

private theorem tails_iff (M : ℕ → ℕ → ℝ) (D : Set ℕ) :
    Tails M D D ↔ ∀ m : ℕ, ∃ N : ℕ, ∀ k ∈ D, ∀ s : Finset ℕ,
      (∀ n ∈ s, n ∈ D ∧ N ≤ n ∧ n ≠ k) → ∑ n ∈ s, |M k n| ≤ 1 / ((m : ℝ) + 1) := by
  constructor
  · exact fun h m ↦ h _ (by positivity)
  · intro h ε hε
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
    obtain ⟨N, hN⟩ := h m
    exact ⟨N, fun k hk s hs ↦ (hN k hk s hs).trans hm.le⟩

private theorem measurable_good {X : Type} [MeasurableSpace X] (M : ℕ → ℕ → ℝ)
    (D : X → Set ℕ) (hi : ∀ x, (D x).Infinite) (hd : ∀ k, Measurable fun x ↦ k ∈ D x) :
    Measurable fun x ↦ Good M (D x) := by
  simp only [Good, diag_iff _ (hi _), tails_iff]
  apply Measurable.and
  · refine Measurable.forall fun m ↦ Measurable.exists fun N ↦ Measurable.forall fun k ↦
      (hd k).imp (Measurable.forall fun l ↦ (hd l).imp ?_)
    exact measurable_const
  · refine Measurable.forall fun m ↦ Measurable.exists fun N ↦ Measurable.forall fun k ↦
      (hd k).imp (Measurable.forall fun s ↦ Measurable.imp ?_ measurable_const)
    exact Measurable.forall fun n ↦ measurable_const.imp ((hd n).and measurable_const)

/-- For each matrix, the pairs of branches on whose union it fails the matrix test
form a Borel relation. -/
theorem measurable_bad (M : ℕ → ℕ → ℝ) :
    MeasurableSet {p : (ℕ → ℕ) × (ℕ → ℕ) | ¬ Good M (branch p.1 ∪ branch p.2)} := by
  refine measurableSet_setOfPred.mpr (Measurable.not (measurable_good M _
    (fun p ↦ (branch_infinite p.1).mono subset_union_left) ?_))
  exact fun k ↦ ((measurable_mem_branch k).comp measurable_fst).or
    ((measurable_mem_branch k).comp measurable_snd)

end TopologyByExample.OpenProblems.Solutions.TbeOp0752
