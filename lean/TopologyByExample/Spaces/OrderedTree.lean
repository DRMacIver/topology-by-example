/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.LotCard
public import TopologyByExample.Spaces.LotKey
public import TopologyByExample.Spaces.LotOrder
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Order.Basic

/-!
# A rigid linearly ordered topological space

Each vertex has two families of children approaching it from opposite sides.
At the vertex x the ranks of these children run through a regular cardinal κ(x).
Extra letters of the same rank allow a fixed alphabet throughout the tree.
Intervals around x cut off all the lower ranks. A cofinal family of children
on just the left therefore realizes the minimum size of an accumulating set.
Distinct labels force every homeomorphism to be the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Spaces.OrderedTree

open BranchCard (I)
open LotCard LotKey

theorem size : #J = #I := by
  rw [J, mk_prod, lift_id, lift_id, mk_bool]
  exact Cardinal.mul_eq_right (aleph0_le_mk I)
    ((by simp : (2 : Cardinal) ≤ ℵ₀).trans (aleph0_le_mk I)) (by simp)

instance : Fact (#(List J) ≤ #I) := ⟨by rw [mk_list_eq_mk J, size]⟩

/-- The possible ranks at x. -/
abbrev A (x : List J) := (label x).ord.ToType

theorem sizeA (x : List J) : #(A x) = label x := by
  rw [A, mk_toType, Cardinal.card_ord]

instance : Fact (∀ x, #(A x) ≤ #I) := ⟨fun x ↦ (sizeA x).trans_le (bound x)⟩

instance (x : List J) : Nonempty (A x) :=
  letI : Infinite (A x) := infinite_iff.mpr ((large x).le.trans_eq (sizeA x).symm)
  inferInstance

/-- The points of the ordered tree. -/
abbrev X := LotOrder.X (key A)

/-- A finite word as a point in the ordered tree. -/
abbrev pt := LotOrder.pt (key A)

/-- The list underlying a point. -/
abbrev word (x : X) : List J := x

instance : Nonempty X := ⟨pt []⟩
instance : LinearOrder X := LotOrder.order (key A) (key_injective A)
instance : TopologicalSpace X := Preorder.topology X
instance : OrderTopology X := ⟨rfl⟩

/-- A child on the left of the vertex. -/
def lo (x : List J) (a : A x) := pt (x ++ [left A x a])

/-- A child on the right of the vertex. -/
def hi (x : List J) (a : A x) := pt (x ++ [right A x a])

theorem lo_lt (x : List J) (a : A x) : lo x a < pt x :=
  LotOrder.before _ (key_injective A) x _ [] (before A x a)

theorem lt_hi (x : List J) (a : A x) : pt x < hi x a :=
  LotOrder.after _ (key_injective A) x _ [] (after A x a)

instance : NoMinOrder X := ⟨fun (x : List J) ↦ ⟨_, lo_lt x (Classical.arbitrary _)⟩⟩
instance : NoMaxOrder X := ⟨fun (x : List J) ↦ ⟨_, lt_hi x (Classical.arbitrary _)⟩⟩

theorem next (x : List J) (a : A x) : ∃ b : A x, a < b := by
  obtain ⟨b, hb⟩ := small_bounded x {a} (by
    rw [mk_singleton]
    exact one_lt_aleph0.trans (large x))
  exact ⟨b, hb _ rfl⟩

/-- Every point strictly to the left of x is passed by one of the left children. -/
theorem approach (x y : List J) (h : pt y < pt x) : ∃ a : A x, pt y < lo x a := by
  by_cases hp : x <+: y
  · obtain ⟨u, rfl⟩ := hp
    cases u with
    | nil => simp at h
    | cons j u =>
      obtain ⟨a, ha⟩ := next x (LotKey.rank A x j)
      refine ⟨a, ?_⟩
      rcases LotKey.exclude A x a j ha with h1 | h2
      · exact LotOrder.less _ (key_injective A) x _ _ u [] h1
      · have hh : hi x a < pt (x ++ j :: u) :=
          LotOrder.less _ (key_injective A) x _ _ [] u h2
        exact ((lt_hi x a).not_ge (hh.trans h).le).elim
  obtain ⟨a⟩ : Nonempty (A x) := inferInstance
  exact ⟨a, (LotOrder.outside _ (key_injective A) x y hp [left A x a]).mp h⟩

theorem interval (x y : List J) (a : A x) (h : pt y ∈ Ioo (lo x a) (hi x a)) :
    x <+: y := by
  by_contra hp
  have hy := (LotOrder.outside _ (key_injective A) x y hp [right A x a]).mpr h.2
  exact h.1.not_ge ((LotOrder.outside _ (key_injective A) x y hp [left A x a]).mp hy).le

end TopologyByExample.Spaces.OrderedTree
