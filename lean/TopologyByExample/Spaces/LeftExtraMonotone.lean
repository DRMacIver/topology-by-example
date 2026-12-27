/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftExtraMesh
public import TopologyByExample.Spaces.LeftExtraFractions
public import TopologyByExample.Theorems.Collectionwise

/-!
# Failure of monotone normality for the weighted deletion rule

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

open MeasureTheory TopologyByExample.LeftDeletion.Dyadic
open scoped ENNReal

theorem not_monotone : ¬MonotonicallyNormalSpace (Line vanMill) := by
  intro h
  obtain ⟨m, hm, hp⟩ := h.operator
  let A : Set (Line vanMill) := val ⁻¹' Iio 0
  have ha : IsOpen A := isOpen_Iio.preimage continuous_val
  let U (y : ℝ) := m ⟨y⟩ A
  choose S hs hu using large_selection U (fun _ hy ↦ hm _ A ha hy)
  obtain ⟨B, hb, hB⟩ := hole_selections vanMill S hs
  let x : Line vanMill := ⟨0⟩
  let V : Set (Line vanMill) := val ⁻¹' (univ \ B)
  have hv : IsOpen V := basic isOpen_univ hb
  have hx : x ∈ V := ⟨mem_univ _, hb.avoids⟩
  obtain ⟨hw, hw'⟩ := hm x V hv hx
  obtain ⟨a, b, ⟨ha', hb'⟩, F, hf, ht⟩ := around (hw.mem_nhds hw')
  have hf' : cost 0 F < ∞ := hf.small
  have hz := ENNReal.tendsto_atTop_zero_of_tsum_ne_top hf'.ne
  obtain ⟨n, hn, hn'⟩ := ((hz.eventually (gt_mem_nhds
    (show (0 : ℝ≥0∞) < 1 / 2 by norm_num))).and
      (radius_tendsto.eventually (gt_mem_nhds (sub_pos.mpr ha')))).exists
  apply (hu n).not_ge
  refine le_trans (mul_le_mul_right (measure_mono ?_) _) hn.le
  rintro t ⟨⟨y, hy, he⟩, ht'⟩
  refine ⟨?_, ht'⟩
  by_contra hn
  have h₁ : a < t := lt_of_lt_of_le (by exact lt_sub_comm.mp hn') ht'.1
  have h₂ : (⟨t⟩ : Line vanMill) ∈ m x V := ht ⟨⟨h₁, ht'.2.trans hb'⟩, hn⟩
  rcases hp x V hv hx ⟨y⟩ A ha (hs n hy).2 ⟨⟨t⟩, h₂, he⟩ with hl | hr
  · exact lt_irrefl (0 : ℝ) hl
  exact hr.2 (hB n hy)

end TopologyByExample.LeftDeletion.Line
