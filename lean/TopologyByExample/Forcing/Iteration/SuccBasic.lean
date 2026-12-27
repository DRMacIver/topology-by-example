/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily

/-!
# A successor stage and its associated two-step forcing

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace CSIterSucc

/-- A generic filter on a successor in a countable support iteration. -/
structure Stage where
  /-- Ground model. -/
  M : CTM.{u}
  /-- Length of the iteration. -/
  κ : ZFSet.{u}
  /-- Iteration data. -/
  S : CSIterSpec M κ
  /-- Last coordinate. -/
  α : ZFSet.{u}
  /-- The coordinate lies below the length of the iteration. -/
  hα : α ∈ κ
  /-- The successor gives an allowed length. -/
  hi : insert α α ∈ insert κ κ
  /-- Filter in the successor forcing. -/
  J : Set ZFSet.{u}
  /-- Genericity over the ground model. -/
  hJ : IsGeneric (csIterPoset M S hi) J

namespace Stage

variable (s : Stage.{u})

/-- The index as the length of an initial segment. -/
theorem lo : s.α ∈ insert s.κ s.κ := ZFSet.mem_insert_of_mem _ s.hα

/-- The first forcing. -/
abbrev pre := csIterPoset s.M s.S s.lo

/-- The successor forcing. -/
abbrev post := csIterPoset s.M s.S s.hi

/-- Name data for the iterand. -/
abbrev Q := csIterStageQ s.M s.S s.hα

/-- Two-step presentation of the successor forcing. -/
abbrev two := twoStepPoset s.M s.pre s.Q

/-- The filter restricted to the initial segment. -/
abbrev K := {p | p ∈ s.pre.P ∧ p ∈ s.J}

/-- The coordinate index belongs to the ground model. -/
theorem index_mem : s.α ∈ s.M.carrier := s.M.model.trans s.S.κ_mem s.hα

/-- The initial segment lengths are nested. -/
theorem lo_subset : s.α ⊆ insert s.α s.α := fun _ h ↦ ZFSet.mem_insert_of_mem _ h

/-- The first filter is generic. -/
theorem hK : IsGeneric s.pre s.K :=
  csIter_generic_restrict s.S s.lo s.hi s.lo_subset s.hJ

/-- Model immediately before the coordinate forcing. -/
abbrev before := s.M.extend s.pre s.hK

/-- Model at the successor stage. -/
abbrev after := s.M.extend s.post s.hJ

/-- A condition at the successor stage restricts to an earlier condition. -/
theorem restrict_pre {p : ZFSet.{u}} (hp : p ∈ s.post.P) : restrict p s.α ∈ s.pre.P :=
  (csIter_le_restrict s.S s.lo s.hi (ForcingPoset.Le.refl hp)).mem_left

/-- Restricting a condition from the successor filter recovers a member
of the preceding filter. -/
theorem restrict_mem {p : ZFSet.{u}} (hp : p ∈ s.J) : restrict p s.α ∈ s.K := by
  have h := csIter_le_restrict_self s.S s.lo s.hi s.lo_subset (s.hJ.subset hp)
  exact ⟨s.restrict_pre h.mem_left, s.hJ.upward hp h.mem_right h⟩

/-- The corresponding two-step condition when the last coordinate is active. -/
def pair (p : ZFSet.{u}) := ZFSet.pair (restrict p s.α) (apply p s.α)

/-- The image of the filter restricted to conditions with active last coordinate. -/
def pairs := {z | ∃ p ∈ s.J, s.α ∈ dom p ∧ s.pair p = z}

/-- Project the filter to the last forcing by evaluating names. -/
def H := {T | ∃ p ∈ s.J, s.α ∈ dom p ∧ val s.K (apply p s.α) = T}

end Stage

end CSIterSucc

end TopologyByExample.Forcing
