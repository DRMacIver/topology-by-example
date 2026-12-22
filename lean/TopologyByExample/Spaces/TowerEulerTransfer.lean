/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CircleTowerHomology
public import TopologyByExample.Theorems.HomologyLocalization
import all TopologyByExample.Spaces.CircleTowerEuler

/-!
# First Betti number for spaces with the first homology of the circle tower

The tower has rational rank one in degree one. Localization transfers this
calculation through any isomorphism on integral first homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CircleTower

/-- A space with the first integral homology of the circle tower has first Betti number one. -/
theorem rational_one {Y : Type} [TopologicalSpace Y]
    (h : Nonempty (SingularHomology ℤ Y 1 ≃ₗ[ℤ] SingularHomology ℤ Space 1)) :
    Nonempty (SingularHomology ℚ Y 1 ≃ₗ[ℚ] ℚ) := by
  obtain ⟨e⟩ := h
  obtain ⟨i⟩ := rank_one
  exact ⟨(CWComplexes.rationalHomologyEquivOfIntegral 0 e).trans i⟩

end TopologyByExample.CircleTower
