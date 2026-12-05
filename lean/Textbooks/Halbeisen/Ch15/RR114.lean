/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch15

/-!
# Halbeisen, Related Result 114: Separative forcing notions

This file states the claim of Related Result 114 that the modified order `≤*` on a forcing notion `P`
yields a forcing notion `P*` that is separative. Separativity is defined locally, since the Chapter 15 glossary
does not contain it. The poset `P*` is a type synonym for `P` with the order `p ≤* q`, which holds when every
`r` above `q` is compatible with `p`. The statement that `P*` is equivalent to `P` is a statement about
generic extensions and is not stated here (deferred). The claim is an unproved proposition, and no proof is
given.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

-- LOCAL DEF
/-- Halbeisen, Related Result 114 (local definition). A preorder is separative when, for all elements `p`
and `q` with `p` not below `q`, some element `r` is incompatible with `p` and lies above `q`. -/
def IsSeparativeOrder (P : Type u) [Preorder P] : Prop :=
  ∀ p q : P, ¬ p ≤ q → ∃ r : P, Incompatible (· ≤ ·) r p ∧ q ≤ r

-- LOCAL DEF
/-- Halbeisen, Related Result 114 (local definition). The order `p ≤* q` on a preorder `P`: every element
`r` above `q` is compatible with `p`. -/
def starLE {P : Type u} [Preorder P] (p q : P) : Prop :=
  ∀ r : P, q ≤ r → Compatible (· ≤ ·) p r

private theorem starLE_refl {P : Type u} [Preorder P] (p : P) : starLE p p := by
  unfold starLE
  intro r hr
  unfold Compatible
  exact ⟨r, hr, le_rfl⟩

private theorem starLE_trans {P : Type u} [Preorder P] {p q s : P} (hpq : starLE p q)
    (hqs : starLE q s) : starLE p s := by
  unfold starLE at *
  intro r hr
  obtain ⟨t, hqt, hrt⟩ := hqs r hr
  obtain ⟨w, hpw, htw⟩ := hpq t hqt
  unfold Compatible
  exact ⟨w, hpw, le_trans hrt htw⟩

-- LOCAL DEF
/-- Halbeisen, Related Result 114 (local construction). The poset `P*`: a type synonym for `P`, carrying
the order `≤*`. -/
def StarPoset (P : Type u) : Type u := P

-- LOCAL DEF
/-- Halbeisen, Related Result 114 (local construction). The order `≤*` on `P` is a preorder: it is
reflexive, and transitive by passing a common upper bound through the two hypotheses. -/
instance StarPoset.instPreorder (P : Type u) [Preorder P] : Preorder (StarPoset P) where
  le p q := starLE (P := P) p q
  le_refl p := starLE_refl (P := P) p
  le_trans p q s hpq hqs := starLE_trans (P := P) hpq hqs

/-- Halbeisen, Related Result 114. For every forcing notion `P`, the poset `P*` (with the order `≤*`) is
a forcing notion, and it is separative. The claim that `P*` is equivalent to `P` is deferred, see the
module docstring. -/
def RelatedResult.star_poset_separative : Prop :=
  ∀ (P : Type u) [Preorder P], IsForcingNotion P →
    IsForcingNotion (StarPoset P) ∧ IsSeparativeOrder (StarPoset P)

end Halbeisen
