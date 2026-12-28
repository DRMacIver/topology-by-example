/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalTight
import TopologyByExample.Theorems.CompactHausdorffClasses

/-!
# Compact subspaces of spaces with a small diagonal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.SmallDiagonal

variable {X : Type*} [TopologicalSpace X]

/-- A copy of the Stone–Čech compactification of the natural numbers
obstructs the small diagonal property, even if the ambient space is
neither compact nor Hausdorff. -/
theorem not_containsBetaNat (h : SmallDiagonal X) : ¬ ContainsBetaNat X := by
  rintro ⟨f, hf⟩
  exact CompactHausdorff.not_countablyTight_ultrafilter_nat
    (countablyTight (of_injective hf.continuous hf.injective h))

end TopologyByExample.SmallDiagonal
