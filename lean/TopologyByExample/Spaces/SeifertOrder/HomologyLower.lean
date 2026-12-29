/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.HomologyTable

/-!
# Checking the boundary matrices through dimension one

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

theorem level_ok_0 : cert.levelOK 0 = true := by decide +kernel

theorem rows_ok_0_0 : cert.rowsOK 0 0 1 = true := by decide +kernel

theorem rows_ok_0 : cert.rowsOK 0 0 1 = true :=
  rows_ok_0_0

theorem level_ok_1 : cert.levelOK 1 = true := by decide +kernel

theorem rows_ok_1_0 : cert.rowsOK 1 0 80 = true := by decide +kernel

theorem rows_ok_1 : cert.rowsOK 1 0 80 = true :=
  rows_ok_1_0

theorem level_ok_2 : cert.levelOK 2 = true := by decide +kernel

theorem rows_ok_2_0 : cert.rowsOK 2 0 400 = true := by decide +kernel

theorem rows_ok_2_1 : cert.rowsOK 2 400 220 = true := by decide +kernel

theorem rows_ok_2_upto_1 : cert.rowsOK 2 0 620 = true :=
  FCert.rowsOK_join rows_ok_2_0 rows_ok_2_1 rfl rfl

theorem rows_ok_2 : cert.rowsOK 2 0 620 = true :=
  rows_ok_2_upto_1

end Free80

end TopologyByExample.FinitePoset.HomologyCert
