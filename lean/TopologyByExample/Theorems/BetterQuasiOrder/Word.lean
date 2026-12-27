/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BetterQuasiOrder.Rank
public import TopologyByExample.Theorems.BetterQuasiOrder.Sequence
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Prod.Lex.Basic

/-!
# Countable labelled linear orders

We regard a labelled linear order on a countable type as a word. Blocks
of an ordered sum embed jointly by matching their index orders and then
embedding the blocks independently.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BetterQuasiOrder

variable {Q : Type*}

/-- A word with arbitrary countable linear ordering of its positions. -/
structure Word (Q : Type*) where
  /-- Positions of the letters. -/
  carrier : Type
  /-- The reading order. -/
  [order : LinearOrder carrier]
  /-- Only countably many positions are allowed. -/
  [count : Countable carrier]
  /-- Letter at each position. -/
  label : carrier → Q

attribute [instance] Word.order Word.count

/-- Simultaneous interpolation in a dense linear order. Each source position
has a prescribed dense set of allowable images. -/
theorem dense_embedding {I J : Type*} [LinearOrder I] [Countable I]
    [LinearOrder J] [DenselyOrdered J] [Nontrivial J] (P : I → J → Prop)
    (h : ∀ i, ∀ a b : J, a < b → ∃ x ∈ Ioo a b, P i x) :
    ∃ e : I → J, StrictMono e ∧ ∀ i, P i (e i) := by
  let : Countable (I ×ₗ Bool) := Countable.of_equiv (I × Bool) toLex
  obtain ⟨d⟩ := Order.embedding_from_countable_to_dense (I ×ₗ Bool) J
  choose e he hp using fun i ↦ h i (d (toLex (i, false))) (d (toLex (i, true)))
    (d.strictMono (Prod.Lex.right _ (by decide)))
  exact ⟨e, fun i j hij ↦ (he i).2.trans ((d.strictMono
    (Prod.Lex.left true false hij)).trans (he j).1), hp⟩

namespace Word

/-- Restrict a word to a set of positions, with inherited order and labels. -/
def part (a : Word Q) (S : Set a.carrier) : Word Q :=
  { carrier := S, label := fun x ↦ a.label x.val }

/-- Order embedding with domination of letters. -/
def Below (r : Q → Q → Prop) (a b : Word Q) : Prop :=
  ∃ e : a.carrier → b.carrier, StrictMono e ∧ ∀ x, r (a.label x) (b.label (e x))

/-- Every letter belongs to the given set. -/
def Uses (S : Set Q) (a : Word Q) : Prop := ∀ x, a.label x ∈ S

variable {a b c : Word Q} {r : Q → Q → Prop} {S : Set Q}

/-- Word comparison is transitive for transitive letter comparison. -/
theorem Below.trans (h : Below r a b) (g : Below r b c)
    (ht : ∀ ⦃x y z⦄, r x y → r y z → r x z) : Below r a c := by
  obtain ⟨e, he, hl⟩ := h
  obtain ⟨f, hf, hm⟩ := g
  exact ⟨f ∘ e, hf.comp he, fun x ↦ ht (hl x) (hm _)⟩

/-- Extend a comparison by a letter-preserving embedding. -/
theorem Below.extend (h : Below r a b) (g : Below Eq b c) : Below r a c := by
  obtain ⟨e, he, hl⟩ := h
  obtain ⟨f, hf, hm⟩ := g
  exact ⟨f ∘ e, hf.comp he, fun x ↦ (hm (e x)) ▸ hl x⟩

/-- Letter-preserving embeddings preserve restrictions on the alphabet. -/
theorem Uses.of_below (h : Uses S b) (he : Below Eq a b) : Uses S a := by
  obtain ⟨e, -, hl⟩ := he
  exact fun x ↦ (hl x).symm ▸ h (e x)

variable {I J : Type} [LinearOrder I] [LinearOrder J]

/-- A presentation of a word as an ordered sum of a family of blocks. -/
structure SumData (a : Word Q) (f : I → Word Q) where
  /-- Inclusion of each block in the whole word. -/
  inc : ∀ i, (f i).carrier → a.carrier
  /-- Within each block the order is preserved. -/
  mono : ∀ i, StrictMono (inc i)
  /-- Each block lies strictly before every subsequent one. -/
  sep : ∀ ⦃i j⦄, i < j → ∀ x y, inc i x < inc j y
  /-- The inclusions preserve letters. -/
  lab : ∀ i x, (f i).label x = a.label (inc i x)
  /-- The inclusions cover the word. -/
  cover : ∀ x, ∃ i y, inc i y = x

variable {f : I → Word Q} {g : J → Word Q}

/-- Each block embeds in the whole word with its letters unchanged. -/
theorem SumData.block (d : SumData a f) (i : I) : Below Eq (f i) a :=
  ⟨d.inc i, d.mono i, d.lab i⟩

/-- Comparisons of blocks matched in order combine to a comparison of sums. -/
theorem SumData.below (d : SumData a f) (d' : SumData b g)
    {e : I → J} (he : StrictMono e) (h : ∀ i, Below r (f i) (g (e i))) :
    Below r a b := by
  choose u hu hl using h
  choose p q hq using d.cover
  refine ⟨fun x ↦ d'.inc (e (p x)) (u (p x) (q x)), ?_, ?_⟩
  · intro x y hxy
    have hlt : ∀ (i j : I) (v : (f i).carrier) (w : (f j).carrier),
        d.inc i v < d.inc j w → d'.inc (e i) (u i v) < d'.inc (e j) (u j w) := by
      intro i j v w hvw
      rcases lt_trichotomy i j with hij | rfl | hij
      · exact d'.sep (he hij) _ _
      · exact d'.mono _ (hu _ ((d.mono _).lt_iff_lt.mp hvw))
      · exact (not_lt_of_ge (d.sep hij w v).le hvw).elim
    exact hlt _ _ _ _ (by rwa [hq, hq])
  · intro x
    have hx := hl (p x) (q x)
    rw [d.lab, hq, d'.lab] at hx
    exact hx

end Word

end TopologyByExample.BetterQuasiOrder
