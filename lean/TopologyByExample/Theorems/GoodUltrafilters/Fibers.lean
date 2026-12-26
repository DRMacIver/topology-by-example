/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Sizes

/-!
# Two independent coordinates on large fibers

Whenever each fiber of a map has the size of the whole ground, the fibers
support two extra coordinates with every pair of values represented.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

variable {X Y : Type}

/-- On a set as large as each fiber of `π`, code an arbitrary point and
an arbitrary finite subset independently of the projection. -/
theorem split_fibers [Infinite X] (π : X → Y) (hπ : ∀ y, #X ≤ #{x | π x = y}) :
    ∃ (m : X → X) (j : X → Finset X), ∀ y z t, ∃ x, π x = y ∧ m x = z ∧ j x = t := by
  have hc := mk_pairs (aleph0_le_mk X) rfl (mk_finset_of_infinite X)
  let e (y) := ((Cardinal.le_def (X × Finset X) {x | π x = y}).mp
    (hc.trans_le (hπ y))).some
  let d (x : X) := invFun (e (π x)) ⟨x, rfl⟩
  have hd (x : X) (y : Y) (h : π x = y) : d x = invFun (e y) ⟨x, h⟩ := by
    subst y
    rfl
  refine ⟨fun x ↦ (d x).1, fun x ↦ (d x).2, fun y z t ↦ ?_⟩
  let u := e y (z, t)
  have he : d u.val = (z, t) :=
    (hd _ y u.property).trans (leftInverse_invFun (e y).injective _)
  exact ⟨u.val, u.property, congrArg Prod.fst he, congrArg Prod.snd he⟩

end TopologyByExample.WeakPPoints
