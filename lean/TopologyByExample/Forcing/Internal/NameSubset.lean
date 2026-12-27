/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Names.Basic

/-!
# Names for a smaller set of conditions

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- Names for a smaller set of conditions are names. -/
theorem isName_of_subset {P Q τ : ZFSet.{u}} (h : P ⊆ Q) (hτ : IsName P τ) : IsName Q τ := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with | _ o ih
  refine isName_iff.mpr fun z hz ↦ ?_
  obtain ⟨σ, p, rfl, hp, hσ⟩ := isName_iff.mp hτ z hz
  exact ⟨σ, p, rfl, h hp, ih σ.rank (hr ▸ rank_lt_of_pair_mem_left hz) hσ rfl⟩

end TopologyByExample.Forcing
