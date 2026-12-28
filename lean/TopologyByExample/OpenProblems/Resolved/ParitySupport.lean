/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
import TopologyByExample.OpenProblems.DefinitionBridges
import TopologyByExample.Theorems.ParitySupport

/-!
# Failure of σ-compact separation for Hurewicz sets

A parity perturbation of a bounding scale gives a Hurewicz subset of
a Borel set of reals admitting no intermediate σ-compact set under CH.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved

open SelectionAndReals CardinalCharacteristics

/-- Under CH, TBE-OP-0395 has a negative answer. -/
public theorem not_op0395_of_ch (hCH : continuum.{0} = aleph 1) :
    ¬HurewiczSubsetOfBorelSeparatedBySigmaCompact := by
  intro h
  have hb : CardinalCharacteristics.boundingNumber = 𝔠 :=
    boundingNumber_le_continuum.antisymm (hCH.le.trans aleph_one_le_boundingNumber)
  obtain ⟨X, B, hborel, hsub, -, hx, -, hn⟩ :=
    ScaleSets.Parity.exists_no_sigmaCompact_hull hb
  suffices ∃ K : ℕ → Set ℝ, (∀ n, IsCompact (K n)) ∧ X ⊆ ⋃ n, K n ∧ ⋃ n, K n ⊆ B by
    obtain ⟨K, hk, hXK, hKB⟩ := this
    exact hn K (fun n ↦ (hk n).isClosed) hKB hXK
  refine h X B ?_ hsub (isHurewiczSpace_iff_hurewicz.mpr hx)
  intro S ho hc hu
  let M : MeasurableSpace ℝ := {
    MeasurableSet' := fun U ↦ U ∈ S
    measurableSet_empty := ho _ isOpen_empty
    measurableSet_compl := hc
    measurableSet_iUnion := hu }
  have hle : borel ℝ ≤ M := MeasurableSpace.generateFrom_le fun V hv ↦ ho V hv
  exact hle B hborel

end TopologyByExample.OpenProblems.Resolved
