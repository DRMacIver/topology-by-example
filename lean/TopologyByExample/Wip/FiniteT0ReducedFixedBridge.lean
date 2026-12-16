/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.FixedPointModelsPart01
public import TopologyByExample.Slices.FiniteT0.DismantleCode

/-!
# A fixed-point criterion for two overlapping suborders

Suppose each suborder has the fixed-point property, and collapsing its exterior
to a specified point is monotone. A fixed-point-free map must send both specified
points outside their respective suborders. If these two points are comparable,
the absence of a corresponding comparison between the exteriors rules this out.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

theorem orderFixedPointProperty_of_two_collapses {P : Type*} [Preorder P]
    {A B : Set P} {a b : P} (ha : a ∈ A) (hb : b ∈ B) (hab : a ≤ b)
    (ao : ∀ x ∈ A, ∀ y ∉ A, x ≤ y → x ≤ a) (ai : ∀ x ∉ A, ∀ y ∈ A, x ≤ y → a ≤ y)
    (bo : ∀ x ∈ B, ∀ y ∉ B, x ≤ y → x ≤ b) (bi : ∀ x ∉ B, ∀ y ∈ B, x ≤ y → b ≤ y)
    (hn : ∀ x ∉ A, ∀ y ∉ B, ¬ x ≤ y)
    (hA : OrderFixedPointProperty A) (hB : OrderFixedPointProperty B) :
    OrderFixedPointProperty P := by
  intro f hf
  rcases exists_fixed_or_notMem ha ao ai hA f hf with h | hfa
  · exact h
  rcases exists_fixed_or_notMem hb bo bi hB f hf with h | hfb
  · exact h
  exact absurd (hf _ _ hab) (hn _ hfa _ hfb)

theorem Code.orderFixedPointProperty_of_embedCheck {c k : Code} {emb : List ℕ} {t : ℕ}
    (h : c.embedCheck k emb t = true) (hf : OrderFixedPointProperty k.Space) :
    OrderFixedPointProperty (c.maskSet t) := by
  obtain ⟨e, he⟩ := exists_equiv_of_embedCheck h
  exact orderFixedPointProperty_of_equiv e he hf

end TopologyByExample.FinitePoset
