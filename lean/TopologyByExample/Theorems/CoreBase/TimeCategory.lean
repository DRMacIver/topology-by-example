/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreBase.TimeExtension
public import TopologyByExample.Theorems.CoreBase.GridBaire

/-!
# Category of time extensions

Every specialization in the grid preserves time. It therefore lifts
with the extra coordinate held fixed, regardless of its topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.CoreBase.TimeExtension

variable {F Z : Type} [TopologicalSpace F] [TopologicalSpace Z] (E : TimeExtension Z)
  {v : F × Grid} {P C Q : Bool}

private theorem category :
    ¬BaireSpace (E.Space v P C Q) ∧ (¬IsMeagre (univ : Set (E.Space v P C Q)) ↔ Q = true) := by
  refine CoreBase.Space.category_of_projection E.continuous_proj E.continuous_incl
    (fun _ ↦ rfl) ?_ ?_
  · intro x y hy
    have hm : x.val.2 ∈ E.fibre y.time := by
      rw [CoreBase.Space.spec_time hy]
      exact x.property
    exact ⟨⟨(y, x.val.2), hm⟩, (subtype_specializes_iff _ _).mpr (hy.prod specializes_rfl), rfl⟩
  · intro x hQ h3
    exact E.whisker_unique hQ h3 rfl

/-- The open region below time one is meagre in every extension. -/
theorem not_baire : ¬BaireSpace (E.Space v P C Q) :=
  E.category.1

/-- The extension is of second category precisely when the final interval is present. -/
theorem second_category_iff : ¬IsMeagre (univ : Set (E.Space v P C Q)) ↔ Q = true :=
  E.category.2

end TopologyByExample.CoreBase.TimeExtension
