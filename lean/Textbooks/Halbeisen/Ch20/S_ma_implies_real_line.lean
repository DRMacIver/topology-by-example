/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch20
import Halbeisen.Ch20.S_cantor_characterisation
import Halbeisen.Ch20.I20_3

/-!
# Halbeisen 20.S.ma_implies_real_line: MA(ω₁) forces every complete ccc dense order to be the real line

The item says that under MA(ω₁), every dense, unbounded, complete linear order with the chain condition
is isomorphic to the real line. The Lean renders MA(ω₁) as `MAκ (Cardinal.aleph 1)` from Chapter 14, and
the linear-order notions as the Chapter 20 glossary. The book obtains the claim from Proposition 20.3
(under MA(ω₁) there is no Suslin line, so such an order is separable) together with Cantor's
characterisation of the real line, which the book cites as well known. The Cantor characterisation is
taken as an explicit hypothesis, the cited proposition `Halbeisen.Cited.cantor_characterisation` (item
20.S.cantor_characterisation), at universe zero.

Two conventions are fixed here. The order is taken over `Type` (universe zero), since MA(κ) and the real
line are both there. The order is assumed non-empty: the empty order satisfies the four hypotheses
vacuously but is not isomorphic to the real line, so the claim is read for non-empty orders. This is the
degenerate-case hypothesis of the formalization, the same reading as in the glossary's `SuslinProblem`.
Proposition 20.3 is not stated here; it is not needed for the statement, and the proof stage will use its
formalization.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 20.S.ma_implies_real_line, assuming Halbeisen 20.S.cantor_characterisation (cited). Under
MA(ℵ₁), every non-empty dense, unbounded, complete linear order over `Type` that satisfies the chain
condition is order-isomorphic to the real line. hypothesis_added: the non-emptiness of the order. -/
theorem ma_implies_real_line
    (hMA : MAκ (Cardinal.aleph 1)) (hCantor : Halbeisen.Cited.cantor_characterisation.{0})
    (P : Type) [LinearOrder P] [Nonempty P]
    (hdense : DenselyOrdered P) (hunb : IsUnboundedLinOrder P) (hcomp : IsCompleteLinOrder P)
    (hccc : LinOrderCCC P) :
    Nonempty (P ≃o ℝ) := by
  -- Under MA(ℵ₁) there is no Suslin line (Proposition 20.3), so a dense, unbounded, complete ccc
  -- order is separable; the cited Cantor characterisation then gives the isomorphism with ℝ.
  have hsep : IsSeparableLinOrder P := by
    by_contra hns
    exact not_isSuslinLine_of_maKappa_aleph_one hMA
      ⟨P, inferInstance, hdense, hunb, hcomp, hccc, hns⟩
  obtain ⟨-, hiso⟩ := hCantor
  exact hiso P ‹Nonempty P› hdense hunb hcomp hsep

end Halbeisen
