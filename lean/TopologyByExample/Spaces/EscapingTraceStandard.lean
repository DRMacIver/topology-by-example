/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceAdapted
public import TopologyByExample.Spaces.EscapingTraceCoding
public import TopologyByExample.Spaces.EscapingTraceUnsplit
public import TopologyByExample.Cardinals.Basic

/-!
# Extensions at two weight bounds

Below the splitting number one may sample a fixed dense sequence.
Under CH the simultaneous assignment works for every nonempty
space of weight at most the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Cardinal Cardinals CardinalCharacteristics TopologicalSpace

variable {X : Type} [TopologicalSpace X] [Nonempty X]

theorem choose_ch (hc : continuum.{0} = ℵ₁) (h : weight X ≤ continuum) :
    ∃ M : Data X, #M.core.base ≤ continuum ∧ M.Adapted := by
  obtain ⟨B, hb, hs⟩ := (weight_le_iff aleph0_le_continuum).mp h
  exact adapted hb hs aleph0_le_continuum fun _ hd hl ↦ code_ch hc hd (hl.trans_eq hc)

theorem choose_small [SeparableSpace X] (h : weight X < splittingNumber) :
    ∃ M : Data X, #M.core.base ≤ weight X ∧ M.Adapted := by
  obtain ⟨B, hb, hs⟩ := exists_basis_mk_le_weight X
  exact adapted hb hs (aleph0_le_weight X) fun _ hd hl ↦ code_small hd (hl.trans_lt h)

variable (X) [SecondCountableTopology X]

theorem choose_second : ∃ M : Data X, #M.core.base ≤ ℵ₀ ∧ M.Adapted := by
  have hw : weight X = ℵ₀ := weight_eq_aleph0_iff.mpr inferInstance
  simpa only [hw] using choose_small (hw.trans_lt aleph0_lt_splittingNumber)

/-- A fixed adapted choice for any nonempty second countable space. -/
def standard : Data X := (choose_second X).choose

theorem standard_adapted : (standard X).Adapted := (choose_second X).choose_spec.2

end TopologyByExample.EscapingTraces
