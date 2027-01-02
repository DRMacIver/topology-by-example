/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ContactRigid.Groups.LineActions
public import TopologyByExample.Spaces.ContactRigid.Groups.ProjectivePairs
public import TopologyByExample.Spaces.ContactRigid.Groups.FinitaryWords
import TopologyByExample.Spaces.ContactRigid.Groups.ProjectiveProductEscape

/-!
# Products with a projective line

Let the product of a group and a projective group act coordinatewise on the product of a sparse
action and a projective line. This action is sparse and escaping. Whether two points can be
interchanged depends only on the first factor.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

open ContactRigid ProjectiveAction

/-- Finitary permutations acting on words. -/
instance FinitaryWords.sparse : SparseAction FinitaryWords.G FinitaryWords.Word where
  countable_group := inferInstance
  countable_points := inferInstance
  transitive := FinitaryWords.trans
  sparse := FinitaryWords.sparse_fixed

/-- Finitary permutations have finite order and each fixes a word, but some two words cannot be
interchanged. Infinitely many words can be chosen so that a nonidentity permutation preserves only
finitely many of them, even after the letters zero and one are identified. -/
theorem FinitaryWords.word_facts :
    (∀ g : FinitaryWords.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) ∧
    (∀ g : FinitaryWords.G, ∃ x : FinitaryWords.Word, g • x = x) ∧
    (∃ x y : FinitaryWords.Word, ∀ g : FinitaryWords.G, g • x = y → g • y ≠ x) ∧
    ∃ D : Set FinitaryWords.Word, D.Infinite ∧
      ∀ g : FinitaryWords.G, g ≠ 1 → {x ∈ D | FinitaryWords.paired (g • x) x}.Finite :=
  ⟨FinitaryWords.periodic, FinitaryWords.fixed, FinitaryWords.unswappable,
    FinitaryWords.sparse_paired⟩

/-- The product of a set and a projective line, with the coordinatewise action. -/
def ProjectiveProduct (X K : Type) : Type := X × Option K

namespace ProjectiveProduct

variable {G X K : Type} [Group G] [MulAction G X] [Field K]

noncomputable instance : MulAction (G × projective K) (ProjectiveProduct X K) :=
  ProjectiveMixed.coord

theorem smul_def (g : G × projective K) (x : ProjectiveProduct X K) :
    g • x = ((g.1 • x.1, g.2 • x.2) : X × Option K) := rfl

/-- A sparse action times a projective line. -/
instance escaping [h : SparseAction G X] [Countable K] [IsAlgClosed K] [NeZero (2 : K)] :
    EscapingAction (G × projective K) (ProjectiveProduct X K) where
  countable_group := have := h.countable_group; inferInstance
  countable_points :=
    have := h.countable_points; inferInstanceAs (Countable (X × Option K))
  transitive := ProjectiveMixed.transitive h.transitive
  sparse := by
    have := h.countable_points
    obtain ⟨D, hd, hf⟩ := h.sparse
    exact ProjectiveMixed.graph_set hd hf
  escapes := by
    obtain ⟨D, hd, _⟩ := h.sparse
    obtain ⟨x, _⟩ := hd.nonempty
    exact ⟨(x, none), ProjectiveMixed.escape x⟩

/-- Coordinatewise periods have a common multiple. -/
theorem periodic (per : ∀ g : G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1)
    (per' : ∀ g : projective K, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) (g : G × projective K) :
    ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := by
  obtain ⟨m, hm, h⟩ := per g.1
  obtain ⟨n, hn, h'⟩ := per' g.2
  refine ⟨m * n, Nat.mul_pos hm hn, Prod.ext ?_ ?_⟩
  · change g.1 ^ (m * n) = 1
    rw [pow_mul, h, one_pow]
  · change g.2 ^ (m * n) = 1
    rw [Nat.mul_comm, pow_mul, h', one_pow]

variable (G K) in
/-- In characteristic zero a translation of the second coordinate has infinite order. -/
theorem infinite_order [CharZero K] :
    ∃ g : G × projective K, ∀ n : ℕ, 0 < n → g ^ n ≠ 1 := by
  obtain ⟨g, hg⟩ := ProjectiveAction.infinite_order (K := K)
  exact ⟨(1, g), fun n hn he ↦ hg n hn (congrArg Prod.snd he)⟩

/-- Fixed points in the factors give a fixed point of the product. -/
theorem fixed [IsAlgClosed K] [NeZero (2 : K)] (fix : ∀ g : G, ∃ x : X, g • x = x)
    (g : G × projective K) : ∃ x : ProjectiveProduct X K, g • x = x := by
  obtain ⟨a, ha⟩ := fix g.1
  obtain ⟨b, hb⟩ := ProjectiveAction.fixed g.2
  exact ⟨(a, b), Prod.ext ha hb⟩

/-- Projective permutations can interchange any two points. -/
theorem line_swap (x y : Option K) : ∃ g : projective K, g • x = y ∧ g • y = x := by
  by_cases h : x = y
  · exact ⟨1, (one_smul _ _).trans h, (one_smul _ _).trans h.symm⟩
  · exact two x y y x h (Ne.symm h)

/-- Interchange in the first factor gives interchange in the product. -/
theorem swap (sw : ∀ x y : X, ∃ g : G, g • x = y ∧ g • y = x) (x y : ProjectiveProduct X K) :
    ∃ g : G × projective K, g • x = y ∧ g • y = x := by
  obtain ⟨g, hg, hg'⟩ := sw x.1 y.1
  obtain ⟨a, ha, ha'⟩ := line_swap x.2 y.2
  exact ⟨(g, a), Prod.ext hg ha, Prod.ext hg' ha'⟩

/-- A pair in the first factor that cannot be interchanged gives such a pair in the product. -/
theorem no_swap (no : ∃ x y : X, ∀ g : G, g • x = y → g • y ≠ x) :
    ∃ x y : ProjectiveProduct X K, ∀ g : G × projective K, g • x = y → g • y ≠ x := by
  obtain ⟨x, y, h⟩ := no
  exact ⟨(x, none), (y, none), fun g hx hy ↦
    h g.1 (congrArg Prod.fst hx) (congrArg Prod.fst hy)⟩

/-- Equality of first coordinates is preserved, so the product action is not doubly transitive. -/
theorem not_two [Nontrivial X] : ∃ x y u v : ProjectiveProduct X K, x ≠ y ∧ u ≠ v ∧
    ∀ g : G × projective K, g • x = u → g • y ≠ v := by
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  refine ⟨(x, none), (x, some 0), (x, none), (y, none), fun h ↦ ?_, fun h ↦ ?_, fun g hx hy ↦ ?_⟩
  · exact Option.some_ne_none 0 (congrArg Prod.snd h).symm
  · exact hxy (congrArg Prod.fst h)
  · exact hxy ((congrArg Prod.fst hx).symm.trans (congrArg Prod.fst hy))

end ProjectiveProduct

end TopologyByExample
