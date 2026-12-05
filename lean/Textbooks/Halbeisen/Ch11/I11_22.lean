/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.22: a fixed ultrafilter image forces a set of fixed points

Item 11.22 says that for an ultrafilter `U` on `ω` and a function `f : ω → ω`, if the image `f(U)` equals `U`, then the
set of natural numbers `n` with `f n = n` belongs to `U`. The book's ultrafilter is an `Ultrafilter ℕ`, its
function is a function `ℕ → ℕ`, and its image `f(U)` is the glossary's `imageUltrafilter f U`, which is
`Ultrafilter.map f U` and is bridged to the book's formula by `mem_imageUltrafilter_iff`. The equality `f(U) = U`
is an equality of ultrafilters, that is, of the families of their members.

The book's proof of this item is not formalized yet; the proof is pending a later proof stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 11.22. For every ultrafilter `U` on `ω` and every function `f : ω → ω`, if the image of `U`
under `f` is `U` itself, then the set of `n` with `f n = n` belongs to `U`. -/
theorem fixedPoints_mem_of_imageUltrafilter_eq (U : Ultrafilter ℕ) (f : ℕ → ℕ)
    (hf : imageUltrafilter f U = U) : {n : ℕ | f n = n} ∈ U := by
  sorry

end Halbeisen
