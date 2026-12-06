/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.min_ramsey_ultrafilter_family: a Ramsey partition-family from a Ramsey ultrafilter

The item constructs a family of partitions from a Ramsey ultrafilter. Starting from a Ramsey ultrafilter `F` on `ω`,
the family `C` of infinite partitions `X` of `ω` whose set of block minima `Min(X)` lies in `F` is claimed to be a
Ramsey partition-family. The book gives no proof: it points to Chapter 11, Related Result 91 (a characterisation of
Ramsey ultrafilters by a game), and does not carry out the transfer of that game to the partition game `𝒢_C`. The
claim is therefore stated as the cited proposition `Halbeisen.Cited.min_ramsey_ultrafilter_family`, and this file
does not import the Related Result module, since the claim does not use it. The Ramsey ultrafilter is the glossary's
`IsRamseyUltrafilter`, which includes freeness, so the book's requirement `F ⊆ [ω]^ω` is built in. The membership
`Min(X) ∈ F` is the glossary's `partitionMin` with the ultrafilter's membership.

The book introduces the example as "non-trivial", contrasting it with the easy examples `(ω)^ω` and `(X)^ω`
given just before it. That is an informal qualifier rather than a separately stated claim, so it is not
formalized here. No degenerate case is
excluded and no hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 12.S.min_ramsey_ultrafilter_family (cited, not proved in the book). For every Ramsey ultrafilter `F`
on `ω`, the family of infinite partitions `X` of `ω` with `Min(X) ∈ F` is a Ramsey partition-family. -/
def Cited.min_ramsey_ultrafilter_family : Prop :=
  ∀ F : Ultrafilter ℕ, IsRamseyUltrafilter F →
    IsRamseyPartitionFamily {X | X ∈ omegaInfPartitions ∧ partitionMin X ∈ F}

end Halbeisen
