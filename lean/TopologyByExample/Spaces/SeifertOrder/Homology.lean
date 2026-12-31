/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.Codes
public import TopologyByExample.Spaces.SeifertOrder.HomologyGlobal
public import TopologyByExample.Spaces.SeifertOrder.HomologyLower
public import TopologyByExample.Spaces.SeifertOrder.HomologyMiddle
public import TopologyByExample.Spaces.SeifertOrder.HomologyUpper
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Integral homology of the eighty-point order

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

theorem levels_upto_1 : allBelow 1 (fun L ↦ cert.levelOK L && cert.rowsOK L 0 (cert.lvl L).nl) =
    true :=
  allBelow_succ (Bool.and_intro level_ok_0 rows_ok_0) allBelow_zero

theorem levels_upto_2 : allBelow 2 (fun L ↦ cert.levelOK L && cert.rowsOK L 0 (cert.lvl L).nl) =
    true :=
  allBelow_succ (Bool.and_intro level_ok_1 rows_ok_1) levels_upto_1

theorem levels_upto_3 : allBelow 3 (fun L ↦ cert.levelOK L && cert.rowsOK L 0 (cert.lvl L).nl) =
    true :=
  allBelow_succ (Bool.and_intro level_ok_2 rows_ok_2) levels_upto_2

theorem levels_upto_4 : allBelow 4 (fun L ↦ cert.levelOK L && cert.rowsOK L 0 (cert.lvl L).nl) =
    true :=
  allBelow_succ (Bool.and_intro level_ok_3 rows_ok_3) levels_upto_3

theorem levels_upto_5 : allBelow 5 (fun L ↦ cert.levelOK L && cert.rowsOK L 0 (cert.lvl L).nl) =
    true :=
  allBelow_succ (Bool.and_intro level_ok_4 rows_ok_4) levels_upto_4

/-- All the checks. -/
theorem ok : cert.ok code = true :=
  Bool.and_intro global_ok levels_upto_5

theorem low_ok : lall Block.lowOK (cert.toCert code).blocks = true := by decide +kernel

theorem values : HomologyValues.ofCert (cert.toCert code) = ⟨false, false, true, true⟩ := by
  decide +kernel

/-- The homology values of the space. -/
theorem agrees : (⟨false, false, true, true⟩ : HomologyValues).Agrees code.Space :=
  values ▸ HomologyValues.agrees_ofCert (FCert.sound ok) low_ok

theorem same_order : code = SmallOrders.sphere := rfl

assert_standard_axioms agrees

end Free80

end TopologyByExample.FinitePoset.HomologyCert
