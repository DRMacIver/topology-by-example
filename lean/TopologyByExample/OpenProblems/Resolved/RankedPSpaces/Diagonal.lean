/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RankedPSpaces.Ranks

/-!
# Choosing an almost disjoint lower node

If a family of at most `ℵ₁` nodes does not cover a set by countably many
ranges modulo a countable error, enumerate a new lower node inside that set.
At each countable ordinal avoid the nodes listed so far, all earlier choices,
and all points of the original enumeration of rank at most the current ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.RankedPSpaces

open DowkerAlephTwo (mk_omega1 countable_Iio_omega1)

/-- The ranges of the two enumerations have countable intersection. -/
def Apart (p q : Node) : Prop := (range p ∩ range q).Countable

theorem Apart.symm {p q : Node} (h : Apart p q) : Apart q p :=
  by simpa only [Apart, inter_comm] using h

theorem Apart.mono {p q r s : Node} (h : Apart p q)
    (hr : range r ⊆ range p) (hs : range s ⊆ range q) : Apart r s :=
  Set.Countable.mono (inter_subset_inter hr hs) h

/-- Countably many witnesses, modulo a countable exception. -/
def Covered (A : Set I) (F : Set Node) : Prop :=
  ∃ S ⊆ F, S.Countable ∧ (A \ ⋃ q ∈ S, range q).Countable

theorem diagonal {p : Node} {A : Set I} (ha : A ⊆ range p) {F : Set Node}
    (hc : #F ≤ ℵ₁) (hn : ¬Covered A F) :
    ∃ q : Node, Below q p ∧ range q ⊆ A ∧ ∀ r ∈ F, Apart q r := by
  classical
  obtain ⟨e⟩ : Nonempty (F ↪ I) := hc.trans_eq mk_omega1.symm
  let S (i) : Set Node := Subtype.val '' (e ⁻¹' Iic i)
  have hS (i) : (S i).Countable :=
    ((countable_Iic i).preimage e.injective).image _
  have big (i) : ¬(A \ ⋃ q ∈ S i, range q).Countable := by
    intro h
    exact hn ⟨_, image_subset_iff.mpr fun r _ ↦ r.property, hS i, h⟩
  have step (i : I) (s : ∀ j < i, I) :
      ∃ x, x ∈ A ∧ x ∉ (⋃ q ∈ S i, range q) ∧ x ∉ p '' Iic i ∧
        ∀ j (hj : j < i), x ≠ s j hj := by
    have : Countable (Iio i) := (countable_Iio_omega1 i).to_subtype
    let E := p '' Iic i ∪ range (fun j : Iio i ↦ s j j.property)
    have he : E.Countable := ((countable_Iic i).image _).union (countable_range _)
    have hs : ¬A \ (⋃ q ∈ S i, range q) ⊆ E := fun h ↦ big i (he.mono h)
    obtain ⟨x, ⟨hx, hx'⟩, hE⟩ := not_subset.mp hs
    exact ⟨x, hx, hx', fun h ↦ hE (Or.inl h),
      fun j hj h ↦ hE (Or.inr ⟨⟨j, hj⟩, h.symm⟩)⟩
  let next (i) (s : ∀ j < i, I) := (step i s).choose
  let f : I → I := wellFounded_lt.fix next
  have spec (i) : f i ∈ A ∧ f i ∉ (⋃ q ∈ S i, range q) ∧ f i ∉ p '' Iic i ∧
      ∀ j < i, f i ≠ f j := by
    have he : f i = next i (fun j _ ↦ f j) := wellFounded_lt.fix_eq next i
    rw [he]
    exact (step i (fun j _ ↦ f j)).choose_spec
  have hf : Injective f := fun i j h ↦ le_antisymm
    (le_of_not_gt fun h' ↦ (spec i).2.2.2 _ h' h)
    (le_of_not_gt fun h' ↦ (spec j).2.2.2 _ h' h.symm)
  refine ⟨⟨f, hf⟩, fun i ↦ ?_, range_subset_iff.mpr fun i ↦ (spec i).1, fun r hr ↦ ?_⟩
  · obtain ⟨j, hj⟩ := ha (spec i).1
    exact ⟨j, lt_of_not_ge fun h ↦ (spec i).2.2.1 ⟨j, h, hj⟩, hj.symm⟩
  · let k := e ⟨r, hr⟩
    refine ((countable_Iio_omega1 k).image f).mono ?_
    rintro _ ⟨⟨i, rfl⟩, hi⟩
    refine ⟨i, mem_Iio.mpr (lt_of_not_ge fun h ↦ (spec i).2.1 ?_), rfl⟩
    exact mem_iUnion₂.mpr ⟨r, ⟨⟨r, hr⟩, h, rfl⟩, hi⟩

end TopologyByExample.OpenProblems.Resolved.RankedPSpaces
