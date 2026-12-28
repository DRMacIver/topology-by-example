/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.PsiRecord

/-!
# The supply of labels in each uniform ball

We allow countably many copies of each label. This convention also
works for finite families, including on the empty compact set.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.PsiLift

variable {X A : Type} [TopologicalSpace X]

/-- Every positive-radius uniform ball contains enough labels to encode
the whole family, allowing countable multiplicity on both sides. -/
@[expose] public def Packed (P : Family X A) : Prop :=
  ∀ a (r : CpSpace X) (δ : ℝ), 0 < δ → #(ℕ × P.D a) ≤
    #(ℕ × {d : P.D a // ∀ x ∈ P.H a, |r.val x - (P.eval a d).val x| ≤ δ})

end TopologyByExample.OpenProblems.Resolved.PsiLift
