/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterWords.Stars
public import TopologyByExample.Spaces.OrderedTree

/-!
# Lexicographic order with the terminator between two alphabets

Allow a final segment of each alphabet at a word. On the left use
the given order and on the right the reverse order, with the empty
continuation between them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree.Sided

variable {L R : Type} [LinearOrder L] [LinearOrder R]

open Spaces

/-- A set of letters contains both a left and a right tail. -/
def tails (L R : Type) [LinearOrder L] [LinearOrder R] : Filter (L ⊕ R) :=
  map Sum.inl atTop ⊔ map Sum.inr atTop

/-- The tree with two tails at each word. -/
abbrev Word (L R : Type) [LinearOrder L] [LinearOrder R] := Tree (tails L R)

/-- Both tails may be shortened independently. -/
theorem mem_tails {A : Set (L ⊕ R)} :
    A ∈ tails L R ↔ (∀ᶠ a in atTop, Sum.inl a ∈ A) ∧ ∀ᶠ b in atTop, Sum.inr b ∈ A :=
  Iff.rfl

/-- When neither alphabet has a last letter, any letter may be omitted. -/
theorem omits [NoMaxOrder L] [NoMaxOrder R] : OmitsPoints (tails L R) := by
  rintro (a | b)
  · refine mem_tails.mpr ⟨?_,Eventually.of_forall fun _ ↦ Sum.inr_ne_inl⟩
    filter_upwards [eventually_gt_atTop a] with i hi
    exact fun he ↦ hi.ne (Sum.inl.inj he).symm
  refine mem_tails.mpr ⟨Eventually.of_forall fun _ ↦ Sum.inl_ne_inr,?_⟩
  filter_upwards [eventually_gt_atTop b] with i hi
  exact fun he ↦ hi.ne (Sum.inr.inj he).symm

/-- The left alphabet, a terminator, then the reversed right alphabet. -/
abbrev Value (L R : Type) := L ⊕ₗ (Unit ⊕ₗ Rᵒᵈ)

/-- The ordering key used uniformly along the tree. -/
def key (_ : List (L ⊕ R)) : Option (L ⊕ R) → Value L R
  | none => toLex (.inr (toLex (.inl ())))
  | some (.inl a) => toLex (.inl a)
  | some (.inr b) => toLex (.inr (toLex (.inr (OrderDual.toDual b))))

omit [LinearOrder L] [LinearOrder R] in
theorem key_injective (s : List (L ⊕ R)) : Injective (key s) := by
  rintro (_ | (_ | _)) (_ | (_ | _)) <;> simp [key]

/-- Read words in extension order, reversing the storage convention. -/
def read (x : Word L R) : LotOrder.X (key (L := L) (R := R)) := List.reverse x

/-- The lexicographic order for the common ordering key. -/
local instance : LinearOrder (LotOrder.X (key (L := L) (R := R))) :=
  LotOrder.order key key_injective

/-- The order compares the first different letters, using the
terminator when a word ends there. -/
scoped instance order : LinearOrder (Word L R) :=
  LinearOrder.lift' read (fun _ _ h ↦ List.reverse_injective h)

private theorem read_child {x y : Word L R} {i : L ⊕ R} (h : y ∈ cone (ext i x)) :
    ∃ u, read y = LotOrder.pt key (List.reverse x ++ i :: u) := by
  obtain ⟨u,rfl⟩ := h
  refine ⟨List.reverse u,?_⟩
  have h (z : List (L ⊕ R)) : (u ++ i :: z).reverse = z.reverse ++ i :: u.reverse := by
    simp
  exact h x

/-- Compare all points in distinct child cones from the key. -/
theorem compare_child {s x y : Word L R} {i j : L ⊕ R} (hx : x ∈ cone (ext i s))
    (hy : y ∈ cone (ext j s)) (h : key (List.reverse s) (some i) <
      key (List.reverse s) (some j)) : x < y := by
  obtain ⟨u,hu⟩ := read_child hx
  obtain ⟨v,hv⟩ := read_child hy
  change read x < read y
  rw [hu,hv]
  exact LotOrder.less _ key_injective _ i j u v h

/-- Every left child cone precedes its parent. -/
theorem left {s x : Word L R} {a : L} (h : x ∈ cone (ext (.inl a) s)) : x < s := by
  obtain ⟨u,hu⟩ := read_child h
  change read x < read s
  rw [hu]
  exact LotOrder.before _ key_injective _ (.inl a) u (Sum.Lex.inl_lt_inr _ _)

/-- Every right child cone follows its parent. -/
theorem right {s x : Word L R} {b : R} (h : x ∈ cone (ext (.inr b) s)) : s < x := by
  obtain ⟨u,hu⟩ := read_child h
  change read s < read x
  rw [hu]
  exact LotOrder.after _ key_injective _ (.inr b) u
    (Sum.Lex.inr_lt_inr_iff.mpr (Sum.Lex.inl_lt_inr _ _))

/-- An outside word precedes one point in a cone if and only if it
precedes the centre. -/
theorem outside {s x y : Word L R} (hx : x ∉ cone s) (hy : y ∈ cone s) :
    x < s ↔ x < y := by
  obtain ⟨u,rfl⟩ := hy
  have h (p q : List (L ⊕ R)) (hp : ¬ p <:+ q) :
      LotOrder.pt key q.reverse < LotOrder.pt key p.reverse ↔
        LotOrder.pt key q.reverse < LotOrder.pt key (u ++ p).reverse := by
    have hn : ¬ p.reverse <+: q.reverse := by
      rintro ⟨v,hv⟩
      refine hp ⟨v.reverse,?_⟩
      simpa only [List.reverse_append,List.reverse_reverse] using congrArg List.reverse hv
    rw [List.reverse_append]
    exact LotOrder.outside _ key_injective _ _ hn _
  exact h s x hx

end TopologyByExample.FilterTree.Sided
