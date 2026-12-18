/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Theorems.GridProperties

/-!
# Isolated points in Stone–Čech compactifications of discrete spaces

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set

namespace TopologyByExample

/-- The clopen corresponding to a singleton isolates its principal ultrafilter. -/
theorem hasIsolatedPoint_ultrafilter (X : Type) [Nonempty X] :
    HasIsolatedPoint (Ultrafilter X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  refine ⟨pure x, ?_⟩
  have he : ({pure x} : Set (Ultrafilter X)) = {u | {x} ∈ u} := by
    ext u
    exact ⟨by rintro rfl; exact Ultrafilter.mem_pure.mpr rfl,
      fun hu ↦ Ultrafilter.eq_of_le (Filter.le_pure_iff.2 hu)⟩
  rw [he]
  exact ultrafilter_isOpen_basic _

/-- The Stone–Čech compactification of the discrete continuum has isolated points. -/
theorem StoneCechUncountable.hasIsolatedPoint : HasIsolatedPoint StoneCechUncountable.Space :=
  hasIsolatedPoint_ultrafilter ℝ

/-- The Stone–Čech compactification of discrete ω₁ has isolated points. -/
theorem StoneCechOmegaOne.hasIsolatedPoint : HasIsolatedPoint StoneCechOmegaOne.Space :=
  hasIsolatedPoint_ultrafilter OmegaOne

end TopologyByExample
