/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen, Related Result 102: The dual shattering number

This file states the three bounds that the Related Result attributes to the literature for the dual shattering
number `dualShatteringNumber` and the shattering number `shatteringNumber` of Chapter 9: the dual shattering number
is at least `ℵ₁`, at most the shattering number, and the shattering number is at most the continuum. The first bound
is stated under the hypothesis that a shattering family of mao families exists, which the book presupposes when it
takes the least cardinality of such a family; without it the glossary's junk value `0` would make the bound false.
The second bound takes the same hypothesis, so that `dualShatteringNumber` is a genuine minimum there too. The
shattering number needs no such hypothesis: shattering families exist (Chapter 9 constructs one of size `𝔠`).
The Related Result's definitions (almost orthogonality, compatibility, mao families, shattering and the dual
shattering number) are glossary notions and are not restated. The consistency statements that accompany the bounds
are metamathematical and are not stated here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-- Halbeisen, Related Result 102. Whenever a shattering family of mao families exists, the dual shattering number
is at least `ℵ₁`. -/
def RelatedResult.aleph_one_le_dualShatteringNumber : Prop :=
  (∃ H : Set (Set (Set (Set ℕ))), IsDualShatteringFamily H) →
    Cardinal.aleph 1 ≤ dualShatteringNumber

/-- Halbeisen, Related Result 102. Whenever a shattering family of mao families exists, the dual shattering number
is at most the shattering number of Chapter 9. -/
def RelatedResult.dualShatteringNumber_le_shatteringNumber : Prop :=
  (∃ H : Set (Set (Set (Set ℕ))), IsDualShatteringFamily H) →
    dualShatteringNumber ≤ shatteringNumber

/-- Halbeisen, Related Result 102. The shattering number of Chapter 9 is at most the continuum. -/
def RelatedResult.shatteringNumber_le_continuum : Prop :=
  shatteringNumber ≤ Cardinal.continuum

end Halbeisen
