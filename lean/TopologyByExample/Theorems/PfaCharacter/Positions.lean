/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCharacter.Marks

/-!
# Finite chains and insertion of marked points

A point inserted just before an old mark must belong to its neighbourhood. Propagating
this requirement across intermediate marks gives a transitive extension relation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PfaCharacter

open Set Topology TopologicalSpace OrdinalCombinatorics CompactHausdorff

variable {X : Type} [TopologicalSpace X]

/-- A finite chain of marks. -/
structure Position (X : Type) [TopologicalSpace X] where
  /-- Marks chosen so far. -/
  marks : Set (Mark X)
  /-- The chain is finite. -/
  finite : marks.Finite
  /-- Comparability of distinct marks. -/
  chain : ∀ a ∈ marks, ∀ b ∈ marks, a ≠ b → a.Before b ∨ b.Before a

namespace Position

instance : Nonempty (Position X) := ⟨⟨∅, finite_empty, by simp⟩⟩

variable {p q : Position X} {a b : Mark X}

theorem marks_injective : Function.Injective (marks (X := X)) := by
  rintro ⟨s, _, _⟩ ⟨t, _, _⟩ he
  change s = t at he
  subst t
  rfl

theorem before_of_index (ha : a ∈ p.marks) (hb : b ∈ p.marks) (h : a.y.index < b.y.index) :
    a.Before b :=
  (p.chain _ ha _ hb (ne_of_apply_ne (fun m : Mark X ↦ m.y.index) h.ne)).resolve_right
    fun k ↦ h.asymm k.lt

theorem before_or_eq (ha : a ∈ p.marks) (hb : b ∈ p.marks) (h : a.y.index ≤ b.y.index) :
    a.Before b ∨ a = b := by
  by_cases e : a = b
  · exact Or.inr e
  exact Or.inl ((p.chain _ ha _ hb e).resolve_right fun k ↦ k.lt.not_ge h)

variable [CompactSpace X] [T2Space X]

/-- Upward extension by insertion in all the neighbourhoods that apply. -/
def Extends (p q : Position X) : Prop :=
  p.marks ⊆ q.marks ∧ ∀ a ∈ q.marks, a ∉ p.marks → ∀ b ∈ p.marks,
    a.y.index < b.y.index →
    (∀ c ∈ p.marks, a.y.index < c.y.index → c.y.index < b.y.index → c.y.x ∈ b.y.U) →
      a.y.x ∈ b.y.U

theorem Extends.trans {r : Position X} (h : p.Extends q) (k : q.Extends r) :
    p.Extends r := by
  refine ⟨h.1.trans k.1, ?_⟩
  intro a ha ha' b hb hab H
  by_cases he : a ∈ q.marks
  · exact h.2 a he ha' b hb hab H
  apply k.2 a ha he b (h.1 hb) hab
  intro c hc hac hcb
  by_cases hf : c ∈ p.marks
  · exact H c hf hac hcb
  exact h.2 c hc hf b hb hcb fun d hd hcd hdb ↦ H d hd (hac.trans hcd) hdb

instance : Preorder (Position X) where
  le := Extends
  le_refl _ := ⟨Subset.rfl, fun _ ha hn ↦ (hn ha).elim⟩
  le_trans _ _ _ := Extends.trans

/-- Extension by one mark above the chain. -/
theorem insert_top (p : Position X) (b : Mark X) (h : ∀ a ∈ p.marks, a.Before b) :
    ∃ q ≥ p, b ∈ q.marks := by
  have chain : ∀ a ∈ insert b p.marks, ∀ c ∈ insert b p.marks,
      a ≠ c → a.Before c ∨ c.Before a := by
    rintro a (rfl | ha) c (rfl | hc) hne
    · exact (hne rfl).elim
    · exact Or.inr (h _ hc)
    · exact Or.inl (h _ ha)
    exact p.chain _ ha _ hc hne
  refine ⟨⟨_, p.finite.insert b, chain⟩, ⟨subset_insert _ _, ?_⟩, mem_insert _ _⟩
  rintro a (rfl | ha) hn c hc he
  · exact ((h c hc).lt.asymm he).elim
  exact (hn ha).elim

end Position

end TopologyByExample.PfaCharacter
