/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.SelectOrder

/-!
# The generic set of labels

Although copies of a token can change under extension, its
label is retained. Hence any two chosen labels occur together
in some condition.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight Parts

variable {P Z l c γ τ : ZFSet.{u}}

namespace Selection

variable {D E} (P₀ : D.Selection) (P₁ : E.Selection)
  {H₀ : Set ZFSet.{u}} {u₀ l₀ : ZFSet.{u}}

/-- The labels of all entries appearing in the filter. -/
def chosen (G : Set ZFSet.{u}) :=
  ZFSet.sep (fun l ↦ ∃ q ∈ G, ∃ x ∈ q, P₀.deck.label x = l) D.cards

/-- The label of any valid token is a card. -/
theorem card (hx : x ∈ P₀.deck.X) : P₀.deck.label x ∈ D.cards :=
  P₀.data.deck_member P₀.mem hx

/-- The height of an entry can be read from its label. -/
theorem height (hx : x ∈ P₀.deck.X) : P₀.deck.ht x = left (P₀.deck.label x) :=
  P₀.data.ht_eq P₀.mem hx

/-- Every chosen label is admissible. -/
theorem allowed (hg : IsGeneric P₀.poset G) (hl : l ∈ P₀.chosen G) :
    l ∈ D.allowed P₀.index := by
  obtain ⟨_, p, hp, x, hx, rfl⟩ := ZFSet.mem_sep.mp hl
  exact P₀.choices.good P₀.filters P₀.slots P₀.mem (P₀.deck.entry (hg.subset hp) hx)

/-- Read all labels of a given condition. -/
theorem choose (hg : IsGeneric P₀.poset G) (hp : p ∈ G) (hx : x ∈ p) :
    P₀.deck.label x ∈ P₀.chosen G :=
  ZFSet.mem_sep.mpr ⟨P₀.card (P₀.deck.entry (hg.subset hp) hx), p, hp, x, hx, rfl⟩

/-- Read two selected labels in a common condition. -/
theorem both (hg : IsGeneric P₀.poset G) (ha : a ∈ P₀.chosen G) (he : e ∈ P₀.chosen G) :
    ∃ q ∈ G, ∃ x ∈ q, ∃ y ∈ q, P₀.deck.label x = a ∧ P₀.deck.label y = e := by
  obtain ⟨_, p, hp, i, hi, rfl⟩ := ZFSet.mem_sep.mp ha
  obtain ⟨_, r, hr, j, hj, rfl⟩ := ZFSet.mem_sep.mp he
  obtain ⟨q, hq, h₁, h₂⟩ := hg.directed hp hr
  obtain ⟨x, hx, he⟩ := (P₀.deck.le_iff.mp h₁).2.2.1 i hi
  obtain ⟨y, hy, he'⟩ := (P₀.deck.le_iff.mp h₂).2.2.1 j hj
  exact ⟨q, hq, x, hx, y, hy, he, he'⟩

/-- One label per height. -/
theorem unique (hg : IsGeneric P₀.poset G) (ha : a ∈ P₀.chosen G) (he : e ∈ P₀.chosen G)
    (h : left a = left e) : a = e := by
  obtain ⟨q, hq, x, hx, y, hy, rfl, rfl⟩ := P₀.both hg ha he
  have hp := hg.subset hq
  have hx' := P₀.deck.entry hp hx
  have hy' := P₀.deck.entry hp hy
  exact P₀.deck.agree _ hx' _ hy' (P₀.deck.fits hp hx _ hy)
    ((P₀.height hx').trans (h.trans (P₀.height hy').symm))

/-- Later heights exceed all the bounds on earlier labels. -/
theorem beyond (hg : IsGeneric P₀.poset G) (he : e ∈ P₀.chosen G) (ha : a ∈ P₀.chosen G)
    (h : left e ∈ left a) : apply P₀.widths.f e ∈ left a := by
  obtain ⟨q, hq, x, hx, y, hy, rfl, rfl⟩ := P₀.both hg he ha
  have hp := hg.subset hq
  have hx' := P₀.deck.entry hp hx
  have hy' := P₀.deck.entry hp hy
  rw [← P₀.height hx', ← P₀.height hy'] at h
  rw [← P₀.height hy']
  exact ((((P₀.data.copies P₀.mem).link hx' hy').mp (P₀.deck.fits hp hx _ hy)).1 h).1

/-- The set of labels belongs to the forcing extension. -/
theorem chosen_mem (hg : IsGeneric P₁.poset G) :
    P₁.chosen G ∈ (M.extend P₁.poset hg).carrier := by
  have := (M.extend P₁.poset hg).model
  have hs : M.carrier ⊆ (M.extend P₁.poset hg).carrier :=
    subset_genericExtension P₁.poset hg.one_mem
  have hL := hs P₁.deck.labels
  have hG : genericSet P₁.poset G ∈ (M.extend P₁.poset hg).carrier :=
    genericSet_mem_genericExtension _ hg.toIsFilter
  have he : P₁.chosen G = ZFSet.sep (fun l ↦ ∃ p ∈ genericSet P₁.poset G,
      ∃ x ∈ p, apply P₁.deck.L x = l) E.cards := by
    ext
    simp only [chosen, ZFSet.mem_sep, Deck.label, mem_genericSet hg.subset]
  rw [he]
  apply sep_mem_of_definable _ (hs E.cards_mem)
  zfdef [Deck.def_apply (V := (M.extend P₁.poset hg).carrier)]
  exact fun _ ha _ hb ↦ apply_mem ha hb

end Selection

end Chart

end TopologyByExample.Forcing.LevelSelection
