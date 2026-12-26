/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.OmegaOne

/-!
# A partition of a family with countable supports

At each countable ordinal choose a countable block of unused functions. One
distinguished member of the block agrees on every finite set of old coordinates
with some other member of the same block. Any proposed countable set of tests
eventually runs out of new coordinates along these blocks.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.BoolSupport

variable {X D : Type}

private structure Block (D : Type) where
  a : D
  b : Set D
  small : b.Countable
  apart : a ∉ b

private def Block.used (p : Block D) := insert p.a p.b

private def supp (f : D → X → Bool) (c : X → Bool) (T : Set D) : Set X :=
  ⋃ d ∈ T, {x | f d x ≠ c x}

private def Good (f : D → X → Bool) (c : X → Bool) (T : Set D) (p : Block D) : Prop :=
  Disjoint p.used T ∧ ∀ F : Finset X, ∃ b ∈ p.b,
    ∀ x ∈ F, x ∈ supp f c T → f p.a x = f b x

private theorem step [Uncountable D] (f : D → X → Bool) (c : X → Bool)
    (hc : ∀ d, {x | f d x ≠ c x}.Countable) {T : Set D} (ht : T.Countable) :
    ∃ p : Block D, Good f c T p := by
  classical
  let S := supp f c T
  have hS : S.Countable := ht.biUnion fun d _ ↦ hc d
  have : Countable S := hS.to_subtype
  let Q := Σ F : Finset S, F → Bool
  let P := {q : Q // ∃ d : D, d ∉ T ∧ ∀ x : q.1, f d x.val.val = q.2 x}
  have : Countable Q := inferInstanceAs (Countable (Σ F : Finset S, F → Bool))
  choose b hb he using fun q : P ↦ q.property
  have hB : (range b).Countable := countable_range _
  obtain ⟨a, _, ha⟩ := not_subset.mp
    (show ¬(univ : Set D) ⊆ T ∪ range b from fun h ↦ not_countable_univ ((ht.union hB).mono h))
  refine ⟨⟨a, range b, hB, fun h ↦ ha (.inr h)⟩, ?_, fun F ↦ ?_⟩
  · refine disjoint_left.mpr ?_
    rintro d (rfl | ⟨q, rfl⟩) hd
    · exact ha (.inl hd)
    · exact hb q hd
  · let R : Finset S := F.subtype (· ∈ S)
    let q : P := ⟨⟨R, fun x ↦ f a x.val.val⟩, a, fun h ↦ ha (.inl h), fun _ ↦ rfl⟩
    refine ⟨b q, mem_range_self _, fun x hx hxs ↦ ?_⟩
    exact (he q ⟨⟨x, hxs⟩, Finset.mem_subtype.mpr hx⟩).symm

/-- In an uncountable family of functions equal off countable sets, some partition
cannot be separated by individual finite tests drawn from a common countable set. -/
theorem partition [Uncountable D] (f : D → X → Bool) (c : X → Bool)
    (hc : ∀ d, {x | f d x ≠ c x}.Countable) :
    ∃ A : Set D, ∀ E : Set X, E.Countable → ∃ a ∈ A, ∀ F : Finset X, (F : Set X) ⊆ E →
      ∃ b ∉ A, EqOn (f a) (f b) (F : Set X) := by
  classical
  let old (i : OmegaOne) (r : Iio i → Block D) := ⋃ j, (r j).used
  have hstep (i : OmegaOne) (r : Iio i → Block D) : ∃ p, Good f c (old i r) p := by
    have : Countable (Iio i) := (OmegaOne.countable_Iio i).to_subtype
    exact step f c hc (countable_iUnion fun j ↦ (r j).small.insert (r j).a)
  let p : OmegaOne → Block D := wellFounded_lt.fix fun i rec ↦
    (hstep i fun j ↦ rec j.val j.property).choose
  let T (i : OmegaOne) := old i fun j ↦ p j.val
  have hp (i : OmegaOne) : Good f c (T i) (p i) := by
    have eq : p i = (hstep i fun j ↦ p j.val).choose := by
      dsimp only [p]
      rw [WellFounded.fix_eq]
    rw [eq]
    exact (hstep i fun j ↦ p j.val).choose_spec
  have hold {i j : OmegaOne} (h : j < i) : (p j).used ⊆ T i :=
    fun _ hx ↦ mem_iUnion.mpr ⟨⟨j, h⟩, hx⟩
  let A := range fun i ↦ (p i).a
  have hba (i : OmegaOne) (b : D) (hb : b ∈ (p i).b) : b ∉ A := by
    rintro ⟨j, rfl⟩
    have hj : (p j).a ∈ (p j).used := mem_insert _ _
    have hi : (p j).a ∈ (p i).used := mem_insert_of_mem _ hb
    rcases lt_trichotomy i j with h | rfl | h
    · exact disjoint_left.mp (hp j).1 hj (hold h hi)
    · exact (p i).apart hb
    · exact disjoint_left.mp (hp i).1 hi (hold h hj)
  refine ⟨A, fun E hE ↦ ?_⟩
  let W := E ∩ ⋃ j, supp f c (p j).used
  have : Countable W := (hE.mono (inter_subset_left : W ⊆ E)).to_subtype
  choose idx hi using fun x : W ↦ mem_iUnion.mp x.property.2
  obtain ⟨m, hm⟩ := OmegaOne.bddAbove_of_countable (countable_range idx)
  obtain ⟨i, hmi⟩ := exists_gt m
  refine ⟨(p i).a, mem_range_self i, fun F hF ↦ ?_⟩
  obtain ⟨b, hb, he⟩ := (hp i).2 F
  refine ⟨b, hba i b hb, fun x hx ↦ ?_⟩
  by_cases h : x ∈ W
  · let y : W := ⟨x, h⟩
    have hlt : idx y < i := (hm (mem_range_self y)).trans_lt hmi
    obtain ⟨d, hd, hdx⟩ := mem_iUnion₂.mp (hi y)
    exact he x hx (mem_iUnion₂.mpr ⟨d, hold hlt hd, hdx⟩)
  · have eq (d : D) (hd : d ∈ (p i).used) : f d x = c x := by
      by_contra hn
      exact h ⟨hF hx, mem_iUnion.mpr ⟨i, mem_iUnion₂.mpr ⟨d, hd, hn⟩⟩⟩
    exact (eq _ (mem_insert _ _)).trans (eq _ (mem_insert_of_mem _ hb)).symm

end TopologyByExample.OpenProblems.Resolved.BoolSupport
