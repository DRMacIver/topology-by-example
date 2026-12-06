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

/-- Every drawn set of level-2 nodes has a member with each possible first bit. -/
private lemma figure_first_bit {S : Set (Fin 3 → Fin 2)} (hS : S ∈ figureLevelTwo) (b : Fin 2) :
    ∃ s ∈ S, s 0 = b := by
  simp only [figureLevelTwo, figureThetaLeftA, figureThetaLeftB, figureThetaLeftC, figureThetaEta,
    figureThetaEtaPrime, Set.mem_insert_iff, Set.mem_singleton_iff] at hS
  rcases hS with rfl | rfl | rfl | rfl | rfl <;> fin_cases b
  -- the five drawn sets, each with a member of first bit `0` and one of first bit `1`
  · exact ⟨![0, 0, 0], by simp, rfl⟩
  · exact ⟨![1, 0, 0], by simp, rfl⟩
  · exact ⟨![0, 0, 0], by simp, rfl⟩
  · exact ⟨![1, 1, 0], by simp, rfl⟩
  · exact ⟨![0, 0, 0], by simp, rfl⟩
  · exact ⟨![1, 0, 0], by simp, rfl⟩
  · exact ⟨![0, 0, 0], by simp, rfl⟩
  · exact ⟨![1, 0, 0], by simp, rfl⟩
  · exact ⟨![0, 0, 1], by simp, rfl⟩
  · exact ⟨![1, 0, 0], by simp, rfl⟩

/-- Transport of a member of a drawn set back to the level of a node: the lift of `s` to `Fin m → Fin 2`. -/
private lemma fig_lift {m : ℕ} {Θ : Set (Fin m → Fin 2)} {S : Set (Fin 3 → Fin 2)} (hm : m = 3)
    (hΘ : ∀ t : Fin m → Fin 2, t ∈ Θ ↔ (fun i : Fin 3 => t (Fin.cast hm.symm i)) ∈ S)
    {s : Fin 3 → Fin 2} (hs : s ∈ S) : (fun j : Fin m => s (Fin.cast hm j)) ∈ Θ := by
  rw [hΘ]
  have e : (fun i : Fin 3 => (fun j : Fin m => s (Fin.cast hm j)) (Fin.cast hm.symm i)) = s := by
    funext i
    simp
  rw [e]
  exact hs

/-- A set `Θ` whose drawn transport `S` meets every first bit is a `1`-tree. -/
private lemma fig_isKTree_one {m : ℕ} {Θ : Set (Fin m → Fin 2)} {S : Set (Fin 3 → Fin 2)} (hm : m = 3)
    (hΘ : ∀ t : Fin m → Fin 2, t ∈ Θ ↔ (fun i : Fin 3 => t (Fin.cast hm.symm i)) ∈ S)
    (hS : ∀ b : Fin 2, ∃ s ∈ S, s 0 = b) : IsKTree 1 Θ := by
  refine ⟨?_, ?_⟩
  · obtain ⟨s, hs, -⟩ := hS 0
    exact ⟨_, fig_lift hm hΘ hs⟩
  · ext f
    simp only [binRestrict, fullBinaryTree, Set.mem_ofPred_eq, Set.mem_univ, iff_true]
    obtain ⟨s, hs, hs0⟩ := hS (f 0)
    refine ⟨fun j : Fin m => s (Fin.cast hm j), fig_lift hm hΘ hs, by omega, ?_⟩
    funext i
    fin_cases i
    simp [hs0]

/-- A set `Θ` whose drawn transport `S` meets every prefix of length `2` is a `2`-tree. -/
private lemma fig_isKTree_two {m : ℕ} {Θ : Set (Fin m → Fin 2)} {S : Set (Fin 3 → Fin 2)} (hm : m = 3)
    (hΘ : ∀ t : Fin m → Fin 2, t ∈ Θ ↔ (fun i : Fin 3 => t (Fin.cast hm.symm i)) ∈ S)
    (hS : ∀ p0 p1 : Fin 2, ∃ s ∈ S, s 0 = p0 ∧ s 1 = p1) : IsKTree 2 Θ := by
  refine ⟨?_, ?_⟩
  · obtain ⟨s, hs, -⟩ := hS 0 0
    exact ⟨_, fig_lift hm hΘ hs⟩
  · ext f
    simp only [binRestrict, fullBinaryTree, Set.mem_ofPred_eq, Set.mem_univ, iff_true]
    obtain ⟨s, hs, h0, h1⟩ := hS (f 0) (f 1)
    refine ⟨fun j : Fin m => s (Fin.cast hm j), fig_lift hm hΘ hs, by omega, ?_⟩
    funext i
    fin_cases i
    · simp [h0]
    · simp [h1]

/-- If the drawn transport `S` has no member with prefix `01`, then `Θ` is not a `2`-tree. -/
private lemma fig_not_isKTree_two {m : ℕ} {Θ : Set (Fin m → Fin 2)} {S : Set (Fin 3 → Fin 2)} (hm : m = 3)
    (hΘ : ∀ t : Fin m → Fin 2, t ∈ Θ ↔ (fun i : Fin 3 => t (Fin.cast hm.symm i)) ∈ S)
    (hS : ∀ s ∈ S, ¬ (s 0 = 0 ∧ s 1 = 1)) : ¬ IsKTree 2 Θ := by
  intro h
  have hmem : (![0, 1] : Fin 2 → Fin 2) ∈ binRestrict 2 Θ := by
    rw [h.2]
    trivial
  obtain ⟨t, ht, h2, hf⟩ := hmem
  have e0 := congrFun hf 0
  have e1 := congrFun hf 1
  have c0 : Fin.cast hm.symm (0 : Fin 3) = Fin.castLE h2 (0 : Fin 2) := Fin.ext rfl
  have c1 : Fin.cast hm.symm (1 : Fin 3) = Fin.castLE h2 (1 : Fin 2) := Fin.ext rfl
  apply hS _ ((hΘ t).1 ht)
  constructor
  · show t (Fin.cast hm.symm 0) = 0
    rw [c0]
    exact e0.symm
  · show t (Fin.cast hm.symm 1) = 1
    rw [c1]
    exact e1.symm

/-- If no member of the drawn transport `S` is zero in some coordinate, then `Θ` is not a `3`-tree. -/
private lemma fig_not_isKTree_three {m : ℕ} {Θ : Set (Fin m → Fin 2)} {S : Set (Fin 3 → Fin 2)} (hm : m = 3)
    (hΘ : ∀ t : Fin m → Fin 2, t ∈ Θ ↔ (fun i : Fin 3 => t (Fin.cast hm.symm i)) ∈ S)
    (hS : ∀ s ∈ S, ∃ i, s i ≠ 0) : ¬ IsKTree 3 Θ := by
  intro h
  have hmem : (0 : Fin 3 → Fin 2) ∈ binRestrict 3 Θ := by
    rw [h.2]
    trivial
  obtain ⟨t, ht, h3, hf⟩ := hmem
  obtain ⟨i, hi⟩ := hS _ ((hΘ t).1 ht)
  apply hi
  have c : Fin.cast hm.symm i = Fin.castLE h3 i := Fin.ext rfl
  show t (Fin.cast hm.symm i) = 0
  rw [c]
  exact (congrFun hf i).symm

/-- The drawn set `Θ_η` has no member with prefix `01`. -/
private lemma figureThetaEta_no_prefix : ∀ s ∈ figureThetaEta, ¬ (s 0 = 0 ∧ s 1 = 1) := by
  intro s hs
  simp only [figureThetaEta, Set.mem_insert_iff, Set.mem_singleton_iff] at hs
  rcases hs with rfl | rfl | rfl | rfl <;> decide

/-- The drawn set `Θ_η'` has no member equal to the zero sequence. -/
private lemma figureThetaEtaPrime_ne_zero : ∀ s ∈ figureThetaEtaPrime, ∃ i, s i ≠ 0 := by
  intro s hs
  simp only [figureThetaEtaPrime, Set.mem_insert_iff, Set.mem_singleton_iff] at hs
  rcases hs with rfl | rfl | rfl | rfl | rfl <;> decide

/-- Halbeisen 28.S.meta_level_example, first claim.For a perfect tree `T₀` and a node `η` of level `2`
(the book's `η ∈ T₀|_3`) whose set `Θ_η` is the figure's set, the set `Θ_η` meets the first-bit condition of a
`1`-tree and fails the two-bit condition of a `2`-tree.
The hypothesis `hshape` gives `Θ_η` as the figure's set, read through the identification of
`Fin (η.1 + 1)` with `Fin 3` that the level of `η` provides. -/
theorem theta_eta_isKTree_one_not_two (T₀ : Set ProductTreeNode) (hT₀ : IsPerfectProductTree T₀)
    (η : ProductTreeNode) (hη : η ∈ treeAtLevel T₀ 3)
    (hshape : ∀ t : Fin (η.1 + 1) → Fin 2,
      t ∈ thetaSet T₀ η ↔ (fun i : Fin 3 => t (Fin.cast hη.2.symm i)) ∈ figureThetaEta) :
    IsKTree 1 (thetaSet T₀ η) ∧ ¬ IsKTree 2 (thetaSet T₀ η) := by
  have _ := hT₀
  refine ⟨fig_isKTree_one hη.2 hshape ?_, fig_not_isKTree_two hη.2 hshape figureThetaEta_no_prefix⟩
  intro b
  fin_cases b
  · exact ⟨![0, 0, 0], by simp [figureThetaEta], rfl⟩
  · exact ⟨![1, 0, 0], by simp [figureThetaEta], rfl⟩

/-- Halbeisen 28.S.meta_level_example, second claim. For a perfect tree `T₀` and a node `η'` of level `2`
whose set `Θ_η'` is the figure's set, the set `Θ_η'` satisfies the two-bit condition of a `2`-tree and fails
the three-bit condition of a `3`-tree. Hypotheses are as for the
first claim, with `η'` and the figure's set for `η'`. -/
theorem theta_eta_prime_isKTree_two_not_three (T₀ : Set ProductTreeNode)
    (hT₀ : IsPerfectProductTree T₀) (η' : ProductTreeNode) (hη' : η' ∈ treeAtLevel T₀ 3)
    (hshape' : ∀ t : Fin (η'.1 + 1) → Fin 2,
      t ∈ thetaSet T₀ η' ↔ (fun i : Fin 3 => t (Fin.cast hη'.2.symm i)) ∈ figureThetaEtaPrime) :
    IsKTree 2 (thetaSet T₀ η') ∧ ¬ IsKTree 3 (thetaSet T₀ η') := by
  have _ := hT₀
  refine ⟨fig_isKTree_two hη'.2 hshape' ?_, fig_not_isKTree_three hη'.2 hshape' figureThetaEtaPrime_ne_zero⟩
  intro p0 p1
  fin_cases p0 <;> fin_cases p1
  · exact ⟨![0, 0, 1], by simp [figureThetaEtaPrime], rfl, rfl⟩
  · exact ⟨![0, 1, 0], by simp [figureThetaEtaPrime], rfl, rfl⟩
  · exact ⟨![1, 0, 0], by simp [figureThetaEtaPrime], rfl, rfl⟩
  · exact ⟨![1, 1, 1], by simp [figureThetaEtaPrime], rfl, rfl⟩

/-- Halbeisen 28.S.meta_level_example, the membership `3 ∈ fbt_1(T₀)`. For a nonempty perfect tree `T₀` whose
level-2 nodes carry the drawn sets: for each `x ∈ T₀|_3`, the set `Θ_x` is one of the five sets of the figure
(read through `x.1 + 1 = 3`). Then the number `3` lies in `fbt_1(T₀)`. -/
theorem three_mem_fbt_one (T₀ : Set ProductTreeNode) (hT₀ : IsPerfectProductTree T₀) (hne : T₀.Nonempty)
    (hfig : ∀ x (hx : x ∈ treeAtLevel T₀ 3), ∃ S ∈ figureLevelTwo, ∀ t : Fin (x.1 + 1) → Fin 2,
      t ∈ thetaSet T₀ x ↔
        (fun i : Fin 3 => t (Fin.cast hx.2.symm i)) ∈ S) :
    (3 : ℕ) ∈ fbt 1 T₀ := by
  have _ := hT₀
  have _ := hne
  rw [mem_fbt_iff]
  intro x hx
  obtain ⟨S, hS, hxS⟩ := hfig x hx
  exact fig_isKTree_one hx.2 hxS (figure_first_bit hS)

/-- Halbeisen 28.S.meta_level_example, the non-membership `3 ∉ fbt_2(T₀)`. For a perfect tree `T₀` and a node
`η` of level `2` whose set `Θ_η` is the figure's set, the number `3` does not lie in `fbt_2(T₀)`. -/
theorem three_not_mem_fbt_two (T₀ : Set ProductTreeNode) (hT₀ : IsPerfectProductTree T₀)
    (η : ProductTreeNode) (hη : η ∈ treeAtLevel T₀ 3)
    (hshape : ∀ t : Fin (η.1 + 1) → Fin 2,
      t ∈ thetaSet T₀ η ↔ (fun i : Fin 3 => t (Fin.cast hη.2.symm i)) ∈ figureThetaEta) :
    (3 : ℕ) ∉ fbt 2 T₀ := by
  have _ := hT₀
  intro h
  rw [mem_fbt_iff] at h
  exact fig_not_isKTree_two hη.2 hshape figureThetaEta_no_prefix (h η hη)

end Halbeisen
