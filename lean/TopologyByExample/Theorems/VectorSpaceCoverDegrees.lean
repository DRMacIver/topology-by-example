/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.UnionsOfImages
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.LocalToGlobal
public import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.TypeStar

/-!
# Covering degrees in real topological vector spaces

Dilating any given neighbourhood around its centre by the positive
integers covers the space. Thus each of six covering degrees is
bounded by its value on that one neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RealVectorTopologySpace

open Cardinals

universe u

variable {X : Type u} [TopologicalSpace X] [RealVectorTopologySpace X]
  {S : Set X} {x : X}

/-- Countably many continuous images of one neighbourhood cover the space. -/
theorem dilations (hs : S ∈ 𝓝 x) :
    ∃ f : ULift.{u} ℕ → S → X, (∀ n, Continuous (f n)) ∧ (⋃ n, range (f n)) = univ := by
  obtain ⟨_, _, _, _⟩ := RealVectorTopologySpace.out (X := X)
  let f (n : ULift.{u} ℕ) (z : S) := x + ((n.down : ℝ) + 1) • ((z : X) - x)
  refine ⟨f, fun n ↦ continuous_const.add
    (continuous_const.smul (continuous_subtypeVal.sub continuous_const)),
    eq_univ_of_forall fun y ↦ ?_⟩
  have h : Tendsto (fun n : ℕ ↦ x + (1 / ((n : ℝ) + 1)) • (y - x)) atTop (𝓝 x) := by
    simpa only [zero_smul, add_zero] using (tendsto_const_nhds (x := x)).add
      ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).smul (tendsto_const_nhds (x := y - x)))
  obtain ⟨n, hn⟩ := (h.eventually hs).exists
  refine mem_iUnion.mpr ⟨ULift.up n, ⟨_, hn⟩, ?_⟩
  simp only [f, add_sub_cancel_left, one_div, smul_inv_smul₀ (by positivity :
    (n : ℝ) + 1 ≠ 0), add_sub_cancel]

/-- None of these six bounds can be lowered by passing to a neighbourhood. -/
theorem degrees_le_neighbourhood (hs : S ∈ 𝓝 x) :
    lindelofDegree X ≤ lindelofDegree S ∧
    weakLindelofDegree X ≤ weakLindelofDegree S ∧
    almostLindelofDegree X ≤ almostLindelofDegree S ∧
    weakExtent X ≤ weakExtent S ∧
    starLindelofDegree X ≤ starLindelofDegree S ∧
    almostHereditaryLindelof X ≤ almostHereditaryLindelof S := by
  obtain ⟨f, hf, hc⟩ := dilations hs
  have hn : #(ULift.{u} ℕ) ≤ ℵ₀ := mk_le_aleph0_iff.mpr inferInstance
  exact ⟨lindelofDegree_le_of_ranges (aleph0_le_lindelofDegree S)
      (hn.trans (aleph0_le_lindelofDegree S)) hf hc (fun _ ↦ le_rfl),
    weakLindelofDegree_le_of_ranges (aleph0_le_weakLindelofDegree S)
      (hn.trans (aleph0_le_weakLindelofDegree S)) hf (hc.symm ▸ dense_univ) (fun _ ↦ le_rfl),
    almostLindelofDegree_le_of_ranges (aleph0_le_almostLindelofDegree S)
      (hn.trans (aleph0_le_almostLindelofDegree S)) hf hc (fun _ ↦ le_rfl),
    weakExtent_le_of_ranges (aleph0_le_weakExtent S)
      (hn.trans (aleph0_le_weakExtent S)) hf hc (fun _ ↦ le_rfl),
    starLindelofDegree_le_of_ranges (aleph0_le_starLindelofDegree S)
      (hn.trans (aleph0_le_starLindelofDegree S)) hf hc (fun _ ↦ le_rfl),
    almostHereditaryLindelof_le_of_ranges (aleph0_le_almostHereditaryLindelof S)
      (hn.trans (aleph0_le_almostHereditaryLindelof S)) hf hc (fun _ ↦ le_rfl)⟩

/-- Local Lindelöfness is global in a real topological vector space. -/
theorem lindelof [h : LocallyLindelofSpace X] : LindelofSpace X := by
  obtain ⟨_, _, _, _⟩ := RealVectorTopologySpace.out (X := X)
  obtain ⟨S, hs, hl⟩ := h.out 0
  exact lindelofDegree_eq_aleph0_iff.mp (le_antisymm
    ((degrees_le_neighbourhood hs).1.trans_eq
      (lindelofDegree_eq_aleph0_iff.mpr (isLindelof_iff_lindelofSpace.mp hl)))
    (aleph0_le_lindelofDegree X))

/-- Local countable cellularity is global in a real topological vector space. -/
theorem ccc [h : LocallyCCCSpace X] : HasCountableChainCondition X := by
  obtain ⟨_, _, _, _⟩ := RealVectorTopologySpace.out (X := X)
  obtain ⟨S, hs, hl⟩ := h.out 0
  have : WeaklyLindelofSpace X := weakLindelofDegree_eq_aleph0_iff.mp (le_antisymm
    ((degrees_le_neighbourhood hs).2.1.trans_eq
      (weakLindelofDegree_eq_aleph0_iff.mpr (WeaklyLindelofSpace.of_ccc hl)))
    (aleph0_le_weakLindelofDegree X))
  exact LocallyCCCSpace.ccc

end TopologyByExample.RealVectorTopologySpace
