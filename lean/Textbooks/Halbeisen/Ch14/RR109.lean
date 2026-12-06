/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen, Related Result 109: MA(σ-linked)

This file states the chain of implications among Martin's Axiom and its variants for σ-linked,
σ-centred and countable posets, as three separate propositions. Each variant MA(PP) is the glossary
predicate `MAProp` applied to a property of posets in `Type`. The book's claim that the reverse
implications fail is a consistency result that the book refers to the literature for; it is not
stated here (deferred). The statements are unproved propositions, and no proof is given.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 109. Martin's Axiom implies MA(σ-linked): every nonempty σ-linked
poset in `Type` is ccc, so MA for ccc posets yields the variant for σ-linked posets. -/
def RelatedResult.ma_implies_ma_sigma_linked : Prop :=
  MA → MAProp (fun (P : Type) [Preorder P] => IsSigmaLinked P)

/-- Halbeisen, Related Result 109. MA(σ-linked) implies MA(σ-centred): every σ-centred poset is
σ-linked, since members of a centred set are pairwise compatible. -/
def RelatedResult.ma_sigma_linked_implies_ma_sigma_centred : Prop :=
  MAProp (fun (P : Type) [Preorder P] => IsSigmaLinked P) →
    MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P)

/-- Halbeisen, Related Result 109. MA(σ-centred) implies MA(countable): every countable poset is
σ-centred, as it is the union of countably many singletons, each of which is centred. -/
def RelatedResult.ma_sigma_centred_implies_ma_countable : Prop :=
  MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P) →
    MAProp (fun (P : Type) [Preorder P] => Countable P)

end Halbeisen
