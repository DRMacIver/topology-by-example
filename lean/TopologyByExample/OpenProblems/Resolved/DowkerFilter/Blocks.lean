/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DowkerFilter.Positive

/-!
# Blocks of witnesses with disjoint requirements

When each individual obstruction affects only a nonpositive set, we
can choose ℵ₁ witnesses whose countable sets of obstructions are pairwise
disjoint. In particular any countable list of obstructions misses some
member of this block.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.DowkerFilter

open Set Function Cardinal

variable {L S T I : Type} {R : L → S → Prop} {A : Set S}

theorem Positive.block (ha : Positive R A) (f : S → Set T) (hc : ∀ x, (f x).Countable)
    (hn : ∀ t, ¬ Positive R {x ∈ A | t ∈ f x}) :
    ∃ D ⊆ A, #D ≤ ℵ₁ ∧ ∀ C : Set T, C.Countable → ∃ x ∈ D, Disjoint (f x) C := by
  have step (i : OmegaOne) (prev : ∀ j : OmegaOne, j < i → S) :
      ∃ x ∈ A, ∀ j (hj : j < i), Disjoint (f x) (f (prev j hj)) := by
    have := (OmegaOne.countable_Iio i).to_subtype
    have hU := countable_iUnion fun j : Iio i ↦ hc (prev j j.property)
    obtain ⟨x, hx, h⟩ := (ha.avoid hU f (fun t _ ↦ hn t)).nonempty
    exact ⟨x, hx, fun j hj ↦ h.mono_right (subset_iUnion (fun p : Iio i ↦ f (prev p p.property))
      ⟨j, hj⟩)⟩
  choose take ht hu using step
  let x : OmegaOne → S := WellFounded.fix (wellFounded_lt (α := OmegaOne)) take
  have heq (i : OmegaOne) : x i = take i (fun j _ ↦ x j) := by
    unfold x
    rw [WellFounded.fix_eq]
  have hdis (i j : OmegaOne) (hij : j < i) : Disjoint (f (x i)) (f (x j)) := by
    rw [heq i]
    exact hu _ _ _ hij
  have hcount (t : T) : {i | t ∈ f (x i)}.Countable := by
    apply Set.Subsingleton.countable
    intro i hi j hj
    rcases lt_trichotomy i j with h | h | h
    · exact (Set.disjoint_left.mp (hdis j i h) hj hi).elim
    · exact h
    · exact (Set.disjoint_left.mp (hdis i j h) hi hj).elim
  refine ⟨range x, ?_, ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    rw [heq]
    exact ht _ _
  · apply mk_range_le.trans
    change #(Ordinal.omega 1).ToType ≤ _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  · intro C hC
    have hm := hC.biUnion fun t _ ↦ hcount t
    by_contra h
    apply Set.not_countable_univ (α := OmegaOne)
    refine hm.mono fun i _ ↦ ?_
    have he : ¬ Disjoint (f (x i)) C := fun he ↦ h ⟨x i, mem_range_self i, he⟩
    obtain ⟨t, ht, htc⟩ := Set.not_disjoint_iff.mp he
    exact mem_biUnion htc ht

/-- The three kinds of obstruction for the two directions of an edge. -/
inductive Token (I S : Type)
  | vertex (x : S)
  | anchor (l : I × S)
  | diagonal (i : I)

/-- An anchored requirement uses the same vertex as the record when it
can clash directly with an opposite requirement. -/
def tokens (H : S → Set (I × S)) (x : S) : Set (Token I S) :=
  {Token.vertex x} ∪ Token.anchor '' H x ∪ Token.diagonal '' {i | (i, x) ∈ H x}

theorem tokens_countable (H : S → Set (I × S)) (x : S) (hc : (H x).Countable) :
    (tokens H x).Countable :=
  ((countable_singleton _).union (hc.image _)).union
    ((hc.preimage (show Injective (fun i ↦ (i, x)) from fun _ _ h ↦
      (Prod.mk.inj h).1)).image _)

theorem vertex_mem (H : S → Set (I × S)) (x : S) : Token.vertex x ∈ tokens H x :=
  .inl (.inl rfl)

theorem anchor_mem {H : S → Set (I × S)} {x : S} {l : I × S} (h : l ∈ H x) :
    Token.anchor l ∈ tokens H x := .inl (.inr (mem_image_of_mem _ h))

theorem diagonal_mem {H : S → Set (I × S)} {x : S} {i : I} (h : (i, x) ∈ H x) :
    Token.diagonal i ∈ tokens H x := .inr (mem_image_of_mem _ h)

end TopologyByExample.Forcing.DowkerFilter
