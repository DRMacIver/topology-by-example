/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ProjectiveParity.Square
public import TopologyByExample.Spaces.ProjectiveParity.Triple
public import TopologyByExample.Theorems.OmegaLindelofPowers

/-!
# The sum has non-Lindelöf cube

Each projection is a retract of the sum. The cube therefore
maps continuously onto the non-Lindelöf mixed product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveParity

open SuslinLine

open ProjectiveFree ProjectiveTree OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

namespace Family

variable (P : Family)

/-- Collapse all other summands to a chosen point of this projection. -/
def retract (i : Fin 3) (x : P.SumSpace) : P.X i :=
  if h : x.1 = i then h ▸ x.2 else Classical.choice inferInstance

/-- The retraction fixes its own summand. -/
theorem retract_mk (i : Fin 3) (x : P.X i) : P.retract i ⟨i,x⟩ = x :=
  dite_eq_left rfl

/-- Retraction onto a summand is continuous. -/
theorem continuous_retract (i : Fin 3) : Continuous (P.retract i) := by
  refine continuous_sigma_iff.mpr fun j ↦ ?_
  by_cases h : j = i
  · subst j
    simp only [P.retract_mk]
    exact continuous_id
  simp only [retract,h,dite_eq_right,not_false_eq_true]
  exact continuous_const

/-- The cube fails to be Lindelöf. -/
theorem not_lindelof_cube : ¬ LindelofSpace (Fin 3 → P.SumSpace) := by
  intro h
  let g (x : Fin 3 → P.SumSpace) : P.Triple := fun i ↦ P.retract i (x i)
  have hg : Continuous g :=
    continuous_pi fun i ↦ (P.continuous_retract i).comp (continuous_apply i)
  have hs : Surjective g := fun y ↦ ⟨fun i ↦ ⟨i,y i⟩,funext fun i ↦ P.retract_mk i _⟩
  exact P.not_lindelof_triple (isLindelof_univ_iff.mp ((range_eq_univ.mpr hs) ▸
    isLindelof_range hg))

/-- Some open omega-cover has no countable omega-subcover. -/
theorem not_omega : ¬ CoverGames.CountableSubcover .omega P.SumSpace :=
  fun h ↦ P.not_lindelof_cube (h.lindelof_pi _)

end Family

end TopologyByExample.ProjectiveParity
