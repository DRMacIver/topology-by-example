/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWStar
public import TopologyByExample.Theorems.LocalCoverObstructions
import Mathlib.Tactic.TypeStar

/-!
# Local covering obstructions at the centre of a CW star

A point on each open spoke can be chosen in any prescribed
neighbourhood of the centre. The weak topology makes the set of
chosen points closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.CWStar

variable {ι : Type*}

private theorem closed_marks (r : ι → Ioc (0 : ℝ) 1) :
    IsClosed (range fun i ↦ pt i (r i)) := by
  apply (isClosed_iff _).mpr
  intro i
  refine ((Set.finite_singleton (⟨(r i).val, (r i).property.1.le,
    (r i).property.2⟩ : Set.Icc (0 : ℝ) 1)).subset ?_).isClosed
  rintro t ⟨j, he⟩
  by_cases ht : t.val = 0
  · simp [spoke, ht] at he
  have hpos : 0 < t.val := lt_of_le_of_ne t.property.1 (Ne.symm ht)
  rw [spoke_of_pos _ hpos] at he
  obtain ⟨rfl, h⟩ := pt.inj he
  exact Subtype.ext (congrArg (fun z : Ioc (0 : ℝ) 1 ↦ z.val) h.symm)

/-- No uncountable CW star has a Lindelöf or ccc neighbourhood at the centre. -/
theorem local_obstructions [Uncountable ι] :
    ¬ LocallyLindelofSpace (CWStar ι) ∧ ¬ LocallyCCCSpace (CWStar ι) := by
  apply not_local_of_closed_transversals center _ isOpen_openSpoke
  · rintro i j _ ⟨r, rfl⟩ ⟨s, he⟩
    exact (pt.inj he).1
  intro U ho hp
  obtain ⟨δ, hδ, hu⟩ := exists_starNbhd_subset ho hp
  let r (i : ι) : Ioc (0 : ℝ) 1 :=
    ⟨min (δ i / 2) 1, lt_min (half_pos (hδ i)) zero_lt_one, min_le_right _ _⟩
  refine ⟨_, closed_marks r, fun i ↦ ⟨hu ?_, _, rfl⟩⟩
  exact lt_of_le_of_lt (min_le_left _ _) (half_lt_self (hδ i))

/-- The uncountable star detects both failures. -/
theorem uncountable_local_obstructions :
    ¬ LocallyLindelofSpace UncountableStar ∧ ¬ LocallyCCCSpace UncountableStar :=
  local_obstructions

end TopologyByExample.CWStar
