/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TraceSeqTrials

/-!
# Selecting one point from each copy

Use only neighbourhood requirements and avoidance of a single finite intersection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

namespace Trials

variable {A : Set ℝ} {x : ℝ} (T : Trials A x)

/-- Avoid the copy of the unique motion with the limiting coefficients, if it exists. -/
def Avoid (n : ℕ) (u : Branch) : Prop :=
  ∀ h : Motion, h.seriesAt (code T.t) = T.L → T.g n ≠ h → (T.g n).val (code u) ∉ h.copy

theorem avoid_near (n : ℕ) : ∀ᶠ u in 𝓝 (T.a n), u ≠ T.a n → T.Avoid n u := by
  by_cases h : ∃ h : Motion, h.seriesAt (code T.t) = T.L ∧ T.g n ≠ h
  · obtain ⟨h, he, hn⟩ := h
    let F := ((T.g n).copy ∩ h.copy) \ {x}
    have hf : IsClosed F := (Motion.intersection hn).sdiff.isClosed
    have hc := ((T.g n).val.continuous.comp code_continuous).tendsto (T.a n)
    have hx : (T.g n).val (code (T.a n)) ∉ F := fun h ↦ h.2 (T.centre n)
    filter_upwards [hc.eventually (hf.isOpen_compl.mem_nhds hx)] with u hu
    intro hd g hg _ hm
    have e : g = h := Motion.seriesAt_injective _ (hg.trans he.symm)
    subst g
    refine hu ⟨⟨mem_range_self u, hm⟩, ?_⟩
    exact fun p ↦ hd (code_injective ((T.g n).val.injective
      ((show (T.g n).val (code u) = x from p).trans (T.centre n).symm)))
  exact Eventually.of_forall fun _ _ g hg hn ↦ (h ⟨g, hg, hn⟩).elim

/-- One selected input and the first indicator distinguishing it from its centre. -/
structure Pick (n : ℕ) where
  /-- Input branch. -/
  u : Branch
  /-- Index of first disagreement. -/
  j : ℕ
  mem : (T.g n).val (code u) ∈ A
  close : |(T.g n).val (code u) - x| < 1 / ((n : ℝ) + 1)
  first : First u (T.a n) j
  late : n ≤ j
  test : Recognize n (T.g n) (T.a n) u
  check : Checks T.t (T.a n) u
  tune : Tuned T.L n (T.g n) (code (T.a n)) (code u)
  avoid : T.Avoid n u

theorem pick_exists (hx : x ∉ A) (n : ℕ) : Nonempty (T.Pick n) := by
  have hc := ((T.g n).val.continuous.comp code_continuous).tendsto (T.a n)
  have hd : ∀ᶠ u in 𝓝 (T.a n), |(T.g n).val (code u) - x| < 1 / ((n : ℝ) + 1) := by
    refine (hc.sub_const x).abs.eventually (gt_mem_nhds ?_)
    rw [comp_apply, T.centre, sub_self, abs_zero]
    positivity
  have hh := late (eventually_ge_atTop n) (T.a n)
  have h₁ := recognize_near n (T.g n) (T.a n)
  have h₂ := checks_near T.t (T.a n)
  have h₃ := (code_continuous.tendsto (T.a n)).eventually (tuned_near T.L n (T.g n) _)
  obtain ⟨u, hu, hs, hk, hr, ht, hv, ha⟩ := ((T.trace n).and_eventually
    (hd.and (hh.and (h₁.and (h₂.and (h₃.and (T.avoid_near n))))))).exists
  have hn : u ≠ T.a n := by
    rintro rfl
    exact hx (T.centre n ▸ hu)
  obtain ⟨j, hj⟩ := exists_first hn
  exact ⟨⟨u, j, hu, hs, hj, hk _ hj, hr, ht, hv, ha hn⟩⟩

end Trials

end TopologyByExample.RankedTrace
