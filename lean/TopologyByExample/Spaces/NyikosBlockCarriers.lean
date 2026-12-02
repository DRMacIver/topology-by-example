/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableClopenSeparation
public import TopologyByExample.Spaces.NyikosSeparationData

/-!
# Exact carriers for the block recursion

The recursion uses block indices for its initial segments. The maps here identify
those carriers with the corresponding initial strips of the original ordinal
space and identify adjoining one block with the disjoint sum used by the
compact-open extension. Heights are preserved by each identification.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics

/-- Block index, finite ordinal position, and vertical height. -/
abbrev Point := OmegaOne × NewIndex

/-- The original ordinal-strip point represented by block coordinates. -/
def physicalEquiv : Point ≃ OrdinalStrip :=
  (Equiv.prodAssoc OmegaOne ℕ ℕ).symm.trans blockStripEquiv

/-- The original first coordinate of a block point is `ω * a + p`. -/
@[simp]
theorem physicalEquiv_apply (a : OmegaOne) (p q : ℕ) :
    physicalEquiv (a, (p, q)) = (blockCoordinate a p, q) := rfl

/-- The points present before the block at `a` is added. -/
abbrev Before (a : OmegaOne) := {x : Point // x.1 < a}

/-- The points present through the whole block at `a`. -/
abbrev Through (a : OmegaOne) := {x : Point // x.1 ≤ a}

/-- Earlier blocks identify with precisely the corresponding physical initial strip. -/
def beforeEquiv (a : OmegaOne) : Before a ≃ InitialStrip (blockCoordinate a 0) where
  toFun x := ⟨physicalEquiv x.val, (blockCoordinate_lt_start_iff _ _ _).2 x.property⟩
  invFun x := ⟨physicalEquiv.symm x.val, by
    have h : blockCoordinate (physicalEquiv.symm x.val).1 (physicalEquiv.symm x.val).2.1 =
        x.val.1 := congrArg Prod.fst (physicalEquiv.apply_symm_apply x.val)
    exact (blockCoordinate_lt_start_iff _ _ _).1 (h ▸ x.property)⟩
  left_inv x := Subtype.ext (physicalEquiv.symm_apply_apply x.val)
  right_inv x := Subtype.ext (physicalEquiv.apply_symm_apply x.val)

/-- The initial-strip identification preserves the vertical coordinate. -/
@[simp]
theorem beforeEquiv_height (a : OmegaOne) (x : Before a) :
    (beforeEquiv a x).val.2 = x.val.2.2 := rfl

/-- Every proper block initial segment is countable. -/
instance (a : OmegaOne) : Countable (Before a) :=
  (beforeEquiv a).injective.countable

/-- The natural inclusion of all earlier blocks. -/
def oldPoint (a : OmegaOne) (x : Before a) : Through a := ⟨x.val, x.property.le⟩

/-- The point in the newly added block. -/
def newPoint (a : OmegaOne) (j : NewIndex) : Through a := ⟨(a, j), le_rfl⟩

/-- Adjoining a block gives exactly the required ordinal initial carrier. -/
def successorEquiv (a : OmegaOne) : Before a ⊕ NewIndex ≃ Through a :=
  Equiv.ofBijective (Sum.elim (oldPoint a) (newPoint a)) (by
    constructor
    · intro x y h
      cases x with
      | inl x =>
        cases y with
        | inl y => exact congrArg Sum.inl (Subtype.ext (congrArg (fun z : Through a ↦ z.val) h))
        | inr j =>
          have ha := congrArg (fun z : Through a ↦ z.val.1) h
          exact False.elim ((ne_of_lt x.property) ha)
      | inr i =>
        cases y with
        | inl y =>
          have ha := congrArg (fun z : Through a ↦ z.val.1) h
          exact False.elim ((ne_of_lt y.property) ha.symm)
        | inr j => exact congrArg Sum.inr (congrArg (fun z : Through a ↦ z.val.2) h)
    · intro x
      rcases lt_or_eq_of_le x.property with h | h
      · exact ⟨Sum.inl ⟨x.val, h⟩, rfl⟩
      · exact ⟨Sum.inr x.val.2, Subtype.ext (Prod.ext h.symm rfl)⟩)

/-- The successor identification agrees with the earlier inclusion. -/
@[simp]
theorem successorEquiv_inl (a : OmegaOne) (x : Before a) :
    successorEquiv a (.inl x) = oldPoint a x := rfl

/-- The successor identification agrees with the newly adjoined point. -/
@[simp]
theorem successorEquiv_inr (a : OmegaOne) (j : NewIndex) :
    successorEquiv a (.inr j) = newPoint a j := rfl

/-- Every stage through a block is still countable. -/
instance (a : OmegaOne) : Countable (Through a) :=
  (successorEquiv a).symm.injective.countable

/-- A completed earlier block includes into a later completed stage. -/
def throughInclusion {a b : OmegaOne} (h : a ≤ b) : Through a → Through b :=
  fun x ↦ ⟨x.val, x.property.trans h⟩

/-- A completed earlier block includes into the carrier before a later block. -/
def beforeInclusion {a b : OmegaOne} (h : a < b) : Through a → Before b :=
  fun x ↦ ⟨x.val, x.property.trans_lt h⟩

end TopologyByExample.NyikosDowker
