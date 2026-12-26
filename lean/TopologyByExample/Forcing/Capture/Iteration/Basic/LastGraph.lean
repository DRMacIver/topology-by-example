/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Link

/-!
# Definability of the final tree in a prefix extension

For a nice name, the generic filter and the canonical name of a node
suffice to test membership of that node. This gives a graph in the
intermediate extension for the map from the quotient to the trees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
variable {i j k f g p q r e e' n ξ η Z d m y U X : ZFSet.{u}}

variable {G : Set ZFSet.{u}} {P : ForcingPoset M.carrier} {a x : ZFSet.{u}}

/-- Membership test for a nice name in terms of the filter as a set. -/
theorem mem_val_nice (ho : P.one = ∅) (hG : IsGeneric P G)
    (ha : a ∈ laverNiceB M.carrier P.P P.le) :
    x ∈ val G a ↔ ∃ u ∈ genericSet P G, ZFSet.pair (check ∅ x) u ∈ a := by
  have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  constructor
  · intro h
    obtain ⟨c, u, hu, hug, he⟩ := mem_val.mp h
    have hc := (ZFSet.pair_mem_prod.mp (((mem_laverNiceB P.P_mem).mp ha).2.1 hu)).1
    obtain ⟨t, -, rfl⟩ := mem_finSeqsCkImg.mp hc
    rw [val_check h0] at he
    exact ⟨u, (mem_genericSet hG.subset).mpr hug, he ▸ hu⟩
  rintro ⟨u, hug, hu⟩
  exact mem_val.mpr ⟨_, _, hu, (mem_genericSet hG.subset).mp hug, val_check h0 x⟩

namespace Link

variable {I : C.Iter f (insert j j)} (L : Link I m U X)
include L

/-- The map reading the final tree has a definable graph in the prefix extension. -/
theorem graph (hG : IsGeneric I.prev.poset G) : Definable2 (M.extend _ hG).carrier
    (fun p t ↦ p ∈ (remaining I hG).P ∧ t = lastTree G X j p) :=
  (L.lastMap hG).graph

end Link

end Plan

end TopologyByExample.Forcing.CaptureIteration
