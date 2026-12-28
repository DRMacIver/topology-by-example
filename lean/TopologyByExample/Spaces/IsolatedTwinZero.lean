/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IsolatedTwinPairs
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.Metrizable.Basic

/-!
# Zero-set and regular diagonals

The distance between codes separates the points apart from twin
pairs. On that clopen exception set use the constant one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedTwins.Data

open Set Topology TwinPatches Filter TopologicalSpace

variable (D : Data)

theorem zero_diagonal :
    ∃ f : C(D.Space × D.Space, ℝ), diagonal D.Space = {z | f z = 0} := by
  classical
  let := metrizableSpaceMetric Code
  let d : D.Space × D.Space → ℝ := fun z ↦ dist (D.code z.1) (D.code z.2)
  have hd : Continuous d :=
    (D.continuous_code.comp continuous_fst).dist (D.continuous_code.comp continuous_snd)
  let f (z : D.Space × D.Space) := if z ∈ D.pairs then (1 : ℝ) else d z
  have hf : Continuous f := by
    apply continuous_iff_continuousAt.mpr
    intro z
    by_cases h : z ∈ D.pairs
    · refine (continuousAt_const (y := (1 : ℝ))).congr_of_eventuallyEq ?_
      filter_upwards [D.clopen_pairs.2.mem_nhds h] with w hw
      exact ite_eq_left hw
    refine hd.continuousAt.congr_of_eventuallyEq ?_
    filter_upwards [D.closed_pairs.isOpen_compl.mem_nhds h] with w hw
    exact ite_eq_right hw
  refine ⟨⟨f, hf⟩, ?_⟩
  ext z
  change z.1 = z.2 ↔ f z = 0
  by_cases h : z ∈ D.pairs
  · rw [show f z = 1 from ite_eq_left h]
    exact iff_of_false h.2 one_ne_zero
  rw [show f z = d z from ite_eq_right h]
  exact ⟨fun e ↦ dist_eq_zero.mpr (congrArg D.code e),
    fun he ↦ Classical.byContradiction fun hn ↦ h ⟨dist_eq_zero.mp he, hn⟩⟩

theorem regular_diagonal :
    ∃ U : ℕ → Set (D.Space × D.Space),
      (∀ n, IsOpen (U n) ∧ diagonal D.Space ⊆ U n) ∧
        (⋂ n, closure (U n)) = diagonal D.Space := by
  obtain ⟨f, hf⟩ := D.zero_diagonal
  let V (n : ℕ) := {z | |f z| < 1 / ((n : ℝ) + 1)}
  have h (n : ℕ) : diagonal D.Space ⊆ V n := by
    intro z hz
    have he : f z = 0 := hf.subset hz
    change |f z| < _
    rw [he, abs_zero]
    positivity
  refine ⟨V, fun n ↦ ⟨isOpen_lt f.continuous.abs continuous_const, h n⟩,
    Subset.antisymm ?_ (subset_iInter fun n ↦ (h n).trans subset_closure)⟩
  intro z hz
  rw [hf]
  by_contra hn
  obtain ⟨n, hl⟩ := exists_nat_one_div_lt (abs_pos.mpr (show f z ≠ 0 from hn))
  exact hl.not_ge (closure_minimal (show V n ⊆ {x | |f x| ≤ 1 / ((n : ℝ) + 1)}
    from fun x e ↦ show |f x| ≤ _ from (show |f x| < 1 / ((n : ℝ) + 1) from e).le)
      (isClosed_le f.continuous.abs continuous_const)
      (mem_iInter.mp hz n))

end TopologyByExample.IsolatedTwins.Data
