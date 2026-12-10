/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Maps
public import TopologyByExample.Theorems.FiniteT0
public import TopologyByExample.Theorems.FinitePosetDimension

/-!
# The non-Hausdorff suspension of a finite poset

The non-Hausdorff suspension `Suspension V` of a partial order `V` adjoins two new incomparable
points, both lying below every point of `V`. With the topology of upper sets, the two new points
are closed and every open set containing one of them contains all of `V`.

Every point of the suspension has at most two minimal points below it, so the suspension has
covering dimension at most one. A monotone self-map of the suspension either fixes one of the two
new points or maps `V` into itself, so the fixed-point property passes from `V` to its
suspension.

## Main results

* `TopologyByExample.FinitePoset.Suspension.dimAtMostOneSpace`: the suspension has covering
  dimension at most one.
* `TopologyByExample.FinitePoset.Suspension.orderFixedPointProperty`,
  `TopologyByExample.FinitePoset.Suspension.fixedPointProperty`: the fixed-point property passes
  from `V` to its suspension.
* `TopologyByExample.FinitePoset.Suspension.connectedSpace`: the suspension of a nonempty poset is
  connected.
* `TopologyByExample.FinitePoset.Suspension.not_normalSpace` and its companions: the suspension of
  a nonempty poset is neither normal, completely normal, semiregular, ultraconnected, hereditarily
  connected nor discrete.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set Topology

/-- The non-Hausdorff suspension of `V`: two new points `bot false` and `bot true` together with
a copy of `V`. -/
inductive Suspension (V : Type*) where
  /-- One of the two new points. -/
  | bot (b : Bool) : Suspension V
  /-- A point of `V`. -/
  | of (v : V) : Suspension V
  deriving DecidableEq

namespace Suspension

variable {V : Type*}

/-- The suspension as a sum of `Bool` and `V`. -/
def equivSum : Suspension V ≃ Bool ⊕ V where
  toFun
    | bot b => .inl b
    | of v => .inr v
  invFun
    | .inl b => bot b
    | .inr v => of v
  left_inv x := by cases x <;> rfl
  right_inv x := by cases x <;> rfl

instance [Finite V] : Finite (Suspension V) := Finite.of_equiv _ equivSum.symm

instance [Fintype V] : Fintype (Suspension V) := Fintype.ofEquiv _ equivSum.symm

/-- The order of the suspension: the new points are incomparable with each other and lie below
every point of `V`. -/
protected def Le [LE V] : Suspension V → Suspension V → Prop
  | bot a, bot b => a = b
  | bot _, of _ => True
  | of _, bot _ => False
  | of v, of w => v ≤ w

instance [PartialOrder V] : PartialOrder (Suspension V) where
  le := Suspension.Le
  le_refl x := by cases x <;> simp [Suspension.Le]
  le_trans x y z hxy hyz := by
    cases x <;> cases y <;> cases z <;>
      first
      | exact trivial
      | exact hxy.elim
      | exact hyz.elim
      | exact Eq.trans hxy hyz
      | exact le_trans (α := V) hxy hyz
  le_antisymm x y hxy hyx := by
    cases x <;> cases y
    · exact congrArg bot hxy
    · exact hyx.elim
    · exact hxy.elim
    · exact congrArg of (le_antisymm (α := V) hxy hyx)

variable [PartialOrder V]

@[simp] theorem bot_le_bot {a b : Bool} : (bot a : Suspension V) ≤ bot b ↔ a = b := Iff.rfl

@[simp] theorem bot_le_of (a : Bool) (v : V) : (bot a : Suspension V) ≤ of v := trivial

@[simp] theorem not_of_le_bot (v : V) (a : Bool) : ¬ (of v : Suspension V) ≤ bot a := id

@[simp] theorem of_le_of {v w : V} : (of v : Suspension V) ≤ of w ↔ v ≤ w := Iff.rfl

/-- Every point above a point of `V` is a point of `V`. -/
theorem exists_eq_of_of_le {v : V} {y : Suspension V} (h : of v ≤ y) : ∃ w, y = of w := by
  cases y with
  | bot b => exact absurd h (not_of_le_bot v b)
  | of w => exact ⟨w, rfl⟩

/-- The points of the suspension below which nothing else lies are the two new points. -/
theorem isMin_iff [Nonempty V] {x : Suspension V} : IsMin x ↔ ∃ b, x = bot b := by
  constructor
  · intro hx
    cases x with
    | bot b => exact ⟨b, rfl⟩
    | of v => exact absurd (hx (bot_le_of false v)) (not_of_le_bot v false)
  · rintro ⟨b, rfl⟩ y hy
    cases y with
    | bot c => exact le_of_eq ((bot_le_bot.1 hy).symm ▸ rfl)
    | of v => exact absurd hy (not_of_le_bot v b)

/-- Every minimal point of the suspension is one of the two new points. -/
theorem eq_bot_of_isMin {x : Suspension V} (hx : IsMin x) : ∃ b, x = bot b := by
  cases x with
  | bot b => exact ⟨b, rfl⟩
  | of v => exact absurd (hx (bot_le_of false v)) (not_of_le_bot v false)

/-- At most two minimal points lie below any point of the suspension. -/
theorem ncard_minimalBelow_le_two [Finite V] (x : Suspension V) :
    (minimalBelow x).ncard ≤ 2 := by
  have hsub : minimalBelow x ⊆ ({bot false, bot true} : Set (Suspension V)) := by
    rintro y ⟨hy, -⟩
    obtain ⟨b, rfl⟩ := eq_bot_of_isMin hy
    cases b <;> simp
  exact (ncard_le_ncard hsub (toFinite _)).trans ((ncard_insert_le _ _).trans (by simp))

/-- The fixed-point property for monotone maps passes from `V` to its suspension. -/
theorem orderFixedPointProperty (h : OrderFixedPointProperty V) :
    OrderFixedPointProperty (Suspension V) := by
  intro f hf
  have hV (hof : ∀ v, ∃ w, f (of v) = of w) : ∃ x, f x = x := by
    choose g hg using hof
    obtain ⟨v, hv⟩ := h g fun a b hab ↦ by
      have hle := hf (of a) (of b) hab
      rwa [hg, hg, of_le_of] at hle
    exact ⟨of v, by rw [hg, hv]⟩
  have habove (b : Bool) (w : V) (hb : f (bot b) = of w) : ∃ x, f x = x :=
    hV fun v ↦ exists_eq_of_of_le (hb ▸ hf _ _ (bot_le_of b v))
  cases h0 : f (bot false) with
  | of w => exact habove false w h0
  | bot b₀ =>
    cases h1 : f (bot true) with
    | of w => exact habove true w h1
    | bot b₁ =>
      cases b₀
      · exact ⟨bot false, h0⟩
      cases b₁
      · refine hV fun v ↦ ?_
        have h₀ := h0 ▸ hf _ _ (bot_le_of false v)
        have h₁ := h1 ▸ hf _ _ (bot_le_of true v)
        cases hfv : f (of v) with
        | of w => exact ⟨w, rfl⟩
        | bot c =>
          rw [hfv, bot_le_bot] at h₀ h₁
          exact absurd (h₀.trans h₁.symm) (by decide)
      · exact ⟨bot true, h1⟩

/-- The suspension carries the topology of upper sets. -/
instance : TopologicalSpace (Suspension V) := Topology.upperSet _

instance : Topology.IsUpperSet (Suspension V) := ⟨rfl⟩

variable [TopologicalSpace (Suspension V)] [Topology.IsUpperSet (Suspension V)]

/-- The suspension has covering dimension at most one. -/
theorem dimAtMostOneSpace [Finite V] : DimAtMostOneSpace (Suspension V) :=
  dimAtMostOneSpace_iff.2 ncard_minimalBelow_le_two

/-- The fixed-point property passes from `V` to its suspension. -/
theorem fixedPointProperty (h : OrderFixedPointProperty V) :
    FixedPointProperty (Suspension V) :=
  fixedPointProperty_iff.2 (orderFixedPointProperty h)

/-- The fixed-point property passes from `V`, with any upper set topology, to its suspension. -/
theorem fixedPointProperty_of_fixedPointProperty [TopologicalSpace V] [Topology.IsUpperSet V]
    [FixedPointProperty V] : FixedPointProperty (Suspension V) :=
  fixedPointProperty (fixedPointProperty_iff.1 ‹_›)

/-- The two new points are not comparable, so the suspension is not hereditarily connected. -/
theorem not_hereditarilyConnectedSpace : ¬ HereditarilyConnectedSpace (Suspension V) := by
  rw [FiniteT0.hereditarilyConnectedSpace_iff_comparable]
  intro h
  rcases h (bot false) (bot true) with h' | h' <;> simp at h'

variable [Nonempty V]

/-- The suspension of a nonempty poset is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace (Suspension V) := by
  obtain ⟨v₀⟩ := ‹Nonempty V›
  have hbase (x : Suspension V) : Relation.EqvGen (· ≤ ·) (bot false) x := by
    cases x with
    | of v => exact .rel _ _ (bot_le_of false v)
    | bot b =>
      exact .trans _ (of v₀) _ (.rel _ _ (bot_le_of false v₀))
        (.symm _ _ (.rel _ _ (bot_le_of b v₀)))
  exact FiniteT0.preconnectedSpace_iff_comparability.2 fun x y ↦
    .trans _ _ _ (.symm _ _ (hbase x)) (hbase y)

/-- The suspension of a nonempty poset is connected. -/
theorem connectedSpace : ConnectedSpace (Suspension V) :=
  have := preconnectedSpace (V := V)
  ⟨⟨bot false⟩⟩

/-- The two new points lie below a common point but are not comparable, so the suspension of a
nonempty poset is not completely normal. -/
theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace (Suspension V) := by
  obtain ⟨v₀⟩ := ‹Nonempty V›
  rw [FiniteT0.completelyNormalSpace_iff_comparable_below]
  intro h
  rcases h (of v₀) (bot false) (bot true) (bot_le_of _ _) (bot_le_of _ _) with h' | h' <;>
    simp at h'

/-- The two new points are distinct minimal points below a common point, so the suspension of a
nonempty finite poset is not normal. -/
theorem not_normalSpace [Finite V] : ¬ NormalSpace (Suspension V) := by
  obtain ⟨v₀⟩ := ‹Nonempty V›
  rw [FiniteT0.normalSpace_iff_unique_minimum_below]
  intro h
  have := h (of v₀) (bot false) (bot true) (isMin_iff.2 ⟨_, rfl⟩) (isMin_iff.2 ⟨_, rfl⟩)
    (bot_le_of _ _) (bot_le_of _ _)
  simp at this

/-- The suspension of a nonempty finite poset is not ultraconnected: it has two closed points. -/
theorem not_ultraconnectedSpace [Finite V] : ¬ UltraconnectedSpace (Suspension V) := by
  rw [FiniteT0.ultraconnectedSpace_iff_minima_subsingleton]
  intro h
  have := h (isMin_iff.2 ⟨false, rfl⟩) (isMin_iff.2 ⟨true, rfl⟩)
  simp at this

/-- The suspension of a nonempty poset is not semiregular: every open set containing a new point
is dense. -/
theorem not_semiregularSpace : ¬ SemiregularSpace (Suspension V) := by
  obtain ⟨v₀⟩ := ‹Nonempty V›
  rw [FiniteT0.semiregularSpace_iff_common_upper_bounds]
  intro h
  have := h (bot true) (bot false) fun z _ ↦ by
    cases z with
    | bot b => exact ⟨of v₀, bot_le_of _ _, bot_le_of _ _⟩
    | of u => exact ⟨of u, bot_le_of _ _, le_rfl⟩
  simp at this

/-- The suspension of a nonempty poset is not discrete. -/
theorem not_discreteTopology : ¬ DiscreteTopology (Suspension V) := by
  obtain ⟨v₀⟩ := ‹Nonempty V›
  rw [FiniteT0.discreteTopology_iff_le_eq]
  intro h
  exact absurd (h _ _ (bot_le_of false v₀)) (by simp)

end Suspension

example : DimAtMostOneSpace (Suspension (Fin 3)) := Suspension.dimAtMostOneSpace

example : FixedPointProperty (Suspension (Suspension (Fin 1))) :=
  Suspension.fixedPointProperty (Suspension.orderFixedPointProperty (by decide))

end TopologyByExample.FinitePoset
