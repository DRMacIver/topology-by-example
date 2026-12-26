/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.BridgedSum.Definition

/-!
# The empty summand and the free endpoint

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BridgedSum

open Set Topology Function

universe u v
variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
  {x₀ : X} {y₀ : Y}

private theorem preserve (P : ∀ A : Type u, TopologicalSpace A → Prop)
    (hs : ∀ A : Type u, ∀ t, Subsingleton A → P A t) :
    P (endpoint X).carrier (endpoint X).top ↔ P X inferInstance := by
  classical
  let F (e : End.{u}) := P e.carrier e.top
  change F (endpoint X) ↔ _
  unfold endpoint
  split
  · rfl
  · rename_i h
    have : IsEmpty X := not_nonempty_iff.mp h
    exact iff_of_true (hs PUnit _ inferInstance) (hs X _ inferInstance)

@[simp] theorem endpoint_preconnected :
    PreconnectedSpace (endpoint X).carrier ↔ PreconnectedSpace X :=
  preserve (@PreconnectedSpace) fun _ _ _ ↦ inferInstance

@[simp] theorem endpoint_pathPreconnected :
    PathPreconnectedSpace (endpoint X).carrier ↔ PathPreconnectedSpace X :=
  preserve (@PathPreconnectedSpace) fun _ _ _ ↦ inferInstance

@[simp] theorem endpoint_locallyConnected :
    LocallyConnectedSpace (endpoint X).carrier ↔ LocallyConnectedSpace X :=
  preserve (@LocallyConnectedSpace) fun _ _ _ ↦ inferInstance

@[simp] theorem endpoint_locallyPathConnected :
    LocallyPathConnectedSpace (endpoint X).carrier ↔ LocallyPathConnectedSpace X :=
  preserve (@LocallyPathConnectedSpace) fun _ _ _ ↦ inferInstance

@[simp] theorem endpoint_t0 :
    T0Space (endpoint X).carrier ↔ T0Space X :=
  preserve (@T0Space) fun _ _ _ ↦ inferInstance

@[simp] theorem endpoint_t1 :
    T1Space (endpoint X).carrier ↔ T1Space X :=
  preserve (@T1Space) fun _ _ _ ↦ inferInstance

@[simp] theorem endpoint_t2 :
    T2Space (endpoint X).carrier ↔ T2Space X :=
  preserve (@T2Space) fun _ _ _ ↦ inferInstance

end TopologyByExample.BridgedSum
