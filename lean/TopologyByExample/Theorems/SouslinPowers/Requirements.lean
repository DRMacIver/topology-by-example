/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveFree.Stage

/-!
# Reflection for tuples with repeated coordinates

To apply reflection to a tuple of branches at a common level, a
relation must remain attainable when branches using the same row
there are required to continue together. This version covers all
finite lengths at once.

The original argument for pairs was written by Claude Opus 5.6 (Anthropic's AI model)
working under the direction of Deklan Webster.

Codex (OpenAI's AI model), working under the direction of David R. MacIver,
adapted that argument here to arbitrary finite tuples.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectivePowers

open Order

open OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {f : Ω → Row} {n : ℕ}

/-- An extension respects all identifications made by a tuple of row numbers. -/
def Coherent {A : Type*} (π : Fin n → ℕ) (u : Fin n → A) :=
  ∀ i j, π i = π j → u i = u j

/-- The tuple of nodes extends a member of the relation. -/
def Meets (f : Ω → Row) (R : Set (Fin n → Node)) (u : Fin n → Node) :=
  ∃ p ∈ R, ∀ i, Le f (p i) (u i)

/-- The tuple consists of initial segments strictly below a fixed level. -/
def Below (f : Ω → Row) (a : Ω) (x : Fin n → Ω → ℤ) (u : Fin n → Node) :=
  ∀ i, (u i).1 < a ∧ On f (u i) (x i)

/-- Simultaneous reflection for relations on finite tuples of rows.
The local extension hypothesis includes branches with a common row
number at the reflecting level. -/
def Reflects (f : Ω → Row) :=
  ∀ (n : ℕ) (R : Set (Fin n → Node)) (a₀ : Ω), ∃ a > a₀,
    ∀ (x : Fin n → Ω → ℤ) (π : Fin n → ℕ), (∀ i, On f (a,π i) (x i)) →
      (∀ u, Below f a x u →
        ∃ q, Coherent π q ∧ (∀ i, Le f (u i) (q i)) ∧ Meets f R q) →
      ∃ p ∈ R, Below f a x p

/-- All requirements for one level of the tree. A guessed relation
is met or avoided in each finite tuple of the new branches. -/
structure Step (S : ∀ n, Set (Fin n → Node)) (f : Ω → Row) (a : Ω) (d : Row) : Prop where
  /-- Restrictions occur at earlier levels. -/
  initial : ∀ m, ∀ b < a, ∃ k, Agree b (d m) (f b k)
  /-- Every earlier row has an extension. -/
  extend : ∀ b < a, ∀ k, ∃ m, Agree b (d m) (f b k)
  /-- Realize all integer labels at a successor. -/
  split : ∀ b, b ⋖ a → ∀ k t, ∃ m, Agree b (d m) (f b k) ∧ d m b = t
  /-- At a limit every finite tuple is generic for its guessed relation. -/
  generic : (∀ b, ¬ b ⋖ a) → (∃ b, b < a) → ∀ n (π : Fin n → ℕ),
    (∃ p ∈ S n, Below f a (d ∘ π) p) ∨
      ∃ u, Below f a (d ∘ π) u ∧
        ∀ q, Coherent π q → (∀ i, (q i).1 < a) → (∀ i, Le f (u i) (q i)) → ¬ Meets f (S n) q

variable {g : Ω → Row} {a : Ω}

private theorem change_on {u : Node} {x : Ω → ℤ}
    (he : ∀ b < a, f b = g b) (hu : u.1 < a) (h : On f u x) : On g u x := by
  rwa [On,← he _ hu]

private theorem change_le {u v : Node}
    (he : ∀ b < a, f b = g b) (hv : v.1 < a) (h : Le f u v) : Le g u v := by
  refine ⟨h.1,?_⟩
  rw [← he _ hv]
  exact change_on he (h.1.trans_lt hv) h.2

private theorem change_below {u : Fin n → Node} {x : Fin n → Ω → ℤ}
    (he : ∀ b < a, f b = g b) (h : Below f a x u) : Below g a x u :=
  fun i ↦ ⟨(h i).1,change_on he (h i).1 (h i).2⟩

/-- The step conditions depend only on earlier rows. -/
theorem Step.congr {S : ∀ n, Set (Fin n → Node)} {d : Row}
    (he : ∀ b < a, f b = g b) (h : Step S f a d) : Step S g a d where
  initial m b hb := he b hb ▸ h.initial m b hb
  extend b hb k := he b hb ▸ h.extend b hb k
  split b hb k t := he b hb.lt ▸ h.split b hb k t
  generic h₀ h₁ n π := by
    rcases h.generic h₀ h₁ n π with ⟨p,hp,hl⟩ | ⟨u,hu,hn⟩
    · exact .inl ⟨p,hp,change_below he hl⟩
    refine .inr ⟨u,change_below he hu,fun q hq hl hs ↦ ?_⟩
    have he' (b) (hb : b < a) := (he b hb).symm
    rintro ⟨p,hp,hp'⟩
    exact hn q hq hl (fun i ↦ change_le he' (hl i) (hs i))
      ⟨p,hp,fun i ↦ change_le he' (hl i) (hp' i)⟩

end TopologyByExample.ProjectivePowers
