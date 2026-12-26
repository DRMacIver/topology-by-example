/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Event
public import TopologyByExample.Forcing.Boolean.Factorization.Relation
public import TopologyByExample.Forcing.Boolean.Name
public import TopologyByExample.Forcing.Capture.Frame.Events.Connectives

/-!
# Boolean semantics for open event codes

An open code gives one name for a subset of the parameter domain and a
Boolean value for each column. The density definition of `Forces` agrees
with comparison to that value over any transitive ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents.Code

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {T E t p : ZFSet.{u}} {G : Set ZFSet.{u}} (he : Code P T E)

/-- The name obtained by pairing check names with witnessing conditions. -/
def name (ht : T ∈ V) : P.Name :=
  ⟨P.relationName T E, P.relationName_mem ht he.mem, P.isName_relationName T E⟩

@[forcing_simps]
theorem eval_name (ht : T ∈ V) (hg : IsGeneric P G) :
    (he.name ht).eval hg = eval T E G := by
  refine (ForcingPoset.val_relationName hg T E).trans (ZFSet.ext fun _ ↦ ?_)
  rw [ForcingPoset.mem_readRelation hg.subset, eval, ZFSet.mem_sep]
  rfl

/-- The truth value of the column at a ground parameter. -/
def value (ht : t ∈ V) : P.completion :=
  P.test (R := fun p ↦ At E p t) (by have h := he.mem; zfdef [def_at])

@[forcing_simps]
theorem point_value (ht : t ∈ V) (hg : IsGeneric P G) :
    hg.point (he.value ht) ↔ Happens E G t :=
  hg.point_test (R := fun p ↦ At E p t) _

theorem le_value_iff (ht : t ∈ V) (hp : p ∈ P.P) :
    P.atCondition hp ≤ he.value ht ↔ Forces P E p t :=
  ForcingPoset.atCondition_le_test_iff hp _ fun h ↦ he.down h

end TopologyByExample.Forcing.CaptureEvents.Code
