/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua

/-!
# Interval charts on the concrete pseudo-arc

Keep both endpoint identities in the stage construction of the arc-like maps.
Compactness makes two sufficiently short end intervals pull back close to their
respective endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0498

open TopologyByExample.PseudoArcConstruction

/-- Retained left endpoint. -/
def p : Space := ⟨(0, 0), zero_mem_carrier⟩

/-- Retained right endpoint. -/
def q : Space := ⟨(1, 0), one_mem_carrier⟩

theorem dist_pq : dist p q = 1 := by
  simp [p, q, Subtype.dist_eq, Prod.dist_eq, Real.dist_eq]

/-- An endpoint-preserving version of `PseudoArcConstruction.arc_like`. -/
theorem charts {ε : ℝ} (hε : 0 < ε) :
    ∃ f : C(Space, unitInterval), Surjective f ∧ f p = 0 ∧ f q = 1 ∧
      ∀ x y, f x = f y → dist x y < ε := by
  obtain ⟨n, hn⟩ := exists_metricCrooked hε
  let S := stage n
  refine ⟨S.intervalMap, S.surjective_intervalMap, S.intervalMap_zero,
    S.intervalMap_one, fun x y h => ?_⟩
  obtain ⟨i, hx, hy⟩ := S.intervalMap_fiber_link (iInter_subset _ n) h
  exact hn.hasMesh i x.val hx y.val hy

/-- A positive function on a compact set has a uniform positive lower bound,
including when the set is empty. -/
theorem compact_gap {X : Type} [TopologicalSpace X] {s : Set X}
    (hs : IsCompact s) {f : X → ℝ} (hf : Continuous f) (h : ∀ x ∈ s, 0 < f x) :
    ∃ r : ℝ, 0 < r ∧ ∀ x ∈ s, r ≤ f x := by
  rcases s.eq_empty_or_nonempty with h0 | h0
  · exact ⟨1, one_pos, by simp [h0]⟩
  obtain ⟨x, hx, hmin⟩ := hs.exists_isMinOn h0 hf.continuousOn
  exact ⟨_, h x hx, fun _ hy => hmin hy⟩

/-- The chart is fine even for pairs whose coordinates differ by a small amount.
Reserve two small end regions at a distance at least half a unit from one another. -/
theorem fine {δ : ℝ} (hδ : 0 < δ) :
    ∃ (u : Space → ℝ) (a : ℝ), Continuous u ∧ u p = 0 ∧ u q = 1 ∧
      0 < a ∧ a < 1 - a ∧ (∀ x, u x ∈ Icc (0 : ℝ) 1) ∧
      (∀ x y, |u x - u y| ≤ 4 * a → dist x y < δ) ∧
      ∀ x y, u x = 1 - a → u y = a → 1 / 2 ≤ dist x y := by
  let ε := min δ (1 / 4)
  have hε : 0 < ε := lt_min hδ (by norm_num)
  obtain ⟨f, _, hp, hq, hs⟩ := charts hε
  let u : Space → ℝ := fun x => (f x : ℝ)
  have hu : Continuous u := continuous_subtypeVal.comp f.continuous
  have hu0 : u p = 0 := by simp [u, hp]
  have hu1 : u q = 1 := by simp [u, hq]
  let T := {z : Space × Space | ε ≤ dist z.1 z.2}
  have ht : IsClosed T := isClosed_le continuous_const (continuous_fst.dist continuous_snd)
  have hfar (z) (hz : z ∈ T) : 0 < |u z.1 - u z.2| :=
    abs_pos.mpr (sub_ne_zero.mpr fun he => (hs z.1 z.2 (Subtype.ext he)).not_ge hz)
  obtain ⟨r, hr, hr'⟩ := compact_gap ht.isCompact
    (((hu.comp continuous_fst).sub (hu.comp continuous_snd)).abs) hfar
  obtain ⟨a, ha, ha'⟩ := exists_between (lt_min (show 0 < r / 4 by positivity)
    (show (0 : ℝ) < 1 / 2 by norm_num))
  obtain ⟨har, ha2⟩ := lt_min_iff.mp ha'
  have near (x y) (h : |u x - u y| ≤ 4 * a) : dist x y < ε := by
    by_contra! h'
    have h'' : r ≤ |u x - u y| := hr' (x, y) h'
    linarith
  refine ⟨u, a, hu, hu0, hu1, ha, by linarith, fun x => (f x).property, fun x y h =>
    (near x y h).trans_le (min_le_left _ _), fun x y hx hy => ?_⟩
  have hxp : dist x q < 1 / 4 :=
    (near x q (by rw [abs_le]; constructor <;> linarith)).trans_le (min_le_right _ _)
  have hyp : dist y p < 1 / 4 :=
    (near y p (by rw [abs_le]; constructor <;> linarith)).trans_le (min_le_right _ _)
  linarith [dist_triangle p y q, dist_triangle y x q, dist_comm y p, dist_comm x y, dist_pq]

end TopologyByExample.OpenProblems.Solutions.TbeOp0498
