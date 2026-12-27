/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Analysis.Real.Cardinality

/-!
# Size and avoidance facts for the power construction

Countably many forbidden values can be avoided in any given open real interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.PengWuPowers

open Cardinal

theorem mk_omegaOne : #OmegaOne = aleph 1 := by
  change #(Ordinal.omega.{0} 1).ToType = _
  rw [Cardinal.mk_toType, Ordinal.card_omega]

theorem choose_interval {a b : ℝ} (hab : a < b) {s : Set ℝ} (hs : s.Countable) :
    ∃ x ∈ Ioo a b, x ∉ s := by
  by_contra! h
  have : Countable (Ioo a b) := (hs.mono h).to_subtype
  have hle : #(Ioo a b) ≤ ℵ₀ := mk_le_aleph0
  rw [mk_Ioo_real hab] at hle
  exact aleph0_lt_continuum.not_ge hle

end TopologyByExample.PengWuPowers
