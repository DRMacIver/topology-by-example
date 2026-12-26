/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.BinarySouslinTree

/-!
# A splitting Souslin tree as input for a Dowker space

The construction only needs the order of the tree, its levels and the countability
of antichains. Nodes at a limit level are distinguished by their predecessors. The
binary tree hypothesis of the library supplies all these facts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Order

namespace TopologyByExample.SouslinDowker

/-- A normal splitting Souslin tree with distinct branches at limit levels. -/
structure Tree where
  /-- Nodes of the tree. -/
  Node : Type
  /-- At least one node exists. -/
  nonempty : Nonempty Node
  /-- The order type of the strict predecessors. -/
  height : Node → OmegaOne
  /-- The reflexive tree order. -/
  Prefix : Node → Node → Prop
  /-- Reflexivity of the tree order. -/
  refl : ∀ x, Prefix x x
  /-- Transitivity of the tree order. -/
  trans : ∀ {x y z}, Prefix x y → Prefix y z → Prefix x z
  /-- The tree order respects levels. -/
  height_le : ∀ {x y}, Prefix x y → height x ≤ height y
  /-- Nodes at the same level are incomparable. -/
  eq_of_prefix : ∀ {x y}, Prefix x y → height x = height y → x = y
  /-- Predecessors are ordered by height. -/
  compare : ∀ {x y z}, Prefix x z → Prefix y z → height x ≤ height y → Prefix x y
  /-- Every lower level contains a predecessor. -/
  initial : ∀ x a, a ≤ height x → ∃ s, height s = a ∧ Prefix s x
  /-- Every higher level contains an extension. -/
  normal : ∀ x a, height x ≤ a → ∃ s, height s = a ∧ Prefix x s
  /-- Between any two levels there are alternative extensions. -/
  split : ∀ {s x}, Prefix s x → height s < height x →
    ∃ y, height y = height x ∧ Prefix s y ∧ y ≠ x
  /-- Distinct nodes at a limit level have different predecessors below it. -/
  separate : ∀ {x y}, IsSuccLimit (height x) → height x = height y → x ≠ y →
    ∃ s, Prefix s x ∧ height s < height x ∧ ¬Prefix s y
  /-- Every antichain is countable. -/
  antichains : ∀ A : Set Node, (∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬Prefix x y) → A.Countable

namespace Tree

variable (T : Tree) {x y z : T.Node}

/-- Two predecessors on the same level are equal. -/
theorem unique (hx : T.Prefix x z) (hy : T.Prefix y z)
    (he : T.height x = T.height y) : x = y := T.eq_of_prefix (T.compare hx hy he.le) he

/-- Consequence of normality and nonemptiness. -/
theorem onto : Function.Surjective T.height := by
  intro a
  obtain ⟨x⟩ := T.nonempty
  rcases le_total a (T.height x) with h | h
  · obtain ⟨s, hs, _⟩ := T.initial x a h
    exact ⟨s, hs⟩
  · obtain ⟨s, hs, _⟩ := T.normal x a h
    exact ⟨s, hs⟩

/-- Every level is countable. -/
theorem countable_level (a : OmegaOne) : {x | T.height x = a}.Countable :=
  T.antichains _ fun _ hx _ hy hn hp ↦ hn (T.eq_of_prefix hp
    ((show _ = a from hx).trans (show _ = a from hy).symm))

/-- Countably many points lie at or below any fixed level. -/
theorem countable_below (a : OmegaOne) : {x | T.height x ≤ a}.Countable := by
  refine ((OmegaOne.countable_Iic a).biUnion fun i _ ↦ T.countable_level i).mono ?_
  exact fun x hx ↦ mem_iUnion₂.mpr ⟨T.height x, hx, rfl⟩

/-- There is no branch through all levels. Choosing an alternative at each successor
level would yield an uncountable antichain. -/
theorem no_branch (b : OmegaOne → T.Node) (hb : ∀ a, T.height (b a) = a)
    (hp : ∀ a d, a ≤ d → T.Prefix (b a) (b d)) : False := by
  choose c hc hc' hne using fun a ↦ T.split (hp a (succ a) (le_succ _))
    (by rw [hb, hb]; exact lt_succ _)
  have hh (a) : T.height (c a) = succ a := (hc a).trans (hb _)
  have hi : Function.Injective c := fun a d he ↦ succ_injective
    ((hh a).symm.trans ((congrArg T.height he).trans (hh d)))
  have hcount : (range c).Countable := by
    apply T.antichains
    rintro _ ⟨a, rfl⟩ _ ⟨d, rfl⟩ hn h
    have had := T.height_le h
    rw [hh, hh, succ_le_succ_iff] at had
    have hs : succ a ≤ d := succ_le_of_lt (had.lt_of_ne fun e ↦ hn (congrArg c e))
    exact hne a (T.unique h (T.trans (hp _ _ hs) (hc' d)) (hc a))
  apply not_countable_univ (α := OmegaOne)
  apply countable_of_injective_of_countable_image hi.injOn
  rwa [image_univ]

end Tree

open SuslinLine

/-- Prefixes of equal height in a binary tree are equal. -/
theorem binary_eq (T : BinarySouslinTree) {x y : T.Node}
    (hp : T.Prefix x y) (hh : T.height x = T.height y) : x = y := by
  apply Subtype.ext
  funext a
  by_cases ha : a < T.height x
  · exact hp.2 a ha
  · exact (T.zero _ _ (le_of_not_gt ha)).trans (T.zero _ _ (hh ▸ le_of_not_gt ha)).symm

/-- A binary split can be continued to any higher level. -/
theorem binary_split (T : BinarySouslinTree) {s x : T.Node}
    (_hp : T.Prefix s x) (hh : T.height s < T.height x) :
    ∃ y, T.height y = T.height x ∧ T.Prefix s y ∧ y ≠ x := by
  obtain ⟨z, hz, hs, hn⟩ : ∃ z, T.height z = succ (T.height s) ∧ T.Prefix s z ∧
      z.val (T.height s) ≠ x.val (T.height s) := by
    rcases T.binary x _ hh with he | he
    · exact ⟨_, T.height_right s, T.prefix_right s, by rw [T.right_value, he]; decide⟩
    · exact ⟨_, T.height_left s, T.prefix_left s, by rw [T.left_value, he]; decide⟩
  obtain ⟨y, hy, hz'⟩ := T.normal z (T.height x) (hz ▸ succ_le_of_lt hh)
  refine ⟨y, hy, T.prefix_trans hs hz', fun he ↦ ?_⟩
  subst y
  exact hn (hz'.2 _ (by rw [hz]; exact lt_succ _))

/-- Distinct binary sequences of limit length differ on some proper initial segment. -/
theorem binary_separate (T : BinarySouslinTree) {x y : T.Node}
    (hl : IsSuccLimit (T.height x)) (he : T.height x = T.height y) (hne : x ≠ y) :
    ∃ s, T.Prefix s x ∧ T.height s < T.height x ∧ ¬ T.Prefix s y := by
  by_contra! h
  apply hne
  refine binary_eq T ⟨he.le, fun a ha ↦ ?_⟩ he
  obtain ⟨s, hs, hp⟩ := T.initial x (succ a) (hl.succ_lt ha).le
  have hs' : a < T.height s := by rw [hs]; exact lt_succ _
  exact (hp.2 _ hs').symm.trans
    ((h s hp (hs.symm ▸ hl.succ_lt ha)).2 _ hs')

/-- The prefix order of a normal binary Souslin tree has all the required properties. -/
def ofBinary (T : BinarySouslinTree) : Tree where
  Node := T.Node
  nonempty := T.nonempty.to_subtype
  height := T.height
  Prefix := T.Prefix
  refl := T.prefix_refl
  trans := T.prefix_trans
  height_le h := h.1
  eq_of_prefix := binary_eq T
  compare h h' he := ⟨he, fun _ ha ↦ (h.2 _ ha).trans (h'.2 _ (ha.trans_le he)).symm⟩
  initial := T.initial
  normal := T.normal
  split := binary_split T
  separate := binary_separate T
  antichains := T.antichains

end TopologyByExample.SouslinDowker
