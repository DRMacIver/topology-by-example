/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanAll
public import TopologyByExample.Spaces.TransversalFanSize
public import TopologyByExample.Theorems.TinyBundle067

/-!
# The size and weight of the fan of countable transversals

Short node codes and first countability give the required bound on the weight.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Data

open Cardinal

variable {K : Type} {M : Data K}

theorem ShortCodes.weight (h : M.ShortCodes) (hk : #K ≤ 𝔠) :
    WeightAtMostContinuum M.Space :=
  firstCountable_cardAtMostContinuum_weightAtMostContinuum (h.upper hk)

theorem allCountable_short (K : Type) : (allCountable K).ShortCodes :=
  Or.inl fun u ↦ u.mem_level.2

theorem allCountable_weight : WeightAtMostContinuum (allCountable ℝ).Space :=
  (allCountable_short ℝ).weight mk_real.le

end TopologyByExample.TransversalFans.Data
