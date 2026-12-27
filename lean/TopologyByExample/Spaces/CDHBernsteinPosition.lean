/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinOrbits

/-!
# Two disjoint dense sets with persistent symmetries

Each extension keeps both sets and all previously chosen symmetries.
A point may be added to a designated side unless it already belongs to
the opposite side.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.CDHBernstein

variable {V : Type} [TopologicalSpace V]

/-- A partial coloring together with a family of symmetries preserving each color. -/
structure Position (V : Type) [TopologicalSpace V] where
  /-- Points assigned to the first color. -/
  X : Set V
  /-- Points assigned to the second color. -/
  Y : Set V
  /-- Recorded ambient symmetries. -/
  G : Set (V ≃ₜ V)
  denseX : Dense X
  denseY : Dense Y
  disjoint : Disjoint X Y
  stableX : Preserves G X
  stableY : Preserves G Y

namespace Position

/-- Before the last union all three sets are countable. -/
def Small (p : Position V) : Prop := p.X.Countable ∧ p.Y.Countable ∧ p.G.Countable

instance : Preorder (Position V) where
  le p q := p.X ⊆ q.X ∧ p.Y ⊆ q.Y ∧ p.G ⊆ q.G
  le_refl _ := ⟨Subset.rfl, Subset.rfl, Subset.rfl⟩
  le_trans _ _ _ h k := ⟨h.1.trans k.1, h.2.1.trans k.2.1, h.2.2.trans k.2.2⟩

/-- Interchange the roles of the colors. -/
def swap (p : Position V) : Position V where
  X := p.Y
  Y := p.X
  G := p.G
  denseX := p.denseY
  denseY := p.denseX
  disjoint := p.disjoint.symm
  stableX := p.stableY
  stableY := p.stableX

variable {p q : Position V}

theorem Small.swap (h : p.Small) : p.swap.Small := ⟨h.2.1, h.1, h.2.2⟩

theorem swap_le (h : p ≤ q) : p.swap ≤ q.swap := ⟨h.2.1, h.1, h.2.2⟩

/-- Assign a point to the first color, closing up under all recorded symmetries. -/
theorem add (hp : p.Small) {x : V} (hx : x ∉ p.Y) :
    ∃ q : Position V, p ≤ q ∧ q.Small ∧ x ∈ q.X := by
  have hd : Disjoint (insert x p.X) p.Y :=
    disjoint_left.mpr fun z hz ↦ (mem_insert_iff.mp hz).elim
      (fun h ↦ h.symm ▸ hx) (fun h ↦ disjoint_left.mp p.disjoint h)
  obtain ⟨X, hU, hX, hG, hdX⟩ := extend hp.2.2 (hp.1.insert x) p.stableY hd
  have hs := (subset_insert x p.X).trans hU
  exact ⟨⟨X, p.Y, p.G, p.denseX.mono hs, p.denseY, hdX, hG, p.stableY⟩,
    ⟨hs, Subset.rfl, Subset.rfl⟩, ⟨hX, hp.2⟩, hU (mem_insert x _)⟩

/-- Assign a point to the second color. -/
theorem add_other (hp : p.Small) {x : V} (hx : x ∉ p.X) :
    ∃ q : Position V, p ≤ q ∧ q.Small ∧ x ∈ q.Y := by
  obtain ⟨q, h, hq, hxq⟩ := add hp.swap hx
  exact ⟨q.swap, swap_le h, hq.swap, hxq⟩

/-- Add an ambient symmetry preserving the second color, expanding
the first color if necessary. -/
theorem register (hp : p.Small) {h : V ≃ₜ V} (hh : h '' p.Y = p.Y) :
    ∃ q : Position V, p ≤ q ∧ q.Small ∧ h ∈ q.G := by
  have hy : Preserves (insert h p.G) p.Y := by
    intro g hg x
    rcases mem_insert_iff.mp hg with rfl | hg
    · constructor
      · intro hx
        obtain ⟨z, hz, he⟩ := show g x ∈ g '' p.Y from hh.symm ▸ hx
        exact g.injective he ▸ hz
      · exact fun hx ↦ hh ▸ mem_image_of_mem g hx
    · exact p.stableY g hg x
  obtain ⟨X, hU, hX, hG, hdX⟩ := extend (hp.2.2.insert h) hp.1 hy p.disjoint
  exact ⟨⟨X, p.Y, insert h p.G, p.denseX.mono hU, p.denseY, hdX, hG, hy⟩,
    ⟨hU, Subset.rfl, subset_insert _ _⟩, ⟨hX, hp.2.1, hp.2.2.insert _⟩, mem_insert _ _⟩

end Position

end TopologyByExample.CDHBernstein
