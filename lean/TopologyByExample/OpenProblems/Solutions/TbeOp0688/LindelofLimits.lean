/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Order.Filter.Cocardinal
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Ultrafilter

/-!
# Joint ultrafilter limits over an interval and a Lindelöf space

For every map `f` from the reals to a Lindelöf space there is an ultrafilter on `ℝ`, containing
no singleton and converging in the usual topology to a point of `[0, 1]`, along which `f`
converges. It is obtained by refining the cocountable filter on `[0, 1]`, which is closed under
countable intersections. This is a helper for TBE-OP-0688.

The argument and the Lean proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by
Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0688

/-- A map from the reals to a Lindelöf space converges along a free ultrafilter which
also converges in the usual topology of the real line. -/
theorem exists_joint_limit {Y : Type} [TopologicalSpace Y] [LindelofSpace Y] (f : ℝ → Y) :
    ∃ (F : Ultrafilter ℝ) (a : ℝ) (y : Y), (F : Filter ℝ) ≤ 𝓝 a ∧
      Tendsto f F (𝓝 y) ∧ ∀ x : ℝ, ({x}ᶜ : Set ℝ) ∈ (F : Filter ℝ) := by
  let K := Icc (0 : ℝ) 1
  let L := (cocountable : Filter ℝ) ⊓ 𝓟 K
  have : NeBot L := by
    apply frequently_mem_iff_neBot.mp
    intro h
    have hc := mem_cocountable.mp (show Kᶜ ∈ cocountable from h)
    have hc' : K.Countable := by simpa using hc
    norm_num [K] at hc'
  have : CountableInterFilter (cocountable : Filter ℝ) := by
    exact ⟨fun s hs h => mem_cocountable.mpr (by
      rw [compl_sInter, sUnion_image]
      exact hs.biUnion (fun t ht => mem_cocountable.mp (h t ht)))⟩
  obtain ⟨y, -, hy⟩ := isLindelof_univ (f := map f L) (by simp)
  obtain ⟨F, hF, hfy⟩ := mapClusterPt_iff_ultrafilter.mp (show MapClusterPt y L f from hy)
  obtain ⟨a, -, ha⟩ := isCompact_Icc.ultrafilter_le_nhds F (hF.trans inf_le_right :
    (F : Filter ℝ) ≤ 𝓟 K)
  exact ⟨F, a, y, ha, hfy, fun x => (hF.trans inf_le_left)
    (mem_cocountable.mpr (by simp))⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0688
