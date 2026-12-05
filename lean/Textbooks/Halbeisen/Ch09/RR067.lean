/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen, Related Result 67: Combinatorial properties of maximal almost disjoint families

This file records the claim of the Related Result that, under the Continuum Hypothesis, some mad family is
also a σ-set. The book's σ-sets are sets of reals, while a mad family is a family of subsets of `ω`; to view
it as a set of reals we use the local map `cantorEmbedding`, which sends a subset of `ω` to the real whose
ternary digits are `2` at the places it contains and `0` elsewhere. The notion of σ-set is the local
definition `IsSigmaSet`: an uncountable set of reals in which every relatively Borel subset is relatively
`G_δ`. The book's remark that Brendle and Piper also discuss related results under Martin's Axiom is a
literature pointer and is not stated. Nothing here is proved in this formalization.

Reading choice: the book does not say how a family of subsets of `ω` is regarded as a set of reals. We fix the
ternary-digit map above. Its image is the Cantor set, so the notion of σ-set for the image is the one for the
Cantor set inside `ℝ`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen, Related Result 67 (local notion). The real whose ternary expansion has digit `2` at the
places `n` in `x` and digit `0` at all other places. -/
noncomputable def cantorEmbedding (x : Set ℕ) : ℝ :=
  ∑' n : ℕ, x.indicator (fun _ => (2 : ℝ)) n / 3 ^ (n + 1)

-- LOCAL DEF
/-- Halbeisen, Related Result 67 (local notion). A σ-set is an uncountable set of reals in which every
relatively Borel subset is relatively `G_δ`: each subset `Y` of `X` of the form `X ∩ B` with `B` a Borel set
of `ℝ` also has the form `X ∩ G` with `G` a `G_δ` set of `ℝ`. -/
def IsSigmaSet (X : Set ℝ) : Prop :=
  ¬ X.Countable ∧
    ∀ Y : Set ℝ, (∃ B : Set ℝ, @MeasurableSet ℝ (borel ℝ) B ∧ Y = X ∩ B) →
      ∃ G : Set ℝ, IsGδ G ∧ Y = X ∩ G

/-- Halbeisen, Related Result 67. Under the Continuum Hypothesis there is a mad family of subsets of `ω`
whose image under `cantorEmbedding` is a σ-set of reals. The mad family is infinite and almost disjoint, as
the glossary's `IsMADFamily` requires. -/
def RelatedResult.ch_implies_mad_family_sigma_set : Prop :=
  CH → ∃ A : Set (Set ℕ), IsMADFamily A ∧ IsSigmaSet (cantorEmbedding '' A)

end Halbeisen
