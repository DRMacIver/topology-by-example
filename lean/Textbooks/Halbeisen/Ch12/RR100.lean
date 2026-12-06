/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen, Related Result 100: Ramseyan ultrafilters

This file states the one claim of Related Result 100 that the formalization records, each as a proposition with
no proof obligation. Ramseyan ultrafilters are the glossary predicate `IsRamseyanUltrafilter`, built from
partition-ultrafilters, the finite partitions `(ω)^(n)` and the star-neighbourhoods `(X)^(n)*` (`xNStar`). The
continuum hypothesis is `CH`, and `2 ^ 𝔠` is the cardinal power of `Cardinal.continuum`. The glossary has no
notion of isomorphism for partition-ultrafilters, so one is defined below in the same way as the glossary's
isomorphism of ordinary ultrafilters: a bijection of ω carries one family onto the other, acting on each
partition blockwise. The glossary's `xNStar X n` drops the standing assumption `X ∈ (ω)^ω`; this assumption
holds for every member of a partition-ultrafilter, since partition-filters consist of infinite partitions, so
the notion is used unchanged.

The remarks on Ramsey partition-ultrafilters (their consistency with ZFC, the open question whether CH implies
their existence, and the comparison of the two kinds of ultrafilter) are not stated here, and neither is the
pointer to Related Result 79.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF
/-- The relabelling of a family of subsets of ω along a map `f : ℕ → ℕ`: each member `B` of the family `X` is
replaced by its image `f '' B`. For a partition `X` of ω and a bijection `f`, the result is again a partition
of ω. -/
def relabelPartitionFamily (f : ℕ → ℕ) (X : Set (Set ℕ)) : Set (Set ℕ) :=
  (fun B : Set ℕ => f '' B) '' X

-- LOCAL DEF
/-- Two partition-ultrafilters are isomorphic when a bijection of ω carries one onto the other, acting on each
partition by relabelling its blocks. This is the analogue, for partition-ultrafilters, of the glossary's
`IsomorphicUltrafilters`; the book does not give the definition at this point. -/
def IsomorphicPartitionUltrafilters (U V : Set (Set (Set ℕ))) : Prop :=
  ∃ f : ℕ → ℕ, Function.Bijective f ∧ U = relabelPartitionFamily f '' V

/-- Halbeisen, Related Result 100 (the existence of many Ramseyan ultrafilters under CH). Under the continuum
hypothesis there is a family of Ramseyan ultrafilters of cardinality `2 ^ 𝔠` whose distinct members are not
isomorphic. -/
def RelatedResult.ch_implies_pairwise_nonisomorphic_ramseyan_ultrafilters : Prop :=
  CH → ∃ F : Set (Set (Set (Set ℕ))), #F = (2 : Cardinal.{0}) ^ Cardinal.continuum.{0} ∧
    (∀ U ∈ F, IsRamseyanUltrafilter U) ∧
      ∀ U ∈ F, ∀ V ∈ F, U ≠ V → ¬ IsomorphicPartitionUltrafilters U V

end Halbeisen
