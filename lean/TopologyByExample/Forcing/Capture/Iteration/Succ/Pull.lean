/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.DenseBorel
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Pull
public import TopologyByExample.Forcing.Model.Elements

/-!
# Pulling Borel events to the last forcing

The assembled successor extension is the iterated extension by the
prefix and the final tree forcing. Thus a Borel event on the successor
pulls back to a Borel event on the tree forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSucc

open TransitiveModel CaptureTraces CaptureIteration CapturePatterns
open CaptureEvents

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {G K : Set ZFSet.{u}}
  {X i m E Y f a U : ZFSet.{u}}

open CaptureIteration.Plan

variable {J : C.Iter f (insert i i)} (L : Link J a U Y)

/-- A Borel test is still a Borel test in a larger model. -/
theorem test_up {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {P : ZFSet.{u} → Prop} (h : V ⊆ W) (hx : X ∈ V) (hm : m ∈ ZFSet.omega)
    (hp : Test V X m P) : Test W X m P :=
  hp.up h hx hm

/-- The two extensions agree when the prefix and the last tree filter are given first. -/
theorem assemble_extension (hG : IsGeneric J.prev.poset G) (hK : IsGeneric (L.system hG).poset K) :
    (M.extend _ (L.assemble_generic hG hK)).carrier =
      ((M.extend _ hG).extend _ hK).carrier :=
  (L.dense hG).assemble_extension (subset_insert_self _) hK

/-- The pullback of a Borel name to the final tree forcing is Borel. -/
theorem pull_borel (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hG : IsGeneric J.prev.poset G) (he : Borel J.poset X m E) :
    Borel (L.system hG).poset X m (L.pull hG (tuples M.carrier X m) E) :=
  (L.dense hG).pull_borel (subset_insert_self _) hx hm he

end TopologyByExample.Forcing.CaptureSucc
