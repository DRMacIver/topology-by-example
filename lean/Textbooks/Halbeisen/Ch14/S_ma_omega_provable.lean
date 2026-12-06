/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.S.ma_omega_provable: Martin's Axiom for countably many dense sets

This item states that the case κ = ω of MA(κ) holds outright, with no hypothesis beyond the
background theory. The statement is the glossary predicate `MAκ` at `Cardinal.aleph0`, which
quantifies over nonempty ccc posets in `Type` and families of open dense sets of cardinality at most
ω. The book's reason is that this case is Proposition 14.0, the Rasiowa–Sikorski lemma, which the
glossary already proves as `maκ_aleph0`; the statement here is a separate theorem about the named
glossary predicate and its proof is the glossary's `maκ_aleph0` itself. Nothing in the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 14.S.ma_omega_provable. The statement MA(ω) holds without any extra hypothesis. -/
theorem ma_aleph0_provable : MAκ Cardinal.aleph0 :=
  maκ_aleph0

end Halbeisen
