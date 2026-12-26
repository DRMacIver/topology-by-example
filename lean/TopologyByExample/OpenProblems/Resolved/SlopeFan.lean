/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
import Mathlib.Tactic

/-!
# Fans given by a compact countable set of slopes

For a set `S` of real numbers, the fan over `S` consists of the segments from the origin to the
points `(1, s)`, `s ∈ S`. If `S` is compact and nonempty, it is a metric continuum. If `S` is
countable, a connected subset missing the origin lies in one of the segments.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.SlopeFan

/-- The union of the segments from the origin to the points `(1, s)`, `s ∈ S`. -/
@[expose] public def fanSet (S : Set ℝ) : Set (ℝ × ℝ) :=
  {p | 0 ≤ p.1 ∧ p.1 ≤ 1 ∧ ∃ s ∈ S, p.2 = p.1 * s}

/-- The fan as a space. -/
public abbrev Fan (S : Set ℝ) : Type := fanSet S

/-- The fan is an image of the product of an interval and the set of slopes. -/
public theorem fanSet_eq (S : Set ℝ) :
    fanSet S = (fun p : ℝ × ℝ ↦ (p.1, p.1 * p.2)) '' (Icc 0 1 ×ˢ S) := by
  ext ⟨x, y⟩
  constructor
  · rintro ⟨h0, h1, s, hs, h⟩
    exact ⟨(x, s), ⟨⟨h0, h1⟩, hs⟩, Prod.ext rfl h.symm⟩
  · rintro ⟨⟨t, s⟩, ⟨⟨h0, h1⟩, hs⟩, h⟩
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 h
    exact ⟨h0, h1, s, hs, rfl⟩

/-- The fan over a compact set is compact. -/
public theorem isCompact_fanSet {S : Set ℝ} (hS : IsCompact S) : IsCompact (fanSet S) := by
  rw [fanSet_eq]
  exact (isCompact_Icc.prod hS).image (by fun_prop)

/-- The fan over a nonempty compact set is a metric continuum. -/
public theorem isMetricContinuum_fan {S : Set ℝ} (hS : IsCompact S) (hne : S.Nonempty) :
    IsMetricContinuum (Fan S) := by
  obtain ⟨s, hs⟩ := hne
  have h0 : ((0, 0) : ℝ × ℝ) ∈ fanSet S := ⟨le_rfl, zero_le_one, s, hs, by simp⟩
  have h1 : ((1, s) : ℝ × ℝ) ∈ fanSet S := ⟨zero_le_one, le_rfl, s, hs, by simp⟩
  refine ⟨⟨⟨⟨_, h0⟩, ⟨_, h1⟩, fun h ↦ ?_⟩, isCompact_iff_compactSpace.1 (isCompact_fanSet hS), ?_,
    inferInstance⟩, inferInstance⟩
  · exact zero_ne_one (congrArg (fun p : Fan S ↦ p.val.1) h)
  · refine isConnected_iff_connectedSpace.1 ⟨⟨_, h0⟩, ?_⟩
    refine isPreconnected_of_forall (0, 0) ?_
    rintro ⟨x, y⟩ ⟨hx0, hx1, s, hs, h⟩
    refine ⟨(fun t : ℝ ↦ (t, t * s)) '' Icc 0 1, ?_, ⟨0, ⟨le_rfl, zero_le_one⟩, by simp⟩,
      ⟨x, ⟨hx0, hx1⟩, Prod.ext rfl h.symm⟩, isPreconnected_Icc.image _ (by fun_prop)⟩
    rintro _ ⟨t, ⟨ht0, ht1⟩, rfl⟩
    exact ⟨ht0, ht1, s, hs, rfl⟩

/-- On a connected subset of the open right half plane whose points have slopes in a countable
set, the slope is constant. -/
public theorem slope_const {S : Set ℝ} (hS : S.Countable) {C : Set (ℝ × ℝ)}
    (hC : IsPreconnected C) (hpos : ∀ p ∈ C, 0 < p.1 ∧ p.2 / p.1 ∈ S) {p q : ℝ × ℝ}
    (hp : p ∈ C) (hq : q ∈ C) : p.2 / p.1 = q.2 / q.1 := by
  have h1 : IsPreconnected ((fun p : ℝ × ℝ ↦ p.2 / p.1) '' C) :=
    hC.image _ (continuousOn_snd.div continuousOn_fst fun p hp ↦ (hpos p hp).1.ne')
  have h2 : ((fun p : ℝ × ℝ ↦ p.2 / p.1) '' C).Countable :=
    hS.mono (by rintro _ ⟨p, hp, rfl⟩; exact (hpos p hp).2)
  exact h2.isTotallyDisconnected _ subset_rfl h1 (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)

/-- The points `0` and `1 / (n + 1)`. -/
@[expose] public noncomputable def harmonic : Set ℝ :=
  insert 0 (range fun n : ℕ ↦ 1 / ((n : ℝ) + 1))

/-- The set of the points `0` and `1 / (n + 1)` is compact. -/
public theorem isCompact_harmonic : IsCompact harmonic :=
  tendsto_one_div_add_atTop_nhds_zero_nat.isCompact_insert_range

/-- The set of the points `0` and `1 / (n + 1)` is countable. -/
public theorem countable_harmonic : harmonic.Countable := (countable_range _).insert 0

end TopologyByExample.OpenProblems.Resolved.SlopeFan
