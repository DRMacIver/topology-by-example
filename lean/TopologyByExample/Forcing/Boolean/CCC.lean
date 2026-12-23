/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.RegularOpen
public import Mathlib.Data.Set.Countable
public import Mathlib.Order.Preorder.PairwiseChain
public import Mathlib.Order.Zorn

/-!
# The countable chain condition and countable joins

An arbitrary supremum in a ccc complete Boolean algebra can be witnessed by
countably many members. This allows us to use countable closure for the
construction of complete subalgebras.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

/-- The countable chain condition on a Boolean algebra. -/
def BooleanCCC (B : Type*) [BooleanAlgebra B] : Prop :=
  ∀ s : Set B, (∀ a ∈ s, a ≠ ⊥) → s.Pairwise Disjoint → s.Countable

/-- A poset is ccc exactly when its completion is. -/
theorem RO.ccc_iff {P : Type*} [Preorder P] :
    BooleanCCC (RO P) ↔
      ∀ s : Set P, s.Pairwise (fun p q => ¬ ∃ r, r ≤ p ∧ r ≤ q) → s.Countable := by
  constructor
  · intro h s hs
    have hne (p) (hp : p ∈ s) (q) (hq : q ∈ s) (hne : p ≠ q) :
        Disjoint (principal p) (principal q) := by
      exact disjoint_iff.mpr (not_ne_iff.mp (mt inf_principal_ne_bot.mp (hs hp hq hne)))
    apply Set.countable_of_injective_of_countable_image (f := principal)
    · intro p hp q hq he
      by_contra h'
      exact principal_ne_bot p ((hne p hp q hq h').eq_bot_of_le he.le)
    · refine h _ ?_ ?_
      · rintro _ ⟨p, _, rfl⟩
        exact principal_ne_bot p
      · rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ hh
        exact hne p hp q hq fun he => hh (congrArg principal he)
  · intro h s hs hd
    choose pick hpick using fun a : s => ne_bot_iff.mp (hs a a.property)
    have hsep (a b : s) (hne : a ≠ b) : ¬ ∃ r, r ≤ pick a ∧ r ≤ pick b := by
      rintro ⟨r, hra, hrb⟩
      have dis := hd a.property b.property (fun he => hne (Subtype.ext he))
      exact mem_compl.mp (le_iff.mp dis.le_compl_right (hpick a)) r hra
        (mem_of_le hrb (hpick b))
    have hi : Function.Injective pick := by
      intro a b he
      by_contra h'
      exact hsep a b h' ⟨pick a, le_rfl, he.le⟩
    have hc : (Set.range pick).Countable := by
      apply h
      rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hab
      exact hsep a b fun he => hab (congrArg pick he)
    have := hc.to_subtype
    exact Set.countable_coe_iff.mp (Function.Injective.countable
      (Set.rangeFactorization_injective.mpr hi))

/-- Countable support for arbitrary joins, by a maximal disjoint refinement. -/
theorem BooleanCCC.countable_sSup {B : Type*} [CompleteBooleanAlgebra B]
    (h : BooleanCCC B) (s : Set B) :
    ∃ t ⊆ s, t.Countable ∧ sSup s = sSup t := by
  let D : Set B := {b | b ≠ ⊥ ∧ ∃ a ∈ s, b ≤ a}
  obtain ⟨u, ⟨hu, hd⟩, hmax⟩ :=
    zorn_subset {t : Set B | t ⊆ D ∧ t.Pairwise Disjoint} fun c hc hchain =>
      ⟨⋃₀ c, ⟨Set.sUnion_subset fun _ ht => (hc ht).1,
        hchain.pairwise_sUnion.mpr fun _ ht => (hc ht).2⟩,
        fun _ ht => Set.subset_sUnion_of_mem ht⟩
  have : Countable u := (h u (fun _ hb => (hu hb).1) hd).to_subtype
  choose f hfs hle using fun b : u => (hu b.property).2
  have hsub : Set.range f ⊆ s := Set.range_subset_iff.mpr hfs
  refine ⟨Set.range f, hsub, Set.countable_range f,
    le_antisymm (sSup_le fun a ha => ?_) (sSup_le_sSup hsub)⟩
  by_contra hn
  let b := a ⊓ (sSup (Set.range f))ᶜ
  have hne : b ≠ ⊥ := fun he => hn (disjoint_compl_right_iff.mp (disjoint_iff.mpr he))
  have hdis (x) (hx : x ∈ u) : Disjoint b x :=
    disjoint_compl_left.mono inf_le_right
      ((hle ⟨x, hx⟩).trans (le_sSup (Set.mem_range_self _)))
  have hbu : b ∈ u := hmax (y := insert b u)
    ⟨Set.insert_subset ⟨hne, a, ha, inf_le_left⟩ hu,
     hd.insert fun x hx _ => ⟨hdis x hx, (hdis x hx).symm⟩⟩
    (Set.subset_insert b u) (Set.mem_insert _ _)
  exact hne (disjoint_self.mp (hdis _ hbu))

end TopologyByExample.Forcing
