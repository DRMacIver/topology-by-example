/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteTorus.Rational
public import TopologyByExample.Spaces.CofiniteTorus.Puncture
public import TopologyByExample.Theorems.CofiniteTorus.Strip
public import TopologyByExample.Theorems.CofiniteTorus.Projection
import TopologyByExample.Theorems.HomeomorphInvariance
import Mathlib.Topology.Connected.LocallyConnected

/-!
# The rational cofinite mapping torus before and after a puncture

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CofiniteTorus

private theorem rational_crowded (x : ℚ) : ¬IsOpen {x} := by
  intro ho
  have he := Rat.interior_compact_eq_empty (isCompact_singleton (x := x))
  rw [ho.interior_eq] at he
  exact (singleton_nonempty _).ne_empty he

private theorem puncture_strip :
    strip half ℕ univ ⊆ ({Space.vertex 0} : Set Rational)ᶜ := by
  rintro (x | ⟨x, i⟩) hx
  · exact False.elim hx
  · simp

/-- The torus fails local connectedness on its open strip. -/
theorem not_locallyConnected : ¬LocallyConnectedSpace Rational := by
  intro h
  have e := Homeomorph.Set.univ Rational
  exact not_locallyConnected_strip rational_crowded (subset_univ _)
    ((Homeomorph.locallyConnectedSpace_iff e).mpr h)

/-- The strip still witnesses failure of local connectedness after the puncture. -/
theorem not_locallyConnected_punctured : ¬LocallyConnectedSpace Punctured :=
  not_locallyConnected_strip rational_crowded puncture_strip

/-- Regular open sets cannot distinguish different unmarked heights. -/
theorem not_semiregular : ¬SemiregularSpace Rational := by
  intro h
  have e := Homeomorph.Set.univ Rational
  exact not_semiregular_strip (subset_univ _)
    ((Homeomorph.semiregularSpace_iff e).mpr h)

/-- The puncture leaves the obstruction to semiregularity intact. -/
theorem not_semiregular_punctured : ¬SemiregularSpace Punctured :=
  not_semiregular_strip puncture_strip

end TopologyByExample.CofiniteTorus
