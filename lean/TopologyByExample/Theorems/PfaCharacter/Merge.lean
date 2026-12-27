/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCharacter.Replay

/-!
# Compatibility with a chain from the countable responses

Every extra mark of the response goes between the lower part and the distinguished mark.
Its point is chosen in all the neighbourhoods containing that of the distinguished mark.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PfaCharacter

open Set Topology TopologicalSpace OrdinalCombinatorics CompactHausdorff

variable {X : Type} [TopologicalSpace X]

open SetTheory

namespace Position

/-- Restrict a position to the part below a given mark. -/
def lower (p : Position X) (b : Mark X) : Position X where
  marks := {a ∈ p.marks | a.y.index < b.y.index}
  finite := p.finite.sep _
  chain _ ha _ hc := p.chain _ ha.1 _ hc.1

variable {p s : Position X} {b : Mark X}

theorem lower_parameters (hb : b ∈ p.marks) : (lower p b).parameters ⊆ b.data := by
  refine iUnion₂_subset fun a ha ↦ ?_
  exact (before_of_index ha.1 hb ha.2).1

theorem lower_options {D} (hp : p ∈ D) (b : Mark X) (l : List (Label X))
    (h : ∀ a ∈ p.marks, b.y.index ≤ a.y.index → a.y ∈ l) : l ∈ options D (lower p b) := by
  refine ⟨p, hp, fun _ ha ↦ ha.1, fun a ha hn ↦ ?_⟩
  have he : b.y.index ≤ a.y.index := le_of_not_gt fun e ↦ hn ⟨ha, e⟩
  exact ⟨h a ha he, fun _ hc ↦ hc.2.trans_le he⟩

variable [CompactSpace X] [T2Space X]

/-- The common neighbourhood required of the points inserted immediately before b. -/
def common (p : Position X) (b : Mark X) : Set X :=
  ⋂ c : {c ∈ p.marks | b.y.x ∈ c.y.U}, c.val.y.U

theorem common_open (p : Position X) (b : Mark X) : IsOpen (common p b) := by
  have : Finite {c ∈ p.marks | b.y.x ∈ c.y.U} := p.finite.sep _
  exact isOpen_iInter_of_finite fun c ↦ c.val.y.isOpen_U

theorem common_mem (p : Position X) (b : Mark X) : b.y.x ∈ common p b :=
  mem_iInter.mpr fun c ↦ c.property.2

theorem merge (hb : b ∈ p.marks) {l : List (Label X)}
    (hs : Covers (lower p b) s l) (hp : s.parameters ⊆ b.data)
    (hl : ∀ y ∈ l, y.x ∈ common p b ∧ b.y.base ≤ y.future) :
    Compatible p s := by
  have hsb (a) (ha : a ∈ s.marks) : a.Before b := by
    by_cases he : a ∈ (lower p b).marks
    · exact before_of_index he.1 hb he.2
    exact ⟨fun _ hz ↦ hp (mem_iUnion₂.mpr ⟨a, ha, hz⟩), (hl _ (hs.2 a ha he).1).2⟩
  have hupper (c) (hc : c ∈ p.marks) (hn : c ∉ s.marks) : b.Before c ∨ b = c :=
    before_or_eq hb hc (le_of_not_gt fun h ↦ hn (hs.1 ⟨hc, h⟩))
  have hcross (a) (ha : a ∈ s.marks) (c) (hc : c ∈ p.marks) (hn : c ∉ s.marks) :
      a.Before c := by
    rcases hupper c hc hn with h | rfl
    · exact (hsb a ha).trans h
    exact hsb a ha
  have hchain : ∀ a ∈ p.marks ∪ s.marks, ∀ c ∈ p.marks ∪ s.marks,
      a ≠ c → a.Before c ∨ c.Before a := by
    rintro a (ha | ha) c (hc | hc) h
    · exact p.chain _ ha _ hc h
    · by_cases he : a ∈ s.marks
      · exact s.chain _ he _ hc h
      exact Or.inr (hcross c hc a ha he)
    · by_cases he : c ∈ s.marks
      · exact s.chain _ ha _ he h
      exact Or.inl (hcross a ha c hc he)
    exact s.chain _ ha _ hc h
  refine ⟨⟨_, p.finite.union s.finite, hchain⟩, ⟨subset_union_left, ?_⟩, ⟨subset_union_right, ?_⟩⟩
  · rintro a (ha | ha) hn c hc hac H
    · exact (hn ha).elim
    have he := hs.2 a ha (fun h ↦ hn h.1)
    have hbc : b.y.index ≤ c.y.index :=
      le_of_not_gt fun e ↦ hac.asymm (he.2 c ⟨hc, e⟩)
    have hmem : b.y.x ∈ c.y.U := by
      rcases before_or_eq hb hc hbc with h | rfl
      · exact H b hb (hsb a ha).lt h.lt
      exact b.y.mem_U
    exact mem_iInter.mp (hl a.y he.1).1 ⟨c, hc, hmem⟩
  rintro c (hc | hc) hn a ha hca
  · exact ((hcross a ha c hc hn).lt.asymm hca).elim
  exact (hn hc).elim

end Position

end TopologyByExample.PfaCharacter
