/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.Theorems.CWWhiteheadContractible

/-!
# Resolution of TBE-OP-4991

By Whitehead's theorem for finite CW-complexes
(`CWComplexes.cw_compact_simplyConnected_aspherical_acyclic`), every compact, simply
connected, aspherical CW-complex is contractible and therefore integrally acyclic.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

open FrontierMined in
/-- Resolution of `TBE-OP-4991`: no compact simply connected aspherical CW-complex fails to
be integrally acyclic. -/
theorem tbe_op_4991 :
    ¬ CompactConnectedCwComplexesRowMUA3x030SimplyConnectedAndAsphericalAndNotAcyclic := by
  rintro ⟨X, tX, hNotAcyc, hAsph, hComp, _, hCW, hSC⟩
  exact hNotAcyc (@CWComplexes.cw_compact_simplyConnected_aspherical_acyclic
    X tX hCW hComp hSC hAsph)

end TopologyByExample.OpenProblems.Solutions
