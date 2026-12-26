/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Analysis.Normed.Operator.NormedSpace
import Mathlib.Algebra.Order.BigOperators.Expect
import Mathlib.Data.Fintype.Pi
import Mathlib.Order.Filter.AtTopBot.Finset
import Mathlib.Tactic.Linarith
import TopologyByExample.Theorems.Banach.Ultralimit

/-!
# Rademacher systems on compact spaces

A system of continuous real coordinates in the unit ball that attains
every assignment of signs admits a positive mean under which they act
as independent symmetric signs. Choose one point per assignment and
take a limit of uniform averages over finite sets of coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped BigOperators

namespace TopologyByExample.BanachCK

variable {ι K : Type*} [TopologicalSpace K]

/-- The value of a function is determined by coordinates other than `i`. -/
def DependsOff (r : ι → C(K, ℝ)) (i : ι) (f : C(K, ℝ)) : Prop :=
  ∀ x y, (∀ j, j ≠ i → r j x = r j y) → f x = f y

/-- Continuous unit-ball coordinates acting as independent signs under
a positive normalized linear functional. No metrizability is required. -/
structure RademacherSystem (ι K : Type*) [TopologicalSpace K] [CompactSpace K] where
  /-- Coordinate functions. -/
  r : ι → C(K, ℝ)
  /-- All coordinates take values in the closed unit interval around zero. -/
  bound : ∀ i x, |r i x| ≤ 1
  /-- Positive mean on the continuous functions. -/
  mean : C(K, ℝ) →L[ℝ] ℝ
  /-- Positivity. -/
  pos : ∀ f, (∀ x, 0 ≤ f x) → 0 ≤ mean f
  /-- Normalization. -/
  one : mean 1 = 1
  /-- The squares of the coordinates act as one under the mean. -/
  mean_mul_twice : ∀ i f, mean (r i * (r i * f)) = mean f
  /-- The coordinates are centered independently of the others. -/
  centered : ∀ i f, DependsOff r i f → mean (r i * f) = 0

namespace RademacherSystem


private def word {s : Finset ι} (w : s → Bool) (i : ι) : Bool := by
  classical
  exact if h : i ∈ s then w ⟨i, h⟩ else false

private def flip {s : Finset ι} (i : ι) (w : s → Bool) (j : s) : Bool := by
  classical
  exact if j.val = i then !(w j) else w j

private lemma flip_bijective (s : Finset ι) (i : ι) :
    Function.Bijective (flip (s := s) i) := by
  apply Function.Involutive.bijective
  intro w
  funext j
  by_cases h : j.val = i <;> simp [flip, h]

private lemma word_flip_self {s : Finset ι} {i : ι} (h : i ∈ s) (w : s → Bool) :
    word (flip i w) i = !(word w i) := by
  simp [word, h, flip]

private lemma word_flip_ne {s : Finset ι} {i j : ι} (h : j ≠ i) (w : s → Bool) :
    word (flip i w) j = word w j := by
  by_cases hj : j ∈ s <;> simp [word, hj, flip, h]

open Classical in
private def avg (e : (ι → Bool) → K) (s : Finset ι) : C(K, ℝ) →ₗ[ℝ] ℝ where
  toFun f := 𝔼 w : s → Bool, f (e (word w))
  map_add' _ _ := Finset.expect_add_distrib _ _ _
  map_smul' a _ := (Finset.mul_expect _ _ a).symm

private lemma avg_bound [CompactSpace K] (e : (ι → Bool) → K) (s : Finset ι) (f : C(K, ℝ)) :
    |avg e s f| ≤ 1 * ‖f‖ := by
  classical
  rw [one_mul]
  exact (Finset.abs_expect_le _ _).trans (Finset.expect_le Finset.univ_nonempty
    fun w _ ↦ (Real.norm_eq_abs _).symm.trans_le (f.norm_coe_le_norm _))

variable (r : ι → C(K, ℝ)) (e : (ι → Bool) → K)
  (he : ∀ w i, r i (e w) = if w i then 1 else -1)

include he in
private lemma avg_centered (s : Finset ι) {i : ι} (hi : i ∈ s) (f : C(K, ℝ))
    (hf : DependsOff r i f) : avg e s (r i * f) = 0 := by
  classical
  let g (w : s → Bool) := r i (e (word w)) * f (e (word w))
  have h : (𝔼 w, g w) = 𝔼 w, -g w := by
    refine Fintype.expect_bijective _ (flip_bijective s i) _ _ fun w ↦ ?_
    have hfw : f (e (word (flip i w))) = f (e (word w)) := by
      apply hf
      intro j hj
      rw [he, he, word_flip_ne hj]
    dsimp [g]
    rw [hfw, he, he, word_flip_self hi]
    cases word w i <;> simp
  rw [Finset.expect_neg_distrib] at h
  change (𝔼 w, g w) = 0
  linarith

include he in
/-- A family of continuous unit-ball coordinates attaining every assignment
of signs yields a Rademacher system with those coordinates. -/
theorem exists_of_corners [CompactSpace K] (hr : ∀ i x, |r i x| ≤ 1) :
    ∃ R : RademacherSystem ι K, R.r = r := by
  classical
  let U := Ultrafilter.of (atTop : Filter (Finset ι))
  obtain ⟨m, -, hm⟩ := Banach.exists_ultralimit_of_bound U (avg e) (avg_bound e)
  refine ⟨⟨r, hr, m, ?_, ?_, ?_, ?_⟩, rfl⟩
  · intro f hf
    exact ge_of_tendsto (hm f) (Eventually.of_forall fun s ↦
      Finset.expect_nonneg fun w _ ↦ hf (e (word w)))
  · exact tendsto_nhds_unique_of_eventuallyEq (hm 1) tendsto_const_nhds
      (Eventually.of_forall fun s ↦ Fintype.expect_const (ι := s → Bool) (1 : ℝ))
  · intro i f
    refine tendsto_nhds_unique_of_eventuallyEq (hm _) (hm f) (Eventually.of_forall fun s ↦ ?_)
    refine Finset.expect_congr rfl fun w _ ↦ ?_
    change r i (e (word w)) * (r i (e (word w)) * f (e (word w))) = f (e (word w))
    rw [he]
    split <;> simp
  · intro i f hf
    refine tendsto_nhds_unique_of_eventuallyEq (hm _) tendsto_const_nhds ?_
    filter_upwards [(eventually_finset_mem_atTop i).filter_mono (Ultrafilter.of_le _)] with s hs
    exact avg_centered r e he s hs f hf

end RademacherSystem

end TopologyByExample.BanachCK
