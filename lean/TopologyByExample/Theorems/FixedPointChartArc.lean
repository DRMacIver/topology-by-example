/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointChartLines
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Perfect
public import Mathlib.Analysis.Normed.Module.Basic

/-!
# Straight arcs in a coordinate chart

Use the unit interval to parametrise a nondegenerate segment from the
origin. Its image gives both a perfect target for placing a compactum
and an embedding to which ambient approximation applies.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X]
local notation "V" => (Fin m → ℝ)

/-- The coordinate segment from the origin to v. -/
@[expose] def chartArc (e : V → X) (v : V) (s : I) : X := e ((s : ℝ) • v)

namespace chartArc

variable {e : (Fin m → ℝ) → X} {v : Fin m → ℝ}

theorem continuous (he : IsOpenEmbedding e) (v : V) : Continuous (chartArc e v) :=
  he.continuous.comp (continuous_subtypeVal.smul continuous_const)

theorem injective (he : IsOpenEmbedding e) (hv : v ≠ 0) :
    Function.Injective (chartArc e v) := by
  intro s t h
  exact Subtype.ext ((smul_left_injective ℝ hv) (he.injective h))

theorem perfect (he : IsOpenEmbedding e) (hv : v ≠ 0) : Perfect (range (chartArc e v)) := by
  have h := continuous he v
  have hn : (range (chartArc e v)).Nontrivial := ⟨_, mem_range_self 0, _, mem_range_self 1,
    (injective he hv).ne zero_ne_one⟩
  exact ⟨(isCompact_range h).isClosed, (isPreconnected_range h).preperfect_of_nontrivial hn⟩

theorem norm_lt (hv : ‖v‖ < 1) (s : I) : ‖(s : ℝ) • v‖ < 1 := by
  rw [norm_smul, Real.norm_of_nonneg s.property.1]
  exact (mul_le_of_le_one_left (norm_nonneg _) s.property.2).trans_lt hv

omit [MetricSpace X] in
theorem subset_cube (e : V → X) (hv : ‖v‖ < 1) :
    range (chartArc e v) ⊆ e '' ball 0 1 :=
  range_subset_iff.mpr fun s ↦ mem_image_of_mem _ (mem_ball_zero_iff.mpr (norm_lt hv s))

theorem onChartLines (he : IsOpenEmbedding e) (hv : v ≠ 0) (hn : ‖v‖ < 1) :
    OnChartLines m (chartArc e v) := by
  let a (s : I) := (s : ℝ) • v
  have ha : Continuous a := continuous_subtypeVal.smul continuous_const
  refine ⟨e, a, he, ha.isClosedEmbedding (fun _ _ h ↦ injective he hv (congrArg e h)), ?_,
    fun s ↦ ⟨norm_lt hn s, rfl⟩⟩
  refine ⟨{(0, v)}, finite_singleton _, ?_⟩
  rintro _ ⟨s, rfl⟩
  exact ⟨(0, v), rfl, s.val, (zero_add _).symm⟩

end chartArc

end TopologyByExample.FixedPointIndex
