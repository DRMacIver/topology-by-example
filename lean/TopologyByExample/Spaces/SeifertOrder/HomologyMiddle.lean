/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.HomologyTable

/-!
# Checking the boundary matrix of triangles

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

theorem level_ok_3 : cert.levelOK 3 = true := by decide +kernel

theorem rows_ok_3_0 : cert.rowsOK 3 0 400 = true := by decide +kernel

theorem rows_ok_3_1 : cert.rowsOK 3 400 400 = true := by decide +kernel

theorem rows_ok_3_2 : cert.rowsOK 3 800 280 = true := by decide +kernel

theorem rows_ok_3_upto_1 : cert.rowsOK 3 0 800 = true :=
  FCert.rowsOK_join rows_ok_3_0 rows_ok_3_1 rfl rfl

theorem rows_ok_3_upto_2 : cert.rowsOK 3 0 1080 = true :=
  FCert.rowsOK_join rows_ok_3_upto_1 rows_ok_3_2 rfl rfl

theorem rows_ok_3 : cert.rowsOK 3 0 1080 = true :=
  rows_ok_3_upto_2

end Free80

end TopologyByExample.FinitePoset.HomologyCert
