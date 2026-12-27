/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HISpanZero.Separator
public import TopologyByExample.Theorems.HISpanZero.Threshold
import Mathlib.Tactic.Linarith

/-!
# Hereditarily indecomposable continua of span zero

On a hereditarily indecomposable metric continuum, span zero and even surjective
semispan zero imply the existence of arbitrarily fine maps onto the interval.
This is the chainability conclusion of Theorem 1 of Hoehn and Oversteegen,
A complete classification of homogeneous plane continua, Acta Math. 216 (2016).
We give the converse as well.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HISpanZero

variable {X : Type*} [MetricSpace X]

/-- Arbitrarily fine continuous surjections to the unit interval. -/
def FineIntervals (X : Type*) [MetricSpace X] : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ g : X → Icc (0 : ℝ) 1, Continuous g ∧ Surjective g ∧
    ∀ x y, g x = g y → dist x y < ε

private theorem centres {z : ℕ → X} {r : ℝ} (hr : 0 < r)
    (hz : ∀ i, dist (z i) (z (i + 1)) < r)
    {i j : ℕ} (h : i ≤ j + 1) (h' : j ≤ i + 1) : dist (z i) (z j) < r := by
  rcases lt_trichotomy i j with hlt | rfl | hgt
  · rw [show j = i + 1 by omega]
    exact hz _
  · simpa using hr
  · rw [show i = j + 1 by omega, dist_comm]
    exact hz _

/-- Finite selection and threshold separation along the walk give a real map with
fibres of diameter bounded by five times the chosen scale. -/
theorem SurjectiveSemispanZero.exists_real_map [CompactSpace X] [ConnectedSpace X]
    (hs : SurjectiveSemispanZero X) (hn : HasNestedSubcontinua X) {r : ℝ} (hr : 0 < r) :
    ∃ f : X → ℝ, Continuous f ∧ ∀ x y, f x = f y → dist x y < 5 * r := by
  obtain ⟨n, z, ho, hz, ⟨c⟩⟩ := hs.exists_colours hr
  obtain ⟨W, hw⟩ := (c.alternating ho).select (fun _ ↦ Metric.isClosed_closedBall) hn ho
  obtain ⟨f, hf, hsep⟩ := W.exists_threshold
  refine ⟨f, hf, ?_⟩
  intro x y he
  obtain ⟨i, hi⟩ := hw (x := x) (notMem_empty _)
  obtain ⟨j, hj⟩ := hw (x := y) (notMem_empty _)
  have h₁ : ¬ i.val + 2 ≤ j.val := fun h ↦ he.not_lt (hsep i j h x hi y hj)
  have h₂ : ¬ j.val + 2 ≤ i.val := fun h ↦ he.not_gt (hsep j i h y hj x hi)
  have h₃ := centres hr hz (i := i.val) (j := j.val) (by omega) (by omega)
  have h₄ := Metric.mem_closedBall.mp (W.valid i hi)
  have h₅ := Metric.mem_closedBall.mp (W.valid j hj)
  linarith [dist_triangle x (z i) y, dist_triangle (z i) (z j) y, dist_comm y (z j)]

/-- A nondegenerate hereditarily indecomposable continuum with surjective semispan
zero is chainable. -/
theorem SurjectiveSemispanZero.fineIntervals [CompactSpace X] [ConnectedSpace X] [Nontrivial X]
    (hs : SurjectiveSemispanZero X) (hn : HasNestedSubcontinua X) : FineIntervals X := by
  intro ε hε
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  have hd := dist_pos.mpr hxy
  let r := min ε (dist x y) / 5
  have hr : 0 < r := div_pos (lt_min hε hd) (by norm_num)
  obtain ⟨f, hf, hw⟩ := hs.exists_real_map hn hr
  have hne : f x ≠ f y := by
    intro h
    have := hw x y h
    unfold r at this
    linarith [min_le_right ε (dist x y)]
  obtain ⟨g, hg, hg', he⟩ := normalize hf hne
  refine ⟨g, hg, hg', ?_⟩
  intro a b hab
  have := hw a b ((he a b).mp hab)
  unfold r at this
  linarith [min_le_left ε (dist x y)]

/-- Interval maps with arbitrarily small fibres force coincidence for any
subcontinuum of the square with nested projections. -/
theorem FineIntervals.coincidence (hf : FineIntervals X) {Z : Set (X × X)}
    (hk : IsCompact Z) (hc : IsConnected Z) (hi : Prod.fst '' Z ⊆ Prod.snd '' Z) :
    ∃ p ∈ Z, p.1 = p.2 := by
  obtain ⟨p, hp, hmin⟩ := hk.exists_isMinOn hc.nonempty continuous_dist.continuousOn
  by_cases he : p.1 = p.2
  · exact ⟨p, hp, he⟩
  obtain ⟨g, hg, -, hsmall⟩ := hf _ (dist_pos.mpr he)
  let v : X → ℝ := Subtype.val ∘ g
  have hv : Continuous v := continuous_subtypeVal.comp hg
  have hs := hv.comp (continuous_snd (X := X) (Y := X))
  obtain ⟨a, ha, hlo⟩ := hk.exists_isMinOn hc.nonempty hs.continuousOn
  obtain ⟨b, hb, hhi⟩ := hk.exists_isMaxOn hc.nonempty hs.continuousOn
  obtain ⟨a', ha', hea⟩ := hi (mem_image_of_mem _ ha)
  obtain ⟨b', hb', heb⟩ := hi (mem_image_of_mem _ hb)
  have ha'' : v a.2 ≤ v a.1 := hea ▸ hlo ha'
  have hb'' : v b.1 ≤ v b.2 := heb ▸ hhi hb'
  obtain ⟨q, hq, heq⟩ := hc.isPreconnected.intermediate_value₂ ha hb hs.continuousOn
    (hv.comp continuous_fst).continuousOn ha'' hb''
  exact ((hmin hq).not_gt (hsmall _ _ (Subtype.ext heq.symm))).elim

/-- Chainability forces span zero without an indecomposability assumption. -/
theorem FineIntervals.spanZero (h : FineIntervals X) : SpanZero X :=
  fun _ hk hc he ↦ h.coincidence hk hc he.le

/-- Chainability also forces surjective semispan zero. -/
theorem FineIntervals.surjectiveSemispanZero (h : FineIntervals X) : SurjectiveSemispanZero X :=
  fun _ hk hc he ↦ h.coincidence hk hc ((subset_univ _).trans he.ge)

/-- The chainability criterion for hereditarily indecomposable metric continua. -/
theorem spanZero_iff_fineIntervals [CompactSpace X] [ConnectedSpace X] [Nontrivial X]
    (hn : HasNestedSubcontinua X) : SpanZero X ↔ FineIntervals X :=
  ⟨fun hs ↦ (hs.surjectiveSemispanZero hn).fineIntervals hn, FineIntervals.spanZero⟩

end TopologyByExample.HISpanZero
