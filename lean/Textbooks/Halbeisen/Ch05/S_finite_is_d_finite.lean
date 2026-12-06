/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.finite_is_d_finite: every finite set is D-finite

The item is a remark in the main text: every finite set is D-finite, that is, its cardinality is
not transfinite. The statement is the glossary's notion `IsDFiniteSet` applied to a set `A` of an
arbitrary type that is finite in Mathlib's sense (`Set.Finite`). The glossary bridge
`isDFiniteSet_iff` identifies D-finiteness with finiteness under the choice-based reading, so the
statement is a direct consequence of that bridge.

The same passage also remarks that D-finite sets need not be finite. That is a ZF claim that the
choice-based glossary cannot express, and it is not part of this item's statement, so it is not
formalized here (see the dropped condition for D-finite in the chapter glossary).

No degenerate-case hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.S.finite_is_d_finite. Every finite set is D-finite. -/
theorem isDFiniteSet_of_finite {α : Type u} (A : Set α) (hA : A.Finite) : IsDFiniteSet A :=
  (isDFiniteSet_iff A).2 hA

end Halbeisen
