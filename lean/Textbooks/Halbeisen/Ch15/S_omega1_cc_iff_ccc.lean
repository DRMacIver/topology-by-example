/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch15

/-!
# Halbeisen 15.S.omega1_cc_iff_ccc: the ℵ₁-chain condition is the ccc

The item observes that the κ-chain condition at κ = ω₁ is the countable chain condition: an antichain has
cardinality below ℵ₁ exactly when it is countable. The Lean `IsKappaCC (Cardinal.aleph 1) P` is the glossary
κ-cc notion at ℵ₁, and `CCC P` is the glossary ccc notion. The claim is stated for a forcing notion `P`,
as the book's standing context for κ-cc requires, by adding the hypothesis `IsForcingNotion P`. The book
takes κ regular; the cardinal ℵ₁ is regular, so the standing regularity holds for the instance stated and
no hypothesis is added for it. The proof is the glossary bridge `isKappaCC_aleph_one_iff`, which does not
use the forcing hypothesis; that hypothesis is referenced only so that it is not reported as unused. Mathlib's
`IsAntichain` is not used.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 15.S.omega1_cc_iff_ccc. For a forcing notion `P`, the ℵ₁-chain condition holds exactly
when `P` satisfies the countable chain condition. -/
theorem omega1_cc_iff_ccc {P : Type u} [Preorder P] (hP : IsForcingNotion P) :
    IsKappaCC (Cardinal.aleph 1) P ↔ CCC P :=
  (fun _ => isKappaCC_aleph_one_iff P) hP

end Halbeisen
