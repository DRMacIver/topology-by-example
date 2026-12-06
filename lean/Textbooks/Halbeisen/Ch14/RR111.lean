/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen, Related Result 111: Whitehead's problem

This file translates the claims of Related Result 111 of Chapter 14, which concern Whitehead's problem
and the glossary notion of a Whitehead group. A Whitehead group is an abelian group, written additively,
so the groups tested against it are abelian as well (see the glossary entry for `IsWhiteheadGroup`); a
free abelian group is one with `Module.Free ℤ G`. The book's surrounding remark that Martin's Axiom was an
early application in algebra is a historical comment and is not stated.

The two stated claims are: every countable Whitehead group is free, and, assuming Martin's Axiom and the
failure of the Continuum Hypothesis, there is a Whitehead group that is not free. Both are cited from the
literature and are not proved here. The book's further remark that freeness of an uncountable Whitehead
group is undecidable in ZFC is a statement about provability and consistency, so it is not stated.
The open-ended question of freeness for all Whitehead groups is not a claim, so it is not stated either.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen, Related Result 111. Every countable Whitehead group is free: for an abelian group `G`
that is countable (finite or countably infinite) and is a Whitehead group, `G` is a free `ℤ`-module.
The book states this as a known fact without proof here. -/
def RelatedResult.countable_whitehead_is_free : Prop :=
  ∀ (G : Type u) [AddCommGroup G], IsWhiteheadGroup G → Countable G → Module.Free ℤ G

/-- Halbeisen, Related Result 111. Shelah's theorem: if Martin's Axiom holds and the Continuum Hypothesis
fails, then there is a Whitehead group that is not free. The book attributes this to Shelah and refers
to Fremlin for a further account; the statement is cited, not proved here. -/
def RelatedResult.shelah_nonfree_whitehead_group : Prop :=
  MA → ¬ CH → ∃ (G : Type) (_ : AddCommGroup G), IsWhiteheadGroup G ∧ ¬ Module.Free ℤ G

end Halbeisen
