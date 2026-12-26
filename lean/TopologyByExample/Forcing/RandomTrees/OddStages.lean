/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionPromise.SouslinFree
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The forcing with promises at the odd stages

If another iterand alternates with the forcing with promises and is used at the even stages, among
them all limit stages, then the forcing with promises is used at the odd stages. These are cofinal,
so all promises are met.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel ProperIteration

variable {κ : ZFSet.{u}}

/-- The odd ordinals below `κ`. -/
noncomputable def odds (κ : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (· ∉ evens κ) κ

theorem mem_odds {β : ZFSet.{u}} : β ∈ odds κ ↔ β ∈ κ ∧ β ∉ evens κ := ZFSet.mem_sep

/-- The set of odd ordinals belongs to every model containing `κ`. -/
theorem odds_mem {V : Set ZFSet.{u}} [TransitiveModel V] (hκ : κ ∈ V) : odds κ ∈ V := by
  have he := evens_mem hκ
  exact sep_mem_of_definable (by zfdef) hκ

/-- When another iterand alternates with the forcing with promises, the latter is used at the odd
stages. -/
theorem promiseStages_alternate_odd {M : CTM.{u}} (hκ : aleph2In M.carrier ∈ M.carrier)
    (ho : ZFSet.IsOrdinal (aleph2In M.carrier)) (A : CSIterSpec M (aleph2In M.carrier)) :
    PromiseStages (alternate A (promiseSpec M hκ ho)) (odds (aleph2In M.carrier)) := by
  refine .of_eq (supplies_promise M hκ ho) (odds_mem hκ) (fun α hα ↦ ?_) fun β hβ ↦ ?_
  · obtain ⟨β, hβ, hαβ, he⟩ := (exists_even_odd hα).2
    exact ⟨β, hβ, mem_odds.mpr ⟨hβ, he⟩, hαβ⟩
  · simp only [alternate, mix, ite_eq_right (mem_odds.mp hβ).2, and_self]

end TopologyByExample.Forcing.PartitionPromise
