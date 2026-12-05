/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen, Related Result 107: MA(σ-centred) and the pseudo-intersection number

This file states the claim of the Related Result that Martin's Axiom restricted to σ-centred posets holds
exactly when the pseudo-intersection number equals the continuum. The variant is the glossary predicate
`MAProp` applied to the property `IsSigmaCentred` of posets in `Type`, and the two cardinals are the
glossary definitions `pseudoIntersectionNumber` and `Cardinal.continuum`. The claim is an equivalence of
two propositions, so it is stated as a single proposition. It is not proved here: the forward direction is
the book's Theorem 14.5, and the converse is attributed in the book to Bell. The attribution is a literature
pointer and is not stated.

No degenerate-case hypothesis is needed and no hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 107. Martin's Axiom for σ-centred posets holds if and only if the
pseudo-intersection number equals the continuum. -/
def RelatedResult.ma_sigma_centred_iff_pseudoIntersectionNumber_eq_continuum : Prop :=
  MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P) ↔
    pseudoIntersectionNumber = Cardinal.continuum.{0}

end Halbeisen
