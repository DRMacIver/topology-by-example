/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07

/-!
# Halbeisen 7.S.hausdorff_word_matrices: matrix form of the alternating words in `H`

This file states the one claim of the item: a short inductive exercise giving the shape of the matrices of the
words `ψ^{ε_n} φ ⋯ ψ^{ε_1} φ` in the Hausdorff group. Each such product, multiplied by `2^n`, is an explicit
`3 × 3` pattern whose entries are integers, with a fixed `√3` placement, and with parity conditions on the
integers. The signs `ε_k` are coded by Booleans as in the glossary (`true` is `+1`, `false` is `-1`), and the
list of signs is read so that its head is the leftmost factor, as in the glossary's `hausdorffWordCore`. The
exercise is stated for words of length at least one. The item has no deferred parts. Its proof is left to the
reader, so the statement carries a `sorry` placeholder for the proof stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

noncomputable section

/-- Halbeisen 7.S.hausdorff_word_matrices. For every alternating word of positive length in `ψ^{±1}` and `φ`,
the matrix of the word, multiplied by `2^n` where `n` is the length, is an integer pattern with the stated
placement of `√3` and the stated parities of its entries. -/
theorem hausdorff_word_matrix_form (l : List Bool) (hl : 1 ≤ l.length) :
    ∃ (a : Fin 5 → ℤ) (b : Fin 4 → ℤ), (∀ i, Even (a i)) ∧ (∀ j, Odd (b j)) ∧
      ((hausdorffWordCore l : SO3) : Matrix (Fin 3) (Fin 3) ℝ) =
        (1 / 2 ^ l.length : ℝ) •
          !![(a 0 : ℝ), (b 0 : ℝ) * Real.sqrt 3, (b 1 : ℝ);
            (a 1 : ℝ) * Real.sqrt 3, (b 2 : ℝ), (b 3 : ℝ) * Real.sqrt 3;
            (a 2 : ℝ), (a 3 : ℝ) * Real.sqrt 3, (a 4 : ℝ)] := by
  sorry

end

end Halbeisen
