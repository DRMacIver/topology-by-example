/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GoodUltrafilters.Lift

/-!
# A regular good ultrafilter on each infinite set

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints LinkedFilters

/-- Every infinite set carries an ultrafilter which refines arbitrary
families of demands indexed by its finite subsets and contains the sets
specified by finite lists. -/
theorem regular_good (I : Type) [Infinite I] :
    ∃ p : Ultrafilter I, Good p I ∧
      ∃ H : I → Finset I, ∀ i, {j | i ∈ H j} ∈ p := by
  obtain ⟨p, hr, hg⟩ := exists_regular_good I
  exact ⟨p.val, hg I le_rfl, hr⟩

end

end TopologyByExample.StarUltrafilters
