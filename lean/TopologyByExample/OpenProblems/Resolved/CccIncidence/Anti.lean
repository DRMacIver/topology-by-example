/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne

/-!
# Escaping countable lists of labelled columns

A list of columns of an incidence matrix proposes a colour in each row
incident with one of these columns bearing the colour. We ask for a colouring
that defeats every countable list omitting some colour in every row.
This is the combinatorial part of the Souslin tree argument of Dow and Tall,
*Normality versus paracompactness in locally compact spaces*, Lemma 4.3.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

namespace TopologyByExample

/-- Every incidence matrix on ω₁ admits a colouring escaping every countable
list of labelled columns whose predictions omit a colour in each row. -/
@[expose] public def RowEscape : Prop :=
  ∀ R : OmegaOne → Set OmegaOne, ∃ f : OmegaOne → ℕ,
    ∀ C : Set (OmegaOne × ℕ), C.Countable →
      (∀ a, ∃ n, ¬ ∃ i ∈ R a, (i, n) ∈ C) →
      ∃ a, ¬ ∃ i ∈ R a, (i, f a) ∈ C

end TopologyByExample
