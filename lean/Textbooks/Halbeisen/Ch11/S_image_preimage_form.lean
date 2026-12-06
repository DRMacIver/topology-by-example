/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.S.image_preimage_form: the image of an ultrafilter in preimage form

The item asks the reader to check a description of the image ultrafilter `f(V)` of an ultrafilter `V` on `ω`
under a function `f` on `ω`: the sets of naturals `x` that belong to `f(V)` are exactly those whose preimage
`f⁻¹[x] = {n : f n ∈ x}` belongs to `V`. The glossary notion `imageUltrafilter` (Mathlib's `Ultrafilter.map`)
is used for `f(V)`, and the preimage is Mathlib's `f ⁻¹' x`. The statement is a set equality, with both sides
read as subsets of the power set of `ω`. The item's `V` is taken to be an ultrafilter, the only kind of set
for which the book defines `f(V)`; this is a convention and is not a hypothesis added to the book's statement.
No claim of the item is deferred. The book leaves the verification to the reader; the proof below unfolds the
image ultrafilter as Mathlib's `Ultrafilter.map`, whose membership criterion is exactly the preimage condition.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.S.image_preimage_form. For a function `f` on `ω` and an ultrafilter `V` on `ω`, a set `x` of
naturals lies in the image ultrafilter `f(V)` exactly when its preimage under `f` lies in `V`. -/
theorem imageUltrafilter_setOf_mem_eq_setOf_preimage_mem (f : ℕ → ℕ) (V : Ultrafilter ℕ) :
    {x : Set ℕ | x ∈ imageUltrafilter f V} = {x : Set ℕ | f ⁻¹' x ∈ V} := by
  ext x
  exact Ultrafilter.mem_map

end Halbeisen
