/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Ring.Rat
public import Mathlib.Data.Fin.VecNotation

/-!
# Four directions in three dimensions

Use the first, second and fourth vectors as a basis. The relation between
the vectors counts the fourth one twice.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.CWFrame

/-- Coordinates of the four sphere classes in the chosen basis. -/
@[expose] public def vector (i : Fin 4) : Fin 3 → ℚ :=
  ![![1, 0, 0], ![0, 1, 0], ![-1, -1, -2], ![0, 0, 1]] i

end TopologyByExample.CWFrame
