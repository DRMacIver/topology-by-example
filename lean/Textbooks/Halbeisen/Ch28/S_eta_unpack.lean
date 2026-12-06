/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch28

/-!
# Halbeisen 28.S.eta_unpack: the shape of a node of the product tree

This remark says that every node `η` of the product tree `T^⊗` is a finite sequence `⟨η(l) : l ≤ n⟩`
for some level `n`, where each `η(l)` is a binary sequence of length `l`. In the Lean glossary a node
is a pair `⟨n, f⟩` of a level and a dependent function `f` whose value at `l ≤ n` lies in `Fin l → Fin 2`
(see `ProductTreeNode` and `ProductTreeFiber`), so the statement is a restatement of that representation:
the membership clause `η ∈ T^⊗` is carried by the type, and the claim is that the level `n` and the
function `f` can be read off from `η`. The remark carries no proof in the book. Here the proof takes
the level to be the first coordinate of `η` and the function to be its second coordinate.

Formalized: item 28.S.eta_unpack (an unnumbered remark, proof omitted in the book).
Not formalized: none.
Degenerate-case hypotheses: none.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 28.S.eta_unpack. Every node `η` of `T^⊗` is, for some level `n`, the pair consisting of `n`
and a family `f` with `f l` a binary sequence of length `l` for each `l ≤ n`. -/
theorem productTree_unpack (η : ProductTreeNode) (hη : η ∈ productTree) :
    ∃ n : ℕ, ∃ f : (l : Fin (n + 1)) → Fin (l : ℕ) → Fin 2, η = ⟨n, f⟩ := by
  -- The membership clause is carried by the type of `η`, so the witness is `η` itself and `hη` is
  -- discarded.
  exact (fun _ => ⟨η.1, η.2, rfl⟩) hη

end Halbeisen
