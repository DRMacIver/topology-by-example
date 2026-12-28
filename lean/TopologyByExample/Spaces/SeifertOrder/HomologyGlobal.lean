/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.HomologyTable

/-!
# Checking the lists of chains in all dimensions

The data and checks for the eighty-vertex complex come from the archived
finite-space computation. The homology calculation is split by chain length.

The original work was written by Codex (OpenAI's AI model) and Claude
(Anthropic's AI model) working under the direction of David R. MacIver.
The split into modules was made by Codex under the same direction.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FinitePoset.HomologyCert

open Code

set_option maxRecDepth 8192

namespace Free80

theorem top_ok : topOK code (llen cert.levels) = true := by decide +kernel

theorem valid_ok : lall (validT code) (allTuples code) = true := by decide +kernel

theorem bcells_ok : Nat.beq (llen (cert.lvl 0).bcells) 0 = true := by decide +kernel

theorem tuples_ok_0 : tuplesOK code (cert.lvl (0 - 1)) (cert.lvl 0) 0 = true := by
  decide +kernel

theorem tuples_ok_1 : tuplesOK code (cert.lvl (1 - 1)) (cert.lvl 1) 1 = true := by
  decide +kernel

theorem tuples_ok_2 : tuplesOK code (cert.lvl (2 - 1)) (cert.lvl 2) 2 = true := by
  decide +kernel

theorem tuples_ok_3 : tuplesOK code (cert.lvl (3 - 1)) (cert.lvl 3) 3 = true := by
  decide +kernel

theorem tuples_ok_4 : tuplesOK code (cert.lvl (4 - 1)) (cert.lvl 4) 4 = true := by
  decide +kernel

theorem tuples_upto_1 : allBelow 1 (fun L ↦ tuplesOK code (cert.lvl (L - 1)) (cert.lvl L) L) =
    true :=
  allBelow_succ tuples_ok_0 allBelow_zero

theorem tuples_upto_2 : allBelow 2 (fun L ↦ tuplesOK code (cert.lvl (L - 1)) (cert.lvl L) L) =
    true :=
  allBelow_succ tuples_ok_1 tuples_upto_1

theorem tuples_upto_3 : allBelow 3 (fun L ↦ tuplesOK code (cert.lvl (L - 1)) (cert.lvl L) L) =
    true :=
  allBelow_succ tuples_ok_2 tuples_upto_2

theorem tuples_upto_4 : allBelow 4 (fun L ↦ tuplesOK code (cert.lvl (L - 1)) (cert.lvl L) L) =
    true :=
  allBelow_succ tuples_ok_3 tuples_upto_3

theorem tuples_upto_5 : allBelow 5 (fun L ↦ tuplesOK code (cert.lvl (L - 1)) (cert.lvl L) L) =
    true :=
  allBelow_succ tuples_ok_4 tuples_upto_4

theorem global_ok : cert.globalOK code = true :=
  Bool.and_intro (Bool.and_intro (Bool.and_intro top_ok valid_ok) bcells_ok) tuples_upto_5

end Free80

end TopologyByExample.FinitePoset.HomologyCert
