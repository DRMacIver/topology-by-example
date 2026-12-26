/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.WideChain
public import TopologyByExample.Forcing.Layer029
import TopologyByExample.Forcing.CompactnessFails.WideLevels
import TopologyByExample.Forcing.Examples.ModelProfiles
import all TopologyByExample.Forcing.SplittingCompacta.LargeCohen

/-!
# Proper stages of an iteration of length ω₃

For iterands on ω₁ the finite conditions before any proper stage form a set
of size at most ℵ₂.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Frame

open TransitiveModel

variable {M : CTM.{u}} {I : Frame M.carrier}

/-- A proper initial segment has at most ℵ₂ conditions. -/
theorem conds_le_aleph2 (hW : I.W = aleph1In M.carrier) (hL : I.L = aleph3In M.carrier)
    {α : ZFSet.{u}} (hα : α ∈ I.L) :
    HasInjectionIn M.carrier (I.conds α) (aleph2In M.carrier) := by
  have hw : HasInjectionIn M.carrier I.W (aleph2In M.carrier) := by
    rw [hW]
    exact hasInjectionIn_of_subset aleph1In_mem
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)
  exact hasInjectionIn_finPartialFunsIn (trans I.L_mem hα) I.W_mem aleph2In_mem
    isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
    (hasInjectionIn_of_mem_cardSuccIn aleph2In_mem (show α ∈ aleph3In M.carrier from hL ▸ hα)) hw

end TopologyByExample.Forcing.Frame
