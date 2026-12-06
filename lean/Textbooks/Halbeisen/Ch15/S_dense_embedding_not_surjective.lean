/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch15

/-!
# Halbeisen 15.S.dense_embedding_not_surjective: dense embeddings need not be surjective

The item is a remark after the definition of a dense embedding between forcing notions. It says that
the map of a dense embedding need not be surjective, and so in general it is not an isomorphism. We
render this as an existence statement: there are forcing notions `P` and `Q`, and a dense embedding
`h : P → Q`, such that `h` is not surjective and no order isomorphism `P ≃o Q` agrees with `h`. The
definitions of forcing notion and dense embedding are the glossary's `IsForcingNotion` and
`IsDenseEmbedding`, and the forcing notions are taken in universe 0 as the book's posets are.

The book exhibits no object, so the witness is chosen here. Its forcing notion `P` is the tree of finite
binary strings ordered by extension, and `Q` adds a new least condition below it. The map `h` sends
each string to itself and misses the new least condition. The item is not formalized as a statement
about one particular dense embedding.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- A finite binary string, ordered by extension: `a ≤ b` when `a` is a prefix of `b`. Its least
element is the empty string, and each string has two extensions by one more bit which have no common
extension. -/
private structure BinStr where
  bits : List Bool

private instance : Preorder BinStr where
  le a b := a.bits <+: b.bits
  le_refl a := List.prefix_refl a.bits
  le_trans a b c hab hbc := hab.trans hbc

/-- Two one-bit extensions of the same string have no common extension, since the bit at the
position after the common prefix would have to be both `false` and `true`. -/
private lemma binStr_not_compatible (l : List Bool) :
    ¬ Compatible (· ≤ ·) (⟨l ++ [false]⟩ : BinStr) ⟨l ++ [true]⟩ := by
  rintro ⟨c, ⟨t₁, ht₁⟩, ⟨t₂, ht₂⟩⟩
  have h : l ++ ([false] ++ t₁) = l ++ ([true] ++ t₂) := by
    simpa [List.append_assoc] using ht₁.trans ht₂.symm
  simp at h

/-- The forcing notion of finite binary strings. -/
private lemma binStr_isForcingNotion : IsForcingNotion BinStr := by
  refine ⟨⟨⟨[]⟩, fun q => List.nil_prefix⟩, fun p => ?_⟩
  exact ⟨⟨p.bits ++ [false]⟩, ⟨p.bits ++ [true]⟩, List.prefix_append _ _,
    List.prefix_append _ _, binStr_not_compatible p.bits⟩

/-- In `WithBot BinStr`, the two one-bit extensions of a string are incompatible, since a common
extension cannot be the new least element. -/
private lemma withBot_not_compatible (l : List Bool) :
    Incompatible (· ≤ ·) ((⟨l ++ [false]⟩ : BinStr) : WithBot BinStr)
      ((⟨l ++ [true]⟩ : BinStr) : WithBot BinStr) := by
  rintro ⟨c, hc₁, hc₂⟩
  induction c using WithBot.recBotCoe with
  | bot => exact absurd hc₁ (by simp)
  | coe c' =>
    exact binStr_not_compatible l ⟨c', WithBot.coe_le_coe.mp hc₁, WithBot.coe_le_coe.mp hc₂⟩

/-- The forcing notion `P` with a new least condition added below it, realised as `WithBot`. -/
private lemma withBot_binStr_isForcingNotion : IsForcingNotion (WithBot BinStr) := by
  refine ⟨⟨⊥, fun q => bot_le⟩, fun p => ?_⟩
  induction p using WithBot.recBotCoe with
  | bot =>
    exact ⟨((⟨[false]⟩ : BinStr) : WithBot BinStr), ((⟨[true]⟩ : BinStr) : WithBot BinStr),
      bot_le, bot_le, withBot_not_compatible []⟩
  | coe a =>
    exact ⟨((⟨a.bits ++ [false]⟩ : BinStr) : WithBot BinStr),
      ((⟨a.bits ++ [true]⟩ : BinStr) : WithBot BinStr),
      WithBot.coe_le_coe.mpr (List.prefix_append _ _),
      WithBot.coe_le_coe.mpr (List.prefix_append _ _), withBot_not_compatible a.bits⟩

/-- The map embedding `BinStr` into `WithBot BinStr`, which misses the new least element. -/
private lemma withBot_coe_isDenseEmbedding :
    IsDenseEmbedding (fun a : BinStr => ((a : BinStr) : WithBot BinStr)) := by
  refine ⟨fun p₀ p₁ => WithBot.coe_le_coe.symm, fun q => ?_⟩
  induction q using WithBot.recBotCoe with
  | bot => exact ⟨⟨[]⟩, bot_le⟩
  | coe a => exact ⟨a, le_rfl⟩

private lemma withBot_coe_not_surjective :
    ¬ Function.Surjective (fun a : BinStr => ((a : BinStr) : WithBot BinStr)) := by
  intro hs
  obtain ⟨p, hp⟩ := hs ⊥
  exact WithBot.coe_ne_bot hp

/-- Halbeisen 15.S.dense_embedding_not_surjective. A dense embedding between forcing notions need not
be surjective, and it need not be an order isomorphism: there are forcing notions `P` and `Q` and a
dense embedding `h : P → Q` which is not surjective and which is not the underlying map of any order
isomorphism `P ≃o Q`. -/
theorem exists_dense_embedding_not_surjective :
    ∃ (P Q : Type) (_ : Preorder P) (_ : Preorder Q) (h : P → Q),
      IsForcingNotion P ∧ IsForcingNotion Q ∧ IsDenseEmbedding h ∧
        ¬ Function.Surjective h ∧ ¬ ∃ e : P ≃o Q, ⇑e = h := by
  refine ⟨BinStr, WithBot BinStr, inferInstance, inferInstance,
    fun a => ((a : BinStr) : WithBot BinStr), binStr_isForcingNotion,
    withBot_binStr_isForcingNotion, withBot_coe_isDenseEmbedding, withBot_coe_not_surjective, ?_⟩
  rintro ⟨e, he⟩
  exact withBot_coe_not_surjective (by rw [← he]; exact e.surjective)

end Halbeisen
