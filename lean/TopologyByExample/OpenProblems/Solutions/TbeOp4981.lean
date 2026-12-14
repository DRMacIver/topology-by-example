/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.Theorems.CWWhiteheadContractible

/-!
# Resolution of TBE-OP-4981

By Whitehead's theorem for finite CW-complexes
(`CWComplexes.cw_compact_simplyConnected_aspherical_contractible`), every compact, simply
connected, aspherical CW-complex is contractible.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

open FrontierMined in
/-- Resolution of `TBE-OP-4981`: no compact simply connected aspherical CW-complex fails to
be contractible. -/
theorem tbe_op_4981 :
    ¬ CompactConnectedCwComplexesRowMUA3x020NotContractibleAndSimplyConnectedAnH573429 := by
  rintro ⟨X, tX, hAsph, hComp, _, hNotContr, hCW, hSC⟩
  exact hNotContr (@CWComplexes.cw_compact_simplyConnected_aspherical_contractible
    X tX hCW hComp hSC hAsph)

end TopologyByExample.OpenProblems.Solutions
