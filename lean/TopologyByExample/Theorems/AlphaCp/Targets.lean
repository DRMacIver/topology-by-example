/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaChoice.Cutoffs
public import TopologyByExample.Theorems.AlphaCp.Envelope
public import Mathlib.Topology.Metrizable.Basic
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Pointwise convergence with arbitrary pseudometrizable target

A common rate for the whole error sequence supplies an upper cone
of good diagonals. A rate on a subsequence supplies one good diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

open Alpha SelectionPrinciples

variable {X Y : Type*} [TopologicalSpace X]

private theorem of_accuracy [PseudoMetricSpace Y] {z : PointwiseFunctionSpace X Y}
    {u : ℕ → PointwiseFunctionSpace X Y}
    (h : ∀ x, ∀ᶠ i in atTop, dist ((u i).toFun x) (z.toFun x) < accuracy i) :
    Tendsto u atTop (𝓝 z) := by
  refine isEmbedding_toFun.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun x ↦
    Metric.tendsto_nhds.mpr fun ε he ↦ ?_)
  filter_upwards [h x, accuracy_tendsto.eventually_lt_const he] with i hi hε
  exact hi.trans hε

variable [TopologicalSpace Y] [PseudoMetrizableSpace Y]

/-- Quasinormal convergence gives α₁ for all pseudometrizable targets. -/
theorem one_of_qn (h : QN X) : Space .one (PointwiseFunctionSpace X Y) := by
  let := pseudoMetrizableSpacePseudoMetric Y
  refine ⟨fun z ↦ one_iff_cone.mpr fun s hs ↦ ?_⟩
  obtain ⟨f, hf, he⟩ := exists_envelope hs
  obtain ⟨d, hd⟩ := he id strictMono_id (h f hf)
  refine ⟨d, fun g hg ↦ of_accuracy fun x ↦ ?_⟩
  filter_upwards [hd x, hg] with i hi hi'
  exact hi _ hi'

/-- Weak quasinormal convergence gives α₂ for all pseudometrizable targets. -/
theorem two_of_wqn (h : wQN X) : Space .two (PointwiseFunctionSpace X Y) := by
  let := pseudoMetrizableSpacePseudoMetric Y
  refine ⟨fun z ↦ two_iff_diagonal.mpr fun s hs ↦ ?_⟩
  obtain ⟨f, hf, he⟩ := exists_envelope hs
  obtain ⟨φ, hφ, hq⟩ := h f hf
  obtain ⟨d, hd⟩ := he φ hφ hq
  exact ⟨φ ∘ d, of_accuracy fun x ↦ (hd x).mono fun i hi ↦ hi _ le_rfl⟩

end TopologyByExample.PointwiseFunctionSpace
