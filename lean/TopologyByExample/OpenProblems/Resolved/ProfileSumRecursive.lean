/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileSumChars
public import TopologyByExample.OpenProblems.Resolved.ProfileSumObstruction
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Polishable Fσ subgroups which are not characterized

The characters and points are chosen together. At each stage continuity
controls the older characters on the new point. At the same time a finite
list of conditions on the new character protects the earlier points.
A telescoping bound controls the sum of all subsequent errors.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.SummableTests


open TopologicalSpace SpmAndArxivSurveys

private noncomputable def run {A : Type} (f : ∀ n : ℕ, (Fin n → A) → A) (n : ℕ) : A :=
  f n fun i => run f i.val
termination_by n
decreasing_by exact i.isLt

variable {X : Type} [CommGroup X] [TopologicalSpace X] {w : ℕ → ℝ}

private theorem sequence [FirstCountableTopology X]
    (hw : ∀ i, 0 ≤ w i) (hs : Supply X w) :
    ∃ (χ : ℕ → ContinuousMonoidHom X Circle) (a : ℕ → X), Tendsto a atTop (𝓝 1) ∧
      ∀ n : ℕ, (fromChars χ w hw).part n (a n) ≤ scale n ∧
        (fromChars χ w hw).q n (a n) ∈ Icc (scale n) (2 * scale n) ∧
        ∀ k < n, (fromChars χ w hw).q n (a k) ≤ err n := by
  classical
  obtain ⟨B,hB⟩ := (𝓝 (1 : X)).exists_antitone_basis
  let A := ContinuousMonoidHom X Circle × X
  have step (n : ℕ) (s : Fin n → A) :
      ∃ b : A, b.2 ∈ B n ∧
        (∑ i : Fin n, w i * len ((s i).1 b.2)) ≤ scale n ∧
        w n * len (b.1 b.2) ∈ Icc (scale n) (2 * scale n) ∧
        ∀ i, w n * len (b.1 (s i).2) ≤ err n := by
    let S (x : X) := ∑ i : Fin n, w i * len ((s i).1 x)
    have hc : Continuous S := continuous_finsetSum _ fun i _ =>
      continuous_const.mul (continuous_len.comp (s i).1.continuous)
    have ht : S 1 < scale n := by simpa [S,len_one] using (show 0 < scale n from r_pos _)
    obtain ⟨χ,x,⟨hx,hx'⟩,h,h'⟩ := hs n (Finset.univ.image fun i => (s i).2) _
      (inter_mem (hB.mem n) ((hc.tendsto _).eventually_le_const ht))
    exact ⟨(χ,x),hx,hx',h,fun i => h' _ (Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩)⟩
  choose f hf using step
  have hr (n : ℕ) : (run f n).2 ∈ B n ∧
      (∑ i : Fin n, w i * len ((run f i).1 (run f n).2)) ≤ scale n ∧
      w n * len ((run f n).1 (run f n).2) ∈ Icc (scale n) (2 * scale n) ∧
      ∀ i : Fin n, w n * len ((run f n).1 (run f i).2) ≤ err n := by
    rw [run]
    exact hf n (fun i => run f i)
  refine ⟨fun n => (run f n).1, fun n => (run f n).2,
    hB.tendsto (fun n => (hr n).1), fun n => ⟨?_, (hr n).2.2.1,
    fun k hk => (hr n).2.2.2 ⟨k,hk⟩⟩⟩
  rw [Gauge.part, ← Fin.sum_univ_eq_sum_range]
  exact (hr n).2.1

private theorem control (g : Gauge X) (a : ℕ → X) (h : ∀ n : ℕ, g.part n (a n) ≤ scale n ∧
    g.q n (a n) ∈ Icc (scale n) (2 * scale n) ∧
    ∀ k < n, g.q n (a k) ≤ err n) (n : ℕ) :
    a n ∈ g.H ∧ g.N (a n) ≤ 4 * scale n := by
  have hp (m) (hm : n + 1 ≤ m) :
      g.part m (a n) ≤ 3 * scale n + r (n + 1) - r m := by
    induction m, hm using Nat.le_induction with
    | base =>
      rw [Gauge.part,Finset.sum_range_succ]
      have h₁ := (h n).1
      unfold Gauge.part at h₁
      linarith [(h n).2.1.2]
    | succ m hm ih =>
      have h₂ := (h m).2.2 n hm
      unfold err at h₂
      unfold Gauge.part at *
      rw [Finset.sum_range_succ]
      linarith
  apply (g.mem_of_bound _ _)
  intro m
  have hm : g.part m (a n) ≤ g.part (max (n + 1) m) (a n) :=
    Finset.sum_le_sum_of_subset_of_nonneg
      (Finset.range_mono (le_max_right _ _)) (fun i _ _ => g.pos i _)
  have hr : r (n + 1) ≤ scale n := r_anti
    (le_trans (Nat.unpair_left_le n) (Nat.le_succ _))
  linarith [hp _ (le_max_left (n + 1) m), r_pos (max (n + 1) m)]

/-- Construct the tests from finitely constrained characters. -/
public theorem tests [FirstCountableTopology X]
    (hw : ∀ i, 0 ≤ w i) (hs : Supply X w) :
    ∃ χ : ℕ → ContinuousMonoidHom X Circle, (fromChars χ w hw).Peaks := by
  obtain ⟨χ,a,ha,h⟩ := sequence hw hs
  let g := fromChars χ w hw
  refine ⟨χ,fun n U hU m => ?_⟩
  obtain ⟨N,hN⟩ := eventually_atTop.mp (ha.eventually hU)
  let i := Nat.pair n (max N (m + 1))
  have hi : max N (m + 1) ≤ i := Nat.right_le_pair _ _
  have he : scale i = r n := by simp [scale,label,i]
  obtain ⟨hmem,hb⟩ := control g a h i
  rw [he] at hb
  refine ⟨(⟨a i,hmem⟩ : g.H), hN _ ((le_max_left _ _).trans hi), hb,
    i, (le_max_right _ _).trans hi, ?_⟩
  exact he ▸ (h i).2.1.1

/-- TBE-OP-3983. Every infinite compact metrizable abelian group has
a Polishable Fσ subgroup which is not characterized. -/
public theorem op3983 : DikranjanImpieriPolishableFSigmaNotContainedInChar := by
  intro X _ _ _ _ _ hX
  let : MetricSpace X := metrizableSpaceMetric X
  have : PolishSpace X := inferInstance
  obtain ⟨χ,hχ⟩ := tests (fun i => (r_pos (label i)).le) (supply_scale (X := X))
  let g := fromChars χ scale (fun i => (r_pos (label i)).le)
  exact ⟨g.H,g.polishable,g.fsigma,g.not_characterized hχ⟩

assert_standard_axioms op3983

end TopologyByExample.OpenProblems.Resolved.SummableTests
