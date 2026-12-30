/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.FiniteProfileTables
public import TopologyByExample.Spaces.CrownWithLeaves
public import TopologyByExample.Spaces.IsolatedAndIndiscretePairs

/-!
# Cardinal functions of two finite spaces with invariant pairs

In the sum there are three incomparable specialization classes. In the crown
the four isolated points form a maximum antichain. Each root lies on a chain
with its own leaf.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

open Cardinals.Unfloored

namespace IsolatedAndIndiscretePairs

/-- The indiscrete summand contributes one class but no closed points. -/
theorem finiteProfile : Profile Space 4 3 3 3 3 2 :=
  ((Table.discrete Bool).sum (Table.indiscrete Bool)).profile_all
    ![.inl false, .inl true, .inr false] ![.inl false, .inl true, .inr false]
    ![.inl false, .inl true, .inr false]
    (Sum.elim (fun i ↦ if i then 1 else 0) (fun _ ↦ 2))
    ![.inl false, .inl true, .inr false] ![.inl false, .inl true]
    (by decide +kernel) (by decide +kernel)

theorem size : Cardinal.mk Space = 4 := by
  simpa using finiteProfile.size

end IsolatedAndIndiscretePairs

namespace CrownWithLeaves

open Point

/-- Membership of the first point in the smallest neighbourhood of the second. -/
private def above : Point → Point → Bool
  | root i, root j | leaf i, root j | leaf i, leaf j | hub i, hub j => i == j
  | hub _, root _ => true
  | _, _ => false

private theorem isOpen_above (y : Point) : IsOpen {x | above x y = true} := by
  change ∀ i, above (root i) y = true → above (leaf i) y = true ∧ ∀ j, above (hub j) y = true
  cases y <;> simp [above]

/-- The two roots have both hubs and their own leaf above them. -/
private def table : Table Point Point where
  point := Equiv.refl _
  rel := above
  spec x y := by
    change x ⤳ y ↔ above x y = true
    constructor
    · exact fun h ↦ h.mem_open (isOpen_above y) (by
        change above y y = true
        cases y <;> simp [above])
    · intro h
      refine specializes_iff_forall_open.mpr fun U ho hy ↦ ?_
      change ∀ i, root i ∈ U → leaf i ∈ U ∧ ∀ j, hub j ∈ U at ho
      cases x <;> cases y <;> simp only [above, beq_iff_eq, Bool.false_eq_true] at h <;>
        subst_vars <;>
        first | exact hy | exact (ho _ hy).1 | exact (ho _ hy).2 _

/-- The four isolated points witness the density and spread, and the roots give the extent. -/
theorem finiteProfile : Profile Point 6 6 4 2 4 2 :=
  table.profile_all ![hub false, hub true, leaf false, leaf true] ![root false, root true]
    ![hub false, hub true, leaf false, leaf true]
    (fun
      | hub i => if i then 1 else 0
      | leaf i | root i => if i then 3 else 2)
    ![root false, root true, hub false, hub true, leaf false, leaf true]
    ![root false, root true] (by decide +kernel) (by decide +kernel)

theorem size : Cardinal.mk Point = 6 := by
  simpa using finiteProfile.size

end CrownWithLeaves

end TopologyByExample
