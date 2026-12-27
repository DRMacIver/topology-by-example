/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneDendrites.Rooted

/-!
# Dense sets of cuts in dendrites

A system of cuts is a partial order embedded into the rooted arc order
so as to meet every nontrivial open interval. The two closed tests for
maps between dendrites use the fact that cuts separate any two points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

namespace TopologyByExample.MonotoneDendrites

variable {I J : Type*} [PartialOrder I] [PartialOrder J]
  {X : Type*} [TopologicalSpace X] {r x y z : X} {e : I → X}

/-- An order embedding into the arc order based at r. -/
def Placed (r : X) (e : I → X) : Prop :=
  ∀ i j, i ≤ j ↔ Under r (e i) (e j)

/-- An order-dense system of cuts. -/
structure Cuts (r : X) (e : I → X) : Prop where
  /-- Placements preserve and reflect the partial order. -/
  placed : Placed r e
  /-- Every open comparable interval contains a cut. -/
  dense : ∀ x y, Strict r x y → ∃ i, Strict r x (e i) ∧ Strict r (e i) y

/-- A placement is injective. -/
theorem Placed.injective (h : Placed r e) : Injective e := by
  intro i j he
  exact le_antisymm ((h i j).mpr (he.symm ▸ Under.refl _ _))
    ((h j i).mpr (he ▸ Under.refl _ _))

/-- Placements respect strict comparison. -/
theorem Placed.lt (h : Placed r e) (i j : I) : i < j ↔ Strict r (e i) (e j) :=
  ⟨fun hl ↦ ⟨(h i j).mp hl.le, h.injective.ne hl.ne⟩,
    fun hl ↦ ((h i j).mpr hl.1).lt_of_ne fun he ↦ hl.2 (congrArg e he)⟩

/-- Place a suborder using an existing placement. -/
theorem Placed.comp (h : Placed r e) (f : J ↪o I) : Placed r (e ∘ f) :=
  fun _ _ ↦ f.le_iff_le.symm.trans (h _ _)

/-- A dense system of cuts is itself densely ordered. -/
theorem Cuts.denselyOrdered (h : Cuts r e) : DenselyOrdered I := by
  constructor
  intro i j hij
  obtain ⟨k, hk, hk'⟩ := h.dense _ _ ((h.placed.lt i j).mp hij)
  exact ⟨k, (h.placed.lt _ _).mpr hk, (h.placed.lt _ _).mpr hk'⟩

variable [DendriteC2.Tree X]

/-- Separation in the rooted order is witnessed by an open interval of cuts. -/
theorem Cuts.separate (h : Cuts r e) (hne : ¬ Under r x y) :
    ∃ i j, i < j ∧ Strict r (e j) x ∧ ¬ Under r (e i) y := by
  obtain ⟨hx, hy, -⟩ := median_mem r x y
  have hmx : Strict r (median r x y) x := ⟨hx, fun h ↦ hne (h ▸ hy)⟩
  obtain ⟨i, hmi, hix⟩ := h.dense _ _ hmx
  obtain ⟨j, hij, hjx⟩ := h.dense _ _ hix
  exact ⟨i, j, (h.placed.lt _ _).mpr hij, hjx, fun hiy ↦
    hmi.not_ge (under_median.mpr ⟨hix.1, hiy⟩)⟩

/-- A system of cuts determines points by their predecessors. -/
theorem Cuts.ext (h : Cuts r e)
    (hxy : ∀ i, Under r (e i) x ↔ Under r (e i) y) : x = y := by
  apply Under.antisymm (r := r)
  · by_contra hn
    obtain ⟨i, j, hij, hj, hi⟩ := h.separate hn
    exact hi ((hxy i).mp (((h.placed _ _).mp hij.le).trans hj.le))
  · by_contra hn
    obtain ⟨i, j, hij, hj, hi⟩ := h.separate hn
    exact hi ((hxy i).mpr (((h.placed _ _).mp hij.le).trans hj.le))

/-- The positions of a chosen subset with the arc order at the specified root. -/
structure Position (r : X) (A : Set X) where
  /-- Point in the dendrite. -/
  val : X
  /-- Membership of the chosen subset. -/
  property : val ∈ A

namespace Position

variable {A : Set X}

instance : PartialOrder (Position r A) where
  le x y := Under r x.val y.val
  le_refl _ := Under.refl _ _
  le_trans _ _ _ := Under.trans
  le_antisymm := by
    rintro ⟨x, _⟩ ⟨y, _⟩ h g
    have := Under.antisymm (r := r) (x := x) (y := y) h g
    cases this
    rfl

omit [DendriteC2.Tree X] [TopologicalSpace X] in
/-- Countability passes to the rooted order. -/
theorem countable (r : X) (h : A.Countable) : Countable (Position r A) := by
  have : Countable A := h
  exact Injective.countable (f := fun x : Position r A ↦ (⟨x.val, x.property⟩ : A))
    (by rintro ⟨_, _⟩ ⟨_, _⟩ he; cases he; rfl)

/-- The positions embed via the inclusion. -/
theorem placed (r : X) (A : Set X) : Placed r (val (A := A) (r := r)) := fun _ _ ↦ Iff.rfl

/-- Meeting every open arc suffices for density in every rooted order. -/
theorem cuts (r : X) (h : ∀ x y, x ≠ y → ∃ z ∈ A, z ∈ arcHull x y ∧ z ≠ x ∧ z ≠ y) :
    Cuts r (val (A := A) (r := r)) := by
  refine ⟨placed _ _, fun x y hxy ↦ ?_⟩
  obtain ⟨z, hz, he, hx, hy⟩ := h x y hxy.ne
  exact ⟨⟨z, hz⟩, ⟨hxy.le.segment he, hx.symm⟩,
    subarc hxy.le (right_mem_arcHull _ _) he, hy⟩

end Position

end TopologyByExample.MonotoneDendrites
