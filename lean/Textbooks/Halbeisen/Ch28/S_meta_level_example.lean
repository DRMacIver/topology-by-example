/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch28

/-!
# Halbeisen 28.S.meta_level_example: two sets of a product tree condition

The example fixes a perfect tree `T₀` (a condition of Shelah's product tree forcing) and two nodes `η`, `η'` at
level 2, and reads off, from the sets `Θ_η` and `Θ_η'` and the first meta-levels drawn in the book's figure, that
`3` lies in `fbt_1(T₀)` but not in `fbt_2(T₀)`. The book gives `T₀` only through that figure, which shows its
first three meta-levels and no formula. The Lean statements therefore take an arbitrary perfect tree `T₀` and
record the drawn part as hypotheses: the sets `Θ_η` and `Θ_η'` as sets of binary sequences, and that the set
`Θ` of every node of level `2` of `T₀` is one of the five sets drawn for the level-2 nodes in the figure. The bit
labels of the drawn sets are not given in the text; the Lean sets are the shapes read off the figure, with the first
coordinate as the first bit and the left branch of each split as `0`. The level of `η` and `η'` is the book's `η ∈ T|_3`
(so `η.1 = 2`). That each level-2 node's set is one of the five drawn
sets is a hypothesis taken from the figure, not derived; the reviewer should decide whether this is the intended
reading. The book's `T₀` is nonempty, as drawn, and the membership claim assumes this. Nothing in the item is
deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 28.S.meta_level_example (figure). The set of the four binary sequences of length `3` drawn as the
set `Θ` of the node `η` in the figure. Read off the figure; the bit labels are not in the text. -/
def figureThetaEta : Set (Fin 3 → Fin 2) :=
  {![0, 0, 0], ![1, 0, 0], ![1, 0, 1], ![1, 1, 1]}

/-- Halbeisen 28.S.meta_level_example (figure). The set of the five binary sequences of length `3` drawn for
`η'` in the figure. Read off the figure; the bit labels are not in the text. -/
def figureThetaEtaPrime : Set (Fin 3 → Fin 2) :=
  {![0, 0, 1], ![0, 1, 0], ![1, 0, 0], ![1, 0, 1], ![1, 1, 1]}

/-- Halbeisen 28.S.meta_level_example (figure). The set of the five binary sequences of length `3` drawn for
the leftmost level-2 node of the figure. Read off the figure; the bit labels are not in the text. -/
def figureThetaLeftA : Set (Fin 3 → Fin 2) :=
  {![0, 0, 0], ![0, 0, 1], ![0, 1, 0], ![1, 0, 0], ![1, 0, 1]}

/-- Halbeisen 28.S.meta_level_example (figure). The set of the four binary sequences of length `3` drawn for
the middle level-2 node of the figure's left group. Read off the figure; the bit labels are not in the text. -/
def figureThetaLeftB : Set (Fin 3 → Fin 2) :=
  {![0, 0, 0], ![0, 1, 0], ![0, 1, 1], ![1, 1, 0]}

/-- Halbeisen 28.S.meta_level_example (figure). The set of the six binary sequences of length `3` drawn for
the rightmost level-2 node of the figure's left group. Read off the figure; the bit labels are not in the text. -/
def figureThetaLeftC : Set (Fin 3 → Fin 2) :=
  {![0, 0, 0], ![0, 0, 1], ![0, 1, 0], ![1, 0, 0], ![1, 0, 1], ![1, 1, 0]}

/-- Halbeisen 28.S.meta_level_example (figure). The five sets drawn as `Θ` for the five level-2 nodes of the
figure: the three in the left group, and `Θ_η` and `Θ_η'`. -/
def figureLevelTwo : Set (Set (Fin 3 → Fin 2)) :=
  {figureThetaLeftA, figureThetaLeftB, figureThetaLeftC, figureThetaEta, figureThetaEtaPrime}

/-- Halbeisen 28.S.meta_level_example, first claim. For a perfect tree `T₀` and a node `η` of level `2`
(the book's `η ∈ T₀|_3`) whose set `Θ_η` is the figure's set, the set `Θ_η` meets the first-bit condition of a
`1`-tree and fails the two-bit condition of a `2`-tree.
The hypothesis `hshape` gives `Θ_η` as the figure's set, read through the identification of
`Fin (η.1 + 1)` with `Fin 3` that the level of `η` provides. -/
theorem theta_eta_isKTree_one_not_two (T₀ : Set ProductTreeNode) (hT₀ : IsPerfectProductTree T₀)
    (η : ProductTreeNode) (hη : η ∈ treeAtLevel T₀ 3)
    (hshape : ∀ t : Fin (η.1 + 1) → Fin 2,
      t ∈ thetaSet T₀ η ↔ (fun i : Fin 3 => t (Fin.cast hη.2.symm i)) ∈ figureThetaEta) :
    IsKTree 1 (thetaSet T₀ η) ∧ ¬ IsKTree 2 (thetaSet T₀ η) := by
  sorry

/-- Halbeisen 28.S.meta_level_example, second claim. For a perfect tree `T₀` and a node `η'` of level `2`
whose set `Θ_η'` is the figure's set, the set `Θ_η'` satisfies the two-bit condition of a `2`-tree and fails
the three-bit condition of a `3`-tree. Hypotheses are as for the
first claim, with `η'` and the figure's set for `η'`. -/
theorem theta_eta_prime_isKTree_two_not_three (T₀ : Set ProductTreeNode)
    (hT₀ : IsPerfectProductTree T₀) (η' : ProductTreeNode) (hη' : η' ∈ treeAtLevel T₀ 3)
    (hshape' : ∀ t : Fin (η'.1 + 1) → Fin 2,
      t ∈ thetaSet T₀ η' ↔ (fun i : Fin 3 => t (Fin.cast hη'.2.symm i)) ∈ figureThetaEtaPrime) :
    IsKTree 2 (thetaSet T₀ η') ∧ ¬ IsKTree 3 (thetaSet T₀ η') := by
  sorry

/-- Halbeisen 28.S.meta_level_example, the membership `3 ∈ fbt_1(T₀)`. For a nonempty perfect tree `T₀` whose
level-2 nodes carry the drawn sets: for each `x ∈ T₀|_3`, the set `Θ_x` is one of the five sets of the figure
(read through `x.1 + 1 = 3`). Then the number `3` lies in `fbt_1(T₀)`. -/
theorem three_mem_fbt_one (T₀ : Set ProductTreeNode) (hT₀ : IsPerfectProductTree T₀) (hne : T₀.Nonempty)
    (hfig : ∀ x (hx : x ∈ treeAtLevel T₀ 3), ∃ S ∈ figureLevelTwo, ∀ t : Fin (x.1 + 1) → Fin 2,
      t ∈ thetaSet T₀ x ↔
        (fun i : Fin 3 => t (Fin.cast hx.2.symm i)) ∈ S) :
    (3 : ℕ) ∈ fbt 1 T₀ := by
  sorry

/-- Halbeisen 28.S.meta_level_example, the non-membership `3 ∉ fbt_2(T₀)`. For a perfect tree `T₀` and a node
`η` of level `2` whose set `Θ_η` is the figure's set, the number `3` does not lie in `fbt_2(T₀)`. -/
theorem three_not_mem_fbt_two (T₀ : Set ProductTreeNode) (hT₀ : IsPerfectProductTree T₀)
    (η : ProductTreeNode) (hη : η ∈ treeAtLevel T₀ 3)
    (hshape : ∀ t : Fin (η.1 + 1) → Fin 2,
      t ∈ thetaSet T₀ η ↔ (fun i : Fin 3 => t (Fin.cast hη.2.symm i)) ∈ figureThetaEta) :
    (3 : ℕ) ∉ fbt 2 T₀ := by
  sorry

end Halbeisen
