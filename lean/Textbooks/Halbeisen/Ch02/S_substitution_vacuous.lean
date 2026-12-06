/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch02

/-!
# Halbeisen 2.S.substitution_vacuous: substitution for a variable that does not occur free

Halbeisen 2.S.substitution_vacuous (an example in the chapter on syntax). Two claims about the
substitution `φ(ν/τ)`, for a formula `φ`, a variable `ν` and a term `τ`, under the hypothesis that
`ν` does not occur free in `φ`: the substitution is admissible, and it returns `φ` itself (the
book's identity `φ ≡ φ(x/τ)`). Both claims are stated for the glossary notions
`Halbeisen.Formula.subst` and `Halbeisen.Formula.IsAdmissibleSubst`, over an arbitrary type of
variables with decidable equality. The proofs are the glossary's lemmas for vacuous substitution,
which go by induction on the formula.

No claim of the item is deferred, and no hypothesis is added beyond the book's own.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

universe u v w

namespace Halbeisen

/-- Halbeisen 2.S.substitution_vacuous. If `ν` does not occur free in `φ`, then the substitution of
any term `τ` for `ν` in `φ` is admissible. -/
theorem substitution_vacuous_isAdmissible {L : FirstOrder.Language.{u, v}} {V : Type w}
    [DecidableEq V] (φ : Formula L V) (ν : V) (τ : L.Term V) (h : ν ∉ Formula.free φ) :
    Formula.IsAdmissibleSubst φ ν τ :=
  Formula.isAdmissibleSubst_of_notMem_free ν τ φ h

/-- Halbeisen 2.S.substitution_vacuous. If `ν` does not occur free in `φ`, then the substitution of
any term `τ` for `ν` in `φ` returns `φ` itself. -/
theorem substitution_vacuous_eq {L : FirstOrder.Language.{u, v}} {V : Type w}
    [DecidableEq V] (φ : Formula L V) (ν : V) (τ : L.Term V) (h : ν ∉ Formula.free φ) :
    Formula.subst φ ν τ = φ :=
  Formula.subst_eq_self_of_notMem_free ν τ φ h

end Halbeisen
