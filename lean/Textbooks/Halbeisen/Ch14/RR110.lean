/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen, Related Result 110: magic sets under MA(σ-centred)

This file records the two positive claims of the Related Result about magic sets of reals, which are the
glossary's `IsMagicSet`: that such a set exists under the Continuum Hypothesis, and that it exists under
MA(σ-centred). Both are cited by the book without proof, so each is stated as a `Prop`-valued definition
in the `RelatedResult` namespace and nothing here is proved. The remaining claim of the Related Result, that
there are models of ZFC without magic sets, is a consistency statement and is not stated (see the deferred
part recorded for this item). The book's displayed definition of a magic set is the glossary's `IsMagicSet`
and is not restated here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 110. Under the Continuum Hypothesis there is a magic set of reals, that is,
a set `M ⊆ ℝ` with `IsMagicSet M`. The book cites Berarducci and Dikranjan for this. -/
def RelatedResult.magicSet_of_ch : Prop :=
  CH → ∃ M : Set ℝ, IsMagicSet M

/-- Halbeisen, Related Result 110. Martin's Axiom for σ-centred posets, `MAProp` applied to the glossary
property `IsSigmaCentred`, implies that there is a magic set of reals. The book cites Schumacher for this,
as an improvement of the Continuum Hypothesis case. -/
def RelatedResult.magicSet_of_ma_sigmaCentred : Prop :=
  MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P) → ∃ M : Set ℝ, IsMagicSet M

end Halbeisen
