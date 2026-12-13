/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Beat
public import TopologyByExample.Crosswalk.AssertDecl
public import Mathlib.Data.Fintype.Sum

/-!
# The finite mapping cylinder and its lower links

The non-Hausdorff mapping cylinder of a monotone map retracts up to homotopy onto
the target finite space. Removing the target vertices in increasing order exposes
inverse principal ideals as the strict lower links. This is the combinatorial
construction in Barmak's proof of the fibre theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.FinitePoset

variable {α β : Type*} [PartialOrder α] [PartialOrder β]

/-- The non-Hausdorff mapping cylinder of a monotone map. -/
def OrderCylinder (_ : α →o β) := α ⊕ β

namespace OrderCylinder

variable (f : α →o β)

instance [Finite α] [Finite β] : Finite (OrderCylinder f) := by
  classical
  let : Fintype α := Fintype.ofFinite α
  let : Fintype β := Fintype.ofFinite β
  let : Fintype (OrderCylinder f) := inferInstanceAs (Fintype (α ⊕ β))
  infer_instance

/-- The inclusion of the source vertices. -/
def left (a : α) : OrderCylinder f := Sum.inl a

/-- The inclusion of the target vertices. -/
def right (b : β) : OrderCylinder f := Sum.inr b

/-- Eliminator for the vertices in an order cylinder. -/
@[elab_as_elim]
protected def casesOn {motive : OrderCylinder f → Sort*} (x : OrderCylinder f)
    (leftCase : ∀ a, motive (left f a)) (rightCase : ∀ b, motive (right f b)) : motive x :=
  Sum.casesOn x leftCase rightCase

/-- Comparisons inside each side stay the same, while a left vertex lies below a right vertex
when its image lies below that vertex. -/
def rel (x y : OrderCylinder f) : Prop :=
  match x, y with
  | .inl a, .inl a' => a ≤ a'
  | .inl a, .inr b => f a ≤ b
  | .inr _, .inl _ => False
  | .inr b, .inr b' => b ≤ b'

instance : PartialOrder (OrderCylinder f) where
  le := rel f
  le_refl x := by cases x using OrderCylinder.casesOn <;> exact le_rfl
  le_trans x y z hxy hyz := by
    cases x using OrderCylinder.casesOn <;> cases y using OrderCylinder.casesOn <;>
      cases z using OrderCylinder.casesOn
    all_goals
      first
      | exact hxy.elim
      | exact hyz.elim
      | exact hxy.trans hyz
      | exact (f.monotone hxy).trans hyz
  le_antisymm x y hxy hyx := by
    cases x using OrderCylinder.casesOn <;> cases y using OrderCylinder.casesOn
    · exact congrArg (left f) (le_antisymm hxy hyx)
    · exact hyx.elim
    · exact hxy.elim
    · exact congrArg (right f) (le_antisymm hxy hyx)

@[simp]
theorem left_le_left_iff (a a' : α) : left f a ≤ left f a' ↔ a ≤ a' := Iff.rfl

@[simp]
theorem left_le_right_iff (a : α) (b : β) : left f a ≤ right f b ↔ f a ≤ b := Iff.rfl

@[simp]
theorem right_le_left_iff (b : β) (a : α) : right f b ≤ left f a ↔ False := Iff.rfl

@[simp]
theorem right_le_right_iff (b b' : β) : right f b ≤ right f b' ↔ b ≤ b' := Iff.rfl

@[simp]
theorem left_lt_right_iff (a : α) (b : β) : left f a < right f b ↔ f a ≤ b := by
  rw [lt_iff_le_not_ge, right_le_left_iff, left_le_right_iff, not_false_eq_true, and_true]

@[simp]
theorem right_lt_right_iff (b b' : β) : right f b < right f b' ↔ b < b' := by
  simp [lt_iff_le_not_ge]

/-- The order-preserving retraction onto the target of the cylinder. -/
def retract : OrderCylinder f →o β where
  toFun x := Sum.elim f id x
  monotone' := by
    intro x y hxy
    cases x using OrderCylinder.casesOn <;> cases y using OrderCylinder.casesOn
    · exact f.monotone hxy
    · exact hxy
    · exact hxy.elim
    · exact hxy

theorem le_right_retract (x : OrderCylinder f) : x ≤ right f (retract f x) := by
  cases x using OrderCylinder.casesOn <;> change (_ : β) ≤ _ <;> exact le_rfl

/-- The mapping cylinder retracts onto the target up to homotopy. -/
def homotopyEquivTarget :
    ContinuousMap.HomotopyEquiv (WithUpperSet (OrderCylinder f)) (WithUpperSet β) where
  toFun := ⟨retract f, Topology.IsUpperSet.monotone_iff_continuous.mp (retract f).monotone⟩
  invFun := ⟨right f, Topology.IsUpperSet.monotone_iff_continuous.mp
    (fun _ _ h ↦ (right_le_right_iff f _ _).mpr h)⟩
  left_inv := (homotopicRel_of_le (le_right_retract f)).homotopic
  right_inv := by
    have heq : (⟨retract f, Topology.IsUpperSet.monotone_iff_continuous.mp
        (retract f).monotone⟩ : C(WithUpperSet (OrderCylinder f), WithUpperSet β)).comp
        (⟨right f, Topology.IsUpperSet.monotone_iff_continuous.mp
          (fun _ _ h ↦ (right_le_right_iff f _ _).mpr h)⟩ :
          C(WithUpperSet β, WithUpperSet (OrderCylinder f))) = ContinuousMap.id _ := by
      ext b
      rfl
    rw [heq]

/-- The stage of removing a set of target vertices, while retaining all source vertices. -/
def remaining (s : Set β) : Set (OrderCylinder f) :=
  {x | Sum.elim (fun _ : α ↦ True) (· ∉ s) (show α ⊕ β from x)}

/-- A retained target vertex of the cylinder. -/
def rightRemaining {s : Set β} {b : β} (hb : b ∉ s) : remaining f s :=
  ⟨right f b, hb⟩

/-- If all strict predecessors of a retained target vertex have been removed, its strict
lower set in the remaining cylinder is the inverse principal ideal in the source. -/
def lowerLinkOrderIso {s : Set β} {b : β} (hb : b ∉ s) (hs : Iio b ⊆ s) :
    ↑(f ⁻¹' Iic b) ≃o ↑(Iio (rightRemaining f hb)) where
  toFun a := ⟨⟨left f a.val, trivial⟩, (left_lt_right_iff f _ _).mpr a.property⟩
  invFun x := by
    rcases x with ⟨⟨c, hc⟩, hcb⟩
    cases c using OrderCylinder.casesOn with
    | leftCase a => exact ⟨a, (left_lt_right_iff f _ _).mp hcb⟩
    | rightCase c => exact (hc (hs ((right_lt_right_iff f _ _).mp hcb))).elim
  left_inv _ := rfl
  right_inv x := by
    rcases x with ⟨⟨c, hc⟩, hcb⟩
    cases c using OrderCylinder.casesOn with
    | leftCase a => rfl
    | rightCase c => exact (hc (hs ((right_lt_right_iff f _ _).mp hcb))).elim
  map_rel_iff' := Iff.rfl

/-- Removing a retained target vertex is the same as inserting its index in
the set of target vertices already removed. -/
def removeRightOrderIso {s : Set β} {b : β} (hb : b ∉ s) :
    ↑(({rightRemaining f hb} : Set (remaining f s))ᶜ) ≃o ↑(remaining f (insert b s)) where
  toFun x := ⟨x.val.val, by
    rcases x with ⟨⟨c, hc⟩, h⟩
    cases c using OrderCylinder.casesOn with
    | leftCase c => exact trivial
    | rightCase c =>
      change c ∉ insert b s
      intro hc'
      rcases hc' with hc' | hc'
      · have he : c = b := hc'
        subst c
        exact h rfl
      · exact hc hc'⟩
  invFun x := by
    rcases x with ⟨c, hc⟩
    cases c using OrderCylinder.casesOn with
    | leftCase a =>
      refine ⟨⟨left f a, trivial⟩, ?_⟩
      intro he
      obtain hh : left f a = right f b := congrArg Subtype.val he
      cases hh
    | rightCase c =>
      change c ∉ insert b s at hc
      refine ⟨⟨right f c, fun h ↦ hc (Or.inr h)⟩, ?_⟩
      intro h
      have he : right f c = right f b := congrArg Subtype.val h
      exact hc (Or.inl (Sum.inr.inj he))
  left_inv x := by
    rcases x with ⟨⟨c, hc⟩, h⟩
    cases c using OrderCylinder.casesOn <;> rfl
  right_inv x := by
    rcases x with ⟨c, hc⟩
    cases c using OrderCylinder.casesOn <;> rfl
  map_rel_iff' := Iff.rfl

/-- The cylinder after removing every target vertex is the source. -/
def allRemovedOrderIso : ↑(remaining f univ) ≃o α where
  toFun x := by
    rcases x with ⟨c, hc⟩
    cases c using OrderCylinder.casesOn with
    | leftCase a => exact a
    | rightCase b => exact (hc (mem_univ b)).elim
  invFun a := ⟨left f a, trivial⟩
  left_inv x := by
    rcases x with ⟨c, hc⟩
    cases c using OrderCylinder.casesOn with
    | leftCase a => rfl
    | rightCase b => exact (hc (mem_univ b)).elim
  right_inv _ := rfl
  map_rel_iff' {x y} := by
    rcases x with ⟨x, hx⟩
    rcases y with ⟨y, hy⟩
    cases x using OrderCylinder.casesOn <;> cases y using OrderCylinder.casesOn
    · rfl
    · exact (hy (mem_univ _)).elim
    · exact (hx (mem_univ _)).elim
    · exact (hx (mem_univ _)).elim

/-- The cylinder before removing any target vertices is the full cylinder. -/
def noneRemovedOrderIso : ↑(remaining f ∅) ≃o OrderCylinder f where
  toFun := Subtype.val
  invFun x := ⟨x, by
    cases x using OrderCylinder.casesOn
    · exact trivial
    · exact notMem_empty _⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_rel_iff' := Iff.rfl

assert_standard_axioms homotopyEquivTarget
assert_standard_axioms lowerLinkOrderIso
assert_standard_axioms removeRightOrderIso

end OrderCylinder

end TopologyByExample.FinitePoset
