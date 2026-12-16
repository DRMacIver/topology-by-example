/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Data.List.Infix
public import Mathlib.Order.Prod.Lex.Basic
public import Mathlib.Order.RelClasses
public import Mathlib.Order.Sum.Order
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Order.Basic
public import TopologyByExample.Spaces.SparseTwin013
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `TopologyByExample.Spaces.OrderedTree`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.LotOrder
section _Consolidated_001

/-!
# Lexicographic order with a separate alphabet order at each vertex

A vertex is a finite list. Its key orders both the children and the vertex
itself, represented by the option none. To compare two vertices, follow
their common prefix and use the key there at the first different entry.
This places every subtree in an interval.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.Spaces.LotOrder

variable {I : Type} {D : List I → Type} (key : ∀ x, Option I → D x)

/-- The finite lists to be ordered using the chosen keys. -/
@[expose] def X (_key : ∀ x : List I, Option I → D x) := List I

/-- Regard a list as a vertex. -/
abbrev pt (x : List I) : X key := x

variable [∀ x, LinearOrder (D x)]

private inductive LtAt : List I → List I → List I → Prop
  | head {p u v} (h : key p u.head? < key p v.head?) : LtAt p u v
  | tail {p u v i} (h : LtAt (p ++ [i]) u v) : LtAt p (i :: u) (i :: v)

private theorem irreflAt (p u : List I) : ¬LtAt key p u u := by
  induction u generalizing p with
  | nil =>
    rintro ⟨h⟩
    exact lt_irrefl _ h
  | cons i u ih =>
    intro h
    cases h with
    | head h => exact lt_irrefl _ h
    | tail h => exact ih _ h

private theorem headLe {p u v : List I} (h : LtAt key p u v) :
    key p u.head? ≤ key p v.head? := by
  cases h with
  | head h => exact h.le
  | tail => exact le_rfl

private theorem transAt {p u v w : List I} (h : LtAt key p u v)
    (h' : LtAt key p v w) : LtAt key p u w := by
  induction h generalizing w with
  | head h => exact .head (h.trans_le (headLe key h'))
  | tail h ih =>
    cases h' with
    | head h' => exact .head h'
    | tail h' => exact .tail (ih h')

variable (hi : ∀ x, Function.Injective (key x))

include hi in
private theorem trichAt (p u v : List I) (hu : ¬LtAt key p u v) (hv : ¬LtAt key p v u) :
    u = v := by
  have sameHead {p u v : List I} (h : ¬LtAt key p u v) (h' : ¬LtAt key p v u) :
      u.head? = v.head? := hi p (le_antisymm
    (le_of_not_gt (fun he ↦ h' (.head he))) (le_of_not_gt (fun he ↦ h (.head he))))
  induction u generalizing p v with
  | nil =>
    have he := sameHead hu hv
    cases v with
    | nil => rfl
    | cons => cases he
  | cons i u ih =>
    have he := sameHead hu hv
    cases v with
    | nil => cases he
    | cons j v =>
      have hij : i = j := Option.some.inj he
      subst j
      exact congrArg (i :: ·) (ih (p ++ [i]) v (fun h ↦ hu (.tail h)) (fun h ↦ hv (.tail h)))

/-- The lexicographic order induced by the vertex keys. -/
@[instance_reducible] noncomputable def order (hi : ∀ x, Function.Injective (key x)) :
    LinearOrder (X key) := by
  let R : X key → X key → Prop := LtAt key []
  letI : IsStrictTotalOrder (X key) R :=
    { irrefl := irreflAt key []
      trans := fun _ _ _ h h' ↦ transAt key h h'
      trichotomous := trichAt key hi [] }
  exact @linearOrderOfSTO _ R _ (Classical.decRel _)

private theorem skipPrefix (p x u v : List I) :
    LtAt key p (x ++ u) (x ++ v) ↔ LtAt key (p ++ x) u v := by
  induction x generalizing p with
  | nil => simp
  | cons i x ih =>
    have he : (p ++ [i]) ++ x = p ++ i :: x := by simp
    rw [← he, ← ih]
    constructor
    · intro h
      cases h with
      | head h => exact (lt_irrefl _ h).elim
      | tail h => exact h
    exact LtAt.tail

private theorem comparePrefix (x u v : List I) (h : key x u.head? < key x v.head?) :
    LtAt key [] (x ++ u) (x ++ v) :=
  (skipPrefix key [] x u v).mpr (.head h)

/-- The order of two child subtrees is given by the key of their parent. -/
theorem less (x : List I) (i j : I) (u v : List I) (h : key x (some i) < key x (some j)) :
    letI := order key hi
    pt key (x ++ i :: u) < pt key (x ++ j :: v) :=
  comparePrefix key x (i :: u) (j :: v) h

/-- A child before the parent brings its whole subtree before the parent. -/
theorem before (x : List I) (i : I) (u : List I) (h : key x (some i) < key x none) :
    letI := order key hi
    pt key (x ++ i :: u) < pt key x := by
  have ht := comparePrefix key x (i :: u) [] h
  rw [List.append_nil] at ht
  exact ht

/-- A child after the parent brings its whole subtree after the parent. -/
theorem after (x : List I) (i : I) (u : List I) (h : key x none < key x (some i)) :
    letI := order key hi
    pt key x < pt key (x ++ i :: u) := by
  have ht := comparePrefix key x [] (i :: u) h
  rw [List.append_nil] at ht
  exact ht

private theorem outsideAt (p x y : List I) (hx : ¬x <+: y) (u : List I) :
    LtAt key p y x ↔ LtAt key p y (x ++ u) := by
  induction x generalizing y p with
  | nil => exact (hx List.nil_prefix).elim
  | cons i x ih =>
    constructor
    · intro h
      cases h with
      | head h => exact .head h
      | tail h =>
        exact .tail ((ih (p ++ [i]) _ (fun h ↦ hx (List.cons_prefix_cons.mpr ⟨rfl, h⟩))).mp h)
    intro h
    cases h with
    | head h => exact .head h
    | tail h =>
      exact .tail ((ih (p ++ [i]) _ (fun h ↦ hx (List.cons_prefix_cons.mpr ⟨rfl, h⟩))).mpr h)

/-- A vertex outside the subtree compares the same way with every vertex in it. -/
theorem outside (x y : List I) (hx : ¬x <+: y) (u : List I) :
    letI := order key hi
    pt key y < pt key x ↔ pt key y < pt key (x ++ u) :=
  outsideAt key [] x y hx u

end TopologyByExample.Spaces.LotOrder

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.LotKey
section _Consolidated_002

/-!
# Ordering the children on either side of a vertex

The key for a vertex is between two copies of the same lexicographic product.
On each side, increasing the rank of a child moves it closer to the vertex.
A second coordinate distinguishes the children of equal rank and ensures
that each side has the full size of the alphabet.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Spaces.LotKey

open Cardinal BranchCard

/-- Each entry specifies a side and a child on that side. -/
abbrev J := Bool × I

/-- A copy of the alphabet used to break ties within each rank. -/
def Tie := I

open Classical in
instance : LinearOrder Tie := linearOrderOfSTO WellOrderingRel

variable (A : List J → Type)

/-- Within a side, compare by rank first. -/
abbrev L (x : List J) := A x ×ₗ Tie

/-- The order of the left children, the vertex and the right children. -/
abbrev D (x : List J) := L A x ⊕ₗ (Unit ⊕ₗ (L A x)ᵒᵈ)

variable [∀ x, Nonempty (A x)] [Fact (∀ x, #(A x) ≤ #I)] (x : List J)

/-- Identify each side of the alphabet with the ordered set of children. -/
def code : I ≃ L A x := by
  apply Classical.choice
  apply Cardinal.eq.mp
  change #I = #(A x × I)
  rw [mk_prod, lift_id, lift_id, Cardinal.mul_eq_right (aleph0_le_mk I)
    ((Fact.out : ∀ z, #(A z) ≤ #I) x) (mk_ne_zero_iff.mpr inferInstance)]

/-- The key of a vertex or of a child, in the order at that vertex. -/
def key : Option J → D A x
  | none => toLex (.inr (toLex (.inl ())))
  | some (true, i) => toLex (.inl (code A x i))
  | some (false, i) => toLex (.inr (toLex (.inr (OrderDual.toDual (code A x i)))))

theorem key_injective : Function.Injective (key A x) := by
  rintro (_ | ⟨(_ | _), i⟩) (_ | ⟨(_ | _), j⟩) <;> simp [key, (code A x).injective.eq_iff]

/-- The rank of a child, independent of its side. -/
def rank (j : J) : A x := (ofLex (code A x j.2)).1

/-- Fix the same tie-breaker coordinate for every rank. -/
def representative (a : A x) : I :=
  (code A x).symm (toLex (a, (Classical.arbitrary I : Tie)))

/-- A distinguished left child of the given rank. -/
def left (a : A x) : J := (true, representative A x a)

/-- A distinguished right child of the given rank. -/
def right (a : A x) : J := (false, representative A x a)

@[simp] theorem rank_left (a : A x) : rank A x (left A x a) = a := by
  simp [rank, left, representative]

@[simp] theorem rank_right (a : A x) : rank A x (right A x a) = a := by
  simp [rank, right, representative]

variable [∀ z, LinearOrder (A z)]

theorem before (a : A x) : key A x (some (left A x a)) < key A x none :=
  Sum.Lex.inl_lt_inr _ _

theorem after (a : A x) : key A x none < key A x (some (right A x a)) :=
  Sum.Lex.inr_lt_inr_iff.mpr (Sum.Lex.inl_lt_inr _ _)

/-- Higher ranks lie strictly between the distinguished children. -/
theorem sandwich (a : A x) (j : J) (h : a < rank A x j) :
    key A x (some (left A x a)) < key A x (some j) ∧
      key A x (some j) < key A x (some (right A x a)) := by
  have lt : code A x (representative A x a) < code A x j.2 :=
    Prod.Lex.lt_iff.mpr (Or.inl ((rank_left A x a).trans_lt h))
  rcases j with ⟨(_ | _), i⟩
  · exact ⟨Sum.Lex.inl_lt_inr _ _, Sum.Lex.inr_lt_inr_iff.mpr (Sum.Lex.inr_lt_inr_iff.mpr lt)⟩
  exact ⟨Sum.Lex.inl_lt_inl_iff.mpr lt, Sum.Lex.inl_lt_inr _ _⟩

/-- Lower ranks lie strictly outside the interval between the distinguished children. -/
theorem «exclude» (a : A x) (j : J) (h : rank A x j < a) :
    key A x (some j) < key A x (some (left A x a)) ∨
      key A x (some (right A x a)) < key A x (some j) := by
  have lt : code A x j.2 < code A x (representative A x a) :=
    Prod.Lex.lt_iff.mpr (Or.inl (h.trans_eq (rank_left A x a).symm))
  rcases j with ⟨(_ | _), i⟩
  · exact Or.inr (Sum.Lex.inr_lt_inr_iff.mpr (Sum.Lex.inr_lt_inr_iff.mpr lt))
  exact Or.inl (Sum.Lex.inl_lt_inl_iff.mpr lt)

theorem left_lt {a b : A x} (h : a < b) :
    key A x (some (left A x a)) < key A x (some (left A x b)) :=
  (sandwich A x a _ (h.trans_eq (rank_left A x b).symm)).1

end TopologyByExample.Spaces.LotKey

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.LotCard
section _Consolidated_003

/-!
# Distinct regular cardinal labels for ordered spaces

Embed the index set in the alphabet of the rigid tree, then use the labels
of the corresponding one-letter lists. Each is an uncountable successor
cardinal, so a smaller set of ordinals cannot be cofinal in its initial ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Cardinal Order

namespace TopologyByExample.Spaces.LotCard

open BranchCard (I)

variable {α : Type} [h : Fact (#α ≤ #I)]

private noncomputable def code : α ↪ I := Classical.choice ((le_def α I).mp h.out)

/-- Assign distinct uncountable regular cardinals no larger than the alphabet. -/
noncomputable def label (x : α) : Cardinal.{0} := BranchCard.k [code x]

theorem large (x : α) : ℵ₀ < label x := BranchCard.large _

theorem bound (x : α) : label x ≤ #I := BranchCard.bound _

theorem inj : Function.Injective (label (α := α)) :=
  fun _ _ he ↦ code.injective (List.cons.inj (BranchCard.inj he)).1

theorem regular (x : α) : (label x).IsRegular := by
  obtain ⟨c, hc, he⟩ := BranchCard.successor [code x]
  rw [label, he]
  exact Cardinal.isRegular_succ hc

/-- A set smaller than a label is strictly bounded in its initial ordinal. -/
theorem small_bounded (x : α) (S : Set (label x).ord.ToType) (hs : #S < label x) :
    ∃ i : (label x).ord.ToType, ∀ j ∈ S, j < i := by
  apply not_isCofinal_iff.mp
  intro hc
  have hle := Order.cof_le hc
  rw [Ordinal.cof_toType, (regular x).cof_ord] at hle
  exact hs.not_ge hle

end TopologyByExample.Spaces.LotCard

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.OrderedTree
section _Consolidated_004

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

end
end _Consolidated_004
