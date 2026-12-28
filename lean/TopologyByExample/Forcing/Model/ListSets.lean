/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Separation

/-!
# The set of the members of a list

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- The members of the set which is formed from a list are the members of the list. -/
theorem mem_foldr_insert (l : List ZFSet.{u}) (x : ZFSet.{u}) :
    x ∈ l.foldr insert (∅ : ZFSet.{u}) ↔ x ∈ l := by
  induction l with
  | nil => simp [ZFSet.notMem_empty]
  | cons a l ih =>
    change x ∈ insert a (l.foldr insert (∅ : ZFSet.{u})) ↔ x ∈ a :: l
    rw [ZFSet.mem_insert_iff, ih, List.mem_cons]

/-- The set which is formed from a list of members of a transitive model belongs to the model. -/
theorem TransitiveModel.foldr_insert_mem {V : Set ZFSet.{u}} [TransitiveModel V]
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ V) : l.foldr insert (∅ : ZFSet.{u}) ∈ V := by
  induction l with
  | nil => exact empty_mem V
  | cons a l ih =>
    exact insert_mem (hl a (.head _)) (ih fun x hx ↦ hl x (.tail _ hx))

end TopologyByExample.Forcing
