/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DowkerFilter.Arrows

/-!
# Crossing a small block with one more vertex

Choose the block to meet a prescribed finite set of old requirements.
Except for a small set of vertices, every new vertex can be tested
against this block whenever its old requirements are among those chosen.
A countable collection of reserved edges discards at most countably
many candidates in the block.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.DowkerFilter

open Set Function Cardinal

variable {I S : Type} {R : I × S → S → Prop} {A : Set S}

private theorem fresh_pair {H : S → Set (I × S)} {D : Set S}
    (hD : ∀ T : Set (Token I S), T.Countable → ∃ x ∈ D, Disjoint (tokens H x) T)
    {y : S} {E : Set ((I × S) × S)} (hy : y ∉ vertices E)
    (ha : ∀ x ∈ D, ∀ l ∈ H x, l.2 ≠ y)
    {B : Set (I × S)} (hb : B.Finite) (he : ∀ l ∈ B, l ∉ anchors E)
    (C : Set ((I × S) × S)) (hC : C.Countable) :
    ∃ x ∈ D, ∀ p ∈ arrows (H x) y ∪ arrows B x, flip p ∉ arrows (H x) y ∪ arrows B x ∧
      Fresh E p ∧ Fresh C p := by
  have hv : (vertices C).Countable := (hC.image _).union (hC.image _)
  have hl : (anchors C).Countable := (hC.image _).union (hC.image _)
  have ht := ((hv.image (Token.vertex (I := I))).union (hl.image Token.anchor)).union
    ((hb.countable.image (fun l ↦ Token.vertex (I := I) l.2)).union
      (hb.countable.image (fun l ↦ Token.diagonal (S := S) l.1)))
  obtain ⟨x, hx, hd⟩ := hD _ ht
  have h := Set.disjoint_left.mp hd
  have h₁ (l) (hl : l ∈ B) (he : l.2 = x) : False := by
    subst x
    exact h (vertex_mem _ _) (.inr (.inl (mem_image_of_mem _ hl)))
  have h₂ (i) (hi : (i, x) ∈ H x) (hi' : (i, y) ∈ B) : False :=
    h (diagonal_mem hi) (.inr (.inr ⟨_, hi', rfl⟩))
  refine ⟨x, hx, fun p hp ↦ ⟨no_reverse (ha _ hx) h₁ h₂ p hp, ?_⟩⟩
  rcases hp with ⟨l, hl, rfl⟩ | ⟨l, hl, rfl⟩
  · exact ⟨fresh_vertex hy, fresh_anchor fun hl' ↦
      h (anchor_mem hl) (.inl (.inr (mem_image_of_mem _ hl')))⟩
  · exact ⟨fresh_anchor (he l hl), fresh_vertex fun hx' ↦
      h (vertex_mem _ _) (.inl (.inl (mem_image_of_mem _ hx')))⟩

/-- On a positive part with only rare obstructions, every fixed finite
set of requirements gives a small block and its exceptional coordinates. -/
theorem Rich.block (hr : Rich R) (ha : Positive R A) {H : S → Set (I × S)}
    (hf : ∀ x, (H x).Finite) (hn : ∀ t, ¬ Positive R {x ∈ A | t ∈ tokens H x})
    {Q : Set (I × S)} (hq : Q.Finite) :
    ∃ (L : Set (I × S)) (Z : Set S), #L ≤ ℵ₁ ∧ #Z ≤ ℵ₁ ∧
      ∀ y ∉ Z, H y ∩ L ⊆ Q →
        ∃ x ∈ A, x ≠ y ∧ (∀ l ∈ H x, R l y) ∧ ∀ l ∈ H y, R l x := by
  obtain ⟨D, hsub, hd, hblock⟩ := (ha.meet hq.countable).block (tokens H)
    (fun x ↦ tokens_countable H x (hf x).countable)
    (fun t h ↦ hn t (h.mono fun _ hx ↦ ⟨hx.1.1, hx.2⟩))
  obtain ⟨E, he, htest⟩ := hr.tests D hd H hf
  let Z := vertices E ∪ D ∪ ⋃ x ∈ D, Prod.snd '' H x
  have hz : #Z ≤ ℵ₁ := small_union (small_union (vertices_small he) hd)
    (small_biUnion hd fun x _ ↦ small_countable ((hf x).countable.image _))
  refine ⟨anchors E, Z, anchors_small he, hz, ?_⟩
  intro y hy hQ
  have ha (x : S) (hx : x ∈ D) (l : I × S) (hl : l ∈ H x) (e : l.2 = y) : False :=
    hy (.inr (mem_biUnion hx ⟨l, hl, e⟩))
  let B := H y \ anchors E
  have hb : B.Finite := (hf y).subset sdiff_subset
  obtain ⟨x, hx, hxy, hyx⟩ := htest y B hb (fresh_pair hblock
    (fun he ↦ hy (.inl (.inl he))) ha hb (fun _ h ↦ h.2))
  refine ⟨x, (hsub hx).1, fun h ↦ hy (.inl (.inr (h ▸ hx))), hxy, ?_⟩
  intro l hl
  by_cases h : l ∈ anchors E
  · exact (hsub hx).2 l (hQ ⟨hl, h⟩)
  · exact hyx l ⟨hl, h⟩

end TopologyByExample.Forcing.DowkerFilter
