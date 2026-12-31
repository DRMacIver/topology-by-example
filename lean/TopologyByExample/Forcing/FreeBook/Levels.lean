/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.StageReflect
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The sequence of intermediate power sets

For a fixed set in the ground, all its intermediate power sets can be
tabulated in the final extension. Membership is the definable test on
names with a given support bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBook

open TransitiveModel StageReflect

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {H : Set ZFSet.{u}}
  {X : ZFSet.{u}}

/-- The fixed domain may be as large as desired. At any later level an earlier
entry belongs to the later stage model. -/
theorem exists_levels (hh : IsGeneric (full S) H) (hX : X ∈ M.carrier) :
    ∃ D ∈ (finalModel hh).carrier, ∀ α (hα : α ∈ aleph2In M.carrier),
      (∀ x, x ⊆ X → x ∈ (stage hh hα).carrier → x ∈ apply D α) ∧
      ∀ β (hβ : β ∈ aleph2In M.carrier), α ⊆ β → ∀ x ∈ apply D α, x ∈ (stage hh hβ).carrier := by
  let V := (finalModel hh).carrier
  let F (α : ZFSet.{u}) := ZFSet.sep (fun x ↦ Appears S H X x α) (powersetIn V X)
  have hx := ground_subset hh hX
  have ha := appears_def hh hX
  have hdef : Definable2 V fun α x ↦ x = F α := by unfold F; zfdef [ha]
  have hm (α) (hα : α ∈ aleph2In M.carrier) : F α ∈ V := by
    have hα' := ground_subset hh (trans aleph2In_mem hα)
    exact sep_mem_of_definable (P := fun x ↦ Appears S H X x α) (by zfdef [ha]) (powersetIn_mem hx)
  obtain ⟨D, hD, -, -, he⟩ := mkFuncIn_mem (ground_subset hh aleph2In_mem) hm hdef
  refine ⟨D, hD, fun α hα ↦ ?_⟩
  rw [he _ hα]
  constructor
  · intro x hs hm
    exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn hx).mpr ⟨stage_subset hh hα hm, hs⟩,
      (appears_iff hh hα hX hs).mpr hm⟩
  · intro β hβ hsub x hx'
    obtain ⟨hm, h⟩ := ZFSet.mem_sep.mp hx'
    exact (appears_iff hh hβ hX ((mem_powersetIn hx).mp hm).2).mp (h.mono hsub)

end TopologyByExample.Forcing.FreeBook
