/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinCompact
public import TopologyByExample.Spaces.CDHBernsteinInterval
public import TopologyByExample.Theorems.CompactlyAnalyticMeasure
public import Mathlib.MeasureTheory.Constructions.Polish.Basic

/-!
# Failure of weak and ordinary analytic representations

The interval in the real image forces a compact subset with a
positive-measure image in every K-analytic space. Here all compact
subsets are countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.CDHBernstein

open MeasureTheory

variable {V : Type} [TopologicalSpace V] [PolishSpace V] [PerfectSpace V] [Nonempty V]
  {X : Set V}

/-- A Bernstein space cannot be K-analytic. -/
theorem Bernstein.not_kanalytic (hX : Bernstein X) : ¬CompactlyAnalytic X := by
  intro h
  obtain ⟨f, hf, hu⟩ := universal_image (V := V)
  have hz := h.volume_range_eq_zero (fun _ hc ↦ hX.compact_countable hc)
    (hf.comp (continuous_subtypeVal (p := (· ∈ X))))
  have hz' : volume (f '' X) = 0 := by rw [image_eq_range]; exact hz
  have hnull := measure_mono_null (hu X hX) hz'
  simp [Real.volume_Icc] at hnull

/-- Neither side of the partition is analytic in the ambient Polish space. -/
theorem Bernstein.not_analytic (hX : Bernstein X) : ¬AnalyticSet X := by
  intro h
  obtain ⟨W, _, _, f, hf, he⟩ := analyticSet_iff_exists_polishSpace_range.mp h
  have hw : CompactlyAnalytic W := .of_polish ⟨inferInstance, inferInstance⟩
  apply hX.not_kanalytic
  have hm (x : W) : f x ∈ X := he ▸ mem_range_self x
  refine hw.image (hf.subtype_mk hm) ?_
  intro x
  obtain ⟨w, hw⟩ := show x.val ∈ range f from he.symm ▸ x.property
  exact ⟨w, Subtype.ext hw⟩

end TopologyByExample.CDHBernstein
