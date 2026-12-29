/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.HomologyTable

/-!
# Checking the boundary matrix of tetrahedra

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

theorem level_ok_4 : cert.levelOK 4 = true := by decide +kernel

theorem rows_ok_4_0 : cert.rowsOK 4 0 400 = true := by decide +kernel

theorem rows_ok_4_1 : cert.rowsOK 4 400 140 = true := by decide +kernel

theorem rows_ok_4_upto_1 : cert.rowsOK 4 0 540 = true :=
  FCert.rowsOK_join rows_ok_4_0 rows_ok_4_1 rfl rfl

theorem rows_ok_4 : cert.rowsOK 4 0 540 = true :=
  rows_ok_4_upto_1

end Free80

end TopologyByExample.FinitePoset.HomologyCert
