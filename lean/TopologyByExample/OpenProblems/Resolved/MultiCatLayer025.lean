/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Theorems.PContinuumPointHomogeneity

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer025`

DAG-level domain-clustered bundle of 1 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: RudinPContinuumPointsCh.lean
section _Consolidated_001

/-!
# Rudin: under CH, any two `P_𝔠`-points of `ℕ*` are autohomeomorphic

Under CH the `P_𝔠`-points of `ℕ*` are its P-points, and W. Rudin proved that any two P-points of
`ℕ*` are related by an autohomeomorphism. The main library proves this
(`StoneCechRemainder.exists_homeomorph_of_pContinuumPoint_of_ch`), which gives the statement of
TBE-OP-2557 in any model of CH (certified by `TopologyByExample.Forcing.chIndependentOfZFC`).

The same theorem refutes the statement of TBE-OP-3000 under CH (`not_op3000_of_ch`); that problem
is not credited here.

This is a formalization of a published result and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.RudinPContinuumPointsCh

/-- TBE-OP-2557: under CH, any two `P_𝔠`-points of `ℕ*` are related by an autohomeomorphism. -/
theorem op2557 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Opit1SetTheoretic.HartVanMillMaNotChPcPointsAutohomeo := fun _ _ hp hq ↦
  StoneCechRemainder.exists_homeomorph_of_pContinuumPoint_of_ch hCH hp hq

/-- Under CH the statement of TBE-OP-3000 fails: no two `P_𝔠`-points of `ℕ*` are of different
types. -/
theorem not_op3000_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ EncyclopediaAndHandbook.MaImpliesTwoNonAutohomeoPcPointsOmegaStar := by
  rintro ⟨p, q, hp, hq, h⟩
  obtain ⟨e, he⟩ := StoneCechRemainder.exists_homeomorph_of_pContinuumPoint_of_ch hCH hp hq
  exact h e he

end TopologyByExample.OpenProblems.Solutions.RudinPContinuumPointsCh

end

end _Consolidated_001
