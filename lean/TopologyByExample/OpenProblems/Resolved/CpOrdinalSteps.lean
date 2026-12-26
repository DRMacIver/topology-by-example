/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Spaces.OmegaOnePlusOne

/-!
# Uniform approximation on the countable ordinals

Use rational steps, each of which overwrites the values strictly beyond its cut.
The cuts need not be sorted. Each initial segment admits uniform approximation by
well-founded induction. For the tail we use the existing theorem that continuous
real functions on the countable ordinals are eventually constant.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CpOrdinalSteps

open TkachukCpOpenProblems

/-- Start at a rational constant and overwrite finitely many final intervals. -/
def eval : List (OmegaOne × ℚ) → ℚ → OmegaOne → ℝ
  | [], q, _ => q
  | (a, r) :: l, q, x => if x ≤ a then eval l q x else r

theorem continuous_eval (l : List (OmegaOne × ℚ)) (q : ℚ) : Continuous (eval l q) := by
  induction l with
  | nil => exact continuous_const
  | cons p l ih =>
    obtain ⟨a, r⟩ := p
    rw [continuous_iff_continuousAt]
    intro x
    by_cases hx : x ≤ a
    · apply ih.continuousAt.congr_of_eventuallyEq
      filter_upwards [(OmegaOne.isOpen_Iic a).mem_nhds hx] with y hy
      simp only [eval, ite_eq_left (show y ≤ a from hy)]
    · apply (continuousAt_const (y := (r : ℝ))).congr_of_eventuallyEq
      filter_upwards [isOpen_Ioi.mem_nhds (lt_of_not_ge hx)] with y hy
      simp only [eval, ite_eq_right (not_le.mpr (show a < y from hy))]

/-- The subspace of rational finite step functions. -/
def Y : Set (CpSpace OmegaOne) := {f | ∃ l q, f.val = eval l q}

private theorem rat_near (x ε : ℝ) (hε : 0 < ε) : ∃ r : ℚ, dist (r : ℝ) x < ε := by
  obtain ⟨r, hr, hr'⟩ := exists_rat_btwn (show x - ε < x + ε by linarith)
  exact ⟨r, by rw [Real.dist_eq, abs_lt]; constructor <;> linarith⟩

private theorem initial (f : CpSpace OmegaOne) (ε : ℝ) (hε : 0 < ε) (a : OmegaOne) :
    ∃ l q, ∀ x ≤ a, dist (eval l q x) (f.val x) < ε := by
  refine wellFounded_lt.induction (C := fun a : OmegaOne ↦
    ∃ l q, ∀ x ≤ a, dist (eval l q x) (f.val x) < ε) a fun a ih ↦ ?_
  obtain ⟨r, hr⟩ := rat_near (f.val a) ε hε
  by_cases ha : a = ⊥
  · refine ⟨[], r, fun x hx ↦ ?_⟩
    rw [le_antisymm hx (by rw [ha]; exact bot_le)]
    exact hr
  have hu : f.val ⁻¹' Metric.ball (r : ℝ) ε ∈ 𝓝 a :=
    f.property.continuousAt (Metric.isOpen_ball.mem_nhds (Metric.mem_ball.mpr
      ((dist_comm _ _).trans_lt hr)))
  obtain ⟨b, hb, hs⟩ := exists_Ioc_subset_of_mem_nhds hu ⟨⊥, bot_lt_iff_ne_bot.mpr ha⟩
  obtain ⟨l, q, h⟩ := ih b hb
  refine ⟨(b, r) :: l, q, fun x hx ↦ ?_⟩
  by_cases hxb : x ≤ b
  · simpa only [eval, ite_eq_left hxb] using h x hxb
  · rw [eval, ite_eq_right hxb, dist_comm]
    exact Metric.mem_ball.mp (hs ⟨lt_of_not_ge hxb, hx⟩)

private theorem approx (f : CpSpace OmegaOne) (ε : ℝ) (hε : 0 < ε) :
    ∃ g ∈ Y, ∀ x, |g.val x - f.val x| < ε := by
  obtain ⟨a, ha⟩ := OmegaOnePlusOne.exists_forall_ge_apply_eq f.property
  obtain ⟨r, hr⟩ := rat_near (f.val a) ε hε
  obtain ⟨l, q, h⟩ := initial f ε hε a
  refine ⟨⟨eval ((a, r) :: l) q, continuous_eval _ _⟩, ⟨_, _, rfl⟩, fun x ↦ ?_⟩
  change |eval ((a, r) :: l) q x - f.val x| < ε
  rw [← Real.dist_eq, eval]
  split
  · exact h x ‹_›
  · rw [ha x (le_of_not_ge ‹_›)]
    exact hr

/-- The step functions form a uniformly dense subspace of the pointwise space. -/
theorem uniform : IsUniformlyDenseInCp Y := by
  intro f
  choose y hy hu using fun n : ℕ ↦ approx f (1 / (n + 1 : ℝ)) Nat.one_div_pos_of_nat
  refine ⟨y, hy, fun ε hε ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually_lt_const hε)
  exact ⟨N, fun n hn x ↦ (hu n x).trans (hN n hn)⟩

end TopologyByExample.OpenProblems.Resolved.CpOrdinalSteps
