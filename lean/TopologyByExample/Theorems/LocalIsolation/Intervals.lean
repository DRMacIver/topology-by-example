/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Coordinates
public import Mathlib.Topology.Connected.TotallyDisconnected
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Avoiding a totally disconnected subset of a line with a grid

A single translate makes every grid point miss the prescribed closed
set. Consequently the open cubes centred on the line between grid
points cover the set, with pairwise disjoint interiors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
private theorem dense_exterior {S : Set ℝ} (hd : IsTotallyDisconnected S) : Dense Sᶜ := by
  refine Metric.dense_iff.mpr fun x ε hε ↦ ?_
  by_contra h
  have hs : Icc x (x + ε / 2) ⊆ S := by
    intro y hy
    by_contra hy'
    refine h ⟨y, mem_ball.mpr ?_, hy'⟩
    rw [Real.dist_eq, abs_of_nonneg (sub_nonneg.mpr hy.1)]
    linarith [hy.2]
  have he := hd _ hs isPreconnected_Icc (left_mem_Icc.mpr (by linarith))
    (right_mem_Icc.mpr (by linarith))
  linarith

theorem open_intervals {S : Set ℝ} (hc : IsClosed S) (hd : IsTotallyDisconnected S)
    {r : ℝ} (hr : 0 < r) :
    ∃ c : ℤ → ℝ, (∀ i, c i - r ∉ S ∧ c i + r ∉ S) ∧
      (∀ i j, i < j → c i + r ≤ c j - r) ∧ ∀ x ∈ S, ∃ i, |x - c i| < r := by
  let U (i : ℤ) := (fun t : ℝ ↦ t + 2 * r * i) ⁻¹' Sᶜ
  have ho (i) : IsOpen (U i) := hc.isOpen_compl.preimage (continuous_id.add continuous_const)
  have hD (i) : Dense (U i) := (dense_exterior hd).preimage (Homeomorph.addRight _).isOpenMap
  obtain ⟨a, ha⟩ := (dense_iInter_of_isOpen ho hD).nonempty
  have hw (i : ℤ) : a + 2 * r * i ∉ S := mem_iInter.mp ha i
  let c (i : ℤ) := a + 2 * r * i + r
  refine ⟨c, fun i ↦ ⟨by simpa only [c, add_sub_cancel_right] using hw i, ?_⟩,
    fun i j hij ↦ ?_, fun x hx ↦ ?_⟩
  · rw [show c i + r = a + 2 * r * ((i + 1 : ℤ) : ℝ) by unfold c; push_cast; ring]
    exact hw _
  · have h : (i : ℝ) + 1 ≤ j := by exact_mod_cast Int.add_one_le_of_lt hij
    unfold c
    linarith [mul_le_mul_of_nonneg_left h hr.le]
  · let i := ⌊(x - a) / (2 * r)⌋
    have hp : 0 < 2 * r := by positivity
    have h₁ : (i : ℝ) * (2 * r) ≤ x - a := (le_div_iff₀ hp).mp (Int.floor_le _)
    have h₂ : x - a < ((i : ℝ) + 1) * (2 * r) := (div_lt_iff₀ hp).mp (Int.lt_floor_add_one _)
    have h₃ : a + 2 * r * i < x :=
      lt_of_le_of_ne (by linarith) fun he ↦ hw i (he.symm ▸ hx)
    exact ⟨i, abs_lt.mpr (by unfold c; constructor <;> linarith)⟩

variable {m : ℕ}

theorem height_distance (a b : ℝ) : dist ((0, a) : E m) (0, b) = |a - b| := by
  rw [Prod.dist_eq, dist_self, max_eq_right dist_nonneg, Real.dist_eq]

/-- Open disjoint cubes covering the compactum, with their entire
boundaries disjoint from it. -/
theorem vertical_grid {K : Set (E m)} (hc : IsCompact K) (hd : IsTotallyDisconnected K)
    (ha : ∀ x ∈ K, x.1 = 0) {r : ℝ} (hr : 0 < r) :
    ∃ (s : Finset ℤ) (c : ℤ → E m), K ⊆ ⋃ i ∈ s, ball (c i) r ∧
      (∀ i ∈ s, (K ∩ ball (c i) r).Nonempty) ∧
      (∀ i, (c i).1 = 0) ∧
      (∀ i, ∀ x ∈ K, x ∈ closedBall (c i) r → x ∈ ball (c i) r) ∧
      Pairwise (fun i j ↦ Disjoint (ball (c i) r) (ball (c j) r)) := by
  classical
  let f (x : ℝ) : E m := (0, x)
  have hf : Continuous f := continuous_const.prodMk continuous_id
  have hi : Injective f := fun x y h ↦ congrArg Prod.snd h
  have ht := isTotallyDisconnected_of_image hf.continuousOn hi
    (s := f ⁻¹' K) (fun t ht ↦ hd t (ht.trans (image_preimage_subset f K)))
  obtain ⟨c, h, hm, hcov⟩ := open_intervals (hc.isClosed.preimage hf) ht hr
  have hx (x) (hx : x ∈ K) : f x.2 = x := Prod.ext (ha x hx).symm rfl
  let g := f ∘ c
  have hu : K ⊆ ⋃ i, ball (g i) r := by
    intro x hx'
    obtain ⟨i, hi⟩ := hcov x.2 (show f x.2 ∈ K by rwa [hx x hx'])
    refine mem_iUnion.mpr ⟨i, mem_ball.mpr ?_⟩
    rw [← hx x hx']
    exact (height_distance _ _).trans_lt hi
  obtain ⟨t, hsub⟩ := hc.elim_finite_subcover (fun i ↦ ball (g i) r) (fun _ ↦ isOpen_ball) hu
  let s := t.filter (fun i ↦ (K ∩ ball (g i) r).Nonempty)
  refine ⟨s, g, ?_, fun _ hi ↦ (Finset.mem_filter.mp hi).2, fun _ ↦ rfl, ?_, ?_⟩
  · intro x hx'
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hsub hx')
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_filter.mpr ⟨hi, x, hx', hxi⟩, hxi⟩
  · intro i x hx' hs
    apply mem_ball.mpr
    refine lt_of_le_of_ne (mem_closedBall.mp hs) ?_
    rw [← hx x hx', show dist (f x.2) (g i) = |x.2 - c i| from height_distance _ _]
    have hy : x.2 ∈ f ⁻¹' K := show f x.2 ∈ K by rwa [hx x hx']
    intro he
    rcases le_total 0 (x.2 - c i) with h' | h'
    · rw [abs_of_nonneg h'] at he
      exact (h i).2 ((show x.2 = c i + r by linarith) ▸ hy)
    rw [abs_of_nonpos h'] at he
    exact (h i).1 ((show x.2 = c i - r by linarith) ▸ hy)
  · intro i j hij
    apply ball_disjoint_ball
    rw [show dist (g i) (g j) = |c i - c j| from height_distance _ _]
    rcases lt_or_gt_of_ne hij with h | h
    · linarith [hm _ _ h, neg_le_abs (c i - c j)]
    linarith [hm _ _ h, le_abs_self (c i - c j)]

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
