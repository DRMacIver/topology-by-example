/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch15

/-!
# Halbeisen 15.S.dense_embedding_not_surjective: dense embeddings need not be surjective

The item is a remark after the definition of a dense embedding between forcing notions. It says that
the map of a dense embedding need not be surjective, and so in general it is not an isomorphism. We
render this as an existence statement: there are forcing notions `P` and `Q`, and a dense embedding
`h : P → Q`, such that `h` is not surjective and no order isomorphism `P ≃o Q` agrees with `h`. The
definitions of forcing notion and dense embedding are the glossary's `IsForcingNotion` and
`IsDenseEmbedding`, and the forcing notions are taken in universe 0 as the book's posets are.

No object is exhibited in the book, so no witness is named here. The item is not formalized as a
statement about one particular dense embedding.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 15.S.dense_embedding_not_surjective. A dense embedding between forcing notions need not
be surjective, and it need not be an order isomorphism: there are forcing notions `P` and `Q` and a
dense embedding `h : P → Q` which is not surjective and which is not the underlying map of any order
isomorphism `P ≃o Q`. -/
theorem exists_dense_embedding_not_surjective :
    ∃ (P Q : Type) (_ : Preorder P) (_ : Preorder Q) (h : P → Q),
      IsForcingNotion P ∧ IsForcingNotion Q ∧ IsDenseEmbedding h ∧
        ¬ Function.Surjective h ∧ ¬ ∃ e : P ≃o Q, ⇑e = h := by
  sorry

end Halbeisen
