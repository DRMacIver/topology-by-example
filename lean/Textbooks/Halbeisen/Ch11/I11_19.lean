/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.19: the image of an ultrafilter is an ultrafilter

Item 11.19 says that if `V` is an ultrafilter on `ω` and `f` is a function on `ω`, then the family `f(V)` defined by
the book's formula is again an ultrafilter on `ω`. The glossary's `imageUltrafilter` is `Ultrafilter.map`, so the
ultrafilter property is built into its type and would make the statement trivial. The statement here therefore
goes through the book's own formula, `imageFamily` below, and asserts that this family is the family of some
ultrafilter. The book's function `f` is taken as a function `ℕ → ℕ`, and the book's `V ⊆ P(ω)` is an
`Ultrafilter ℕ`. The glossary bridge `mem_imageUltrafilter_iff` identifies the two descriptions, but is not used
in this statement.

The proof identifies `imageFamily f V` with the image ultrafilter `Ultrafilter.map f V`: a set `x` lies in the
image family exactly when its preimage `f ⁻¹' x` lies in `V`. The ultrafilter property then comes from Mathlib.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF

/-- Halbeisen 11.19 (local). The family of sets `x ⊆ ω` that contain the image under `f` of some set in the
ultrafilter `V`, written as the book defines `f(V)`. -/
def imageFamily (f : ℕ → ℕ) (V : Ultrafilter ℕ) : Set (Set ℕ) :=
  {x | ∃ y ∈ V, f '' y ⊆ x}

/-- Halbeisen 11.19. If `V` is an ultrafilter on `ω` and `f : ω → ω`, then the family `f(V)` is an ultrafilter on
`ω`: it is exactly the family of members of some ultrafilter on `ω`. -/
theorem imageFamily_is_ultrafilter (f : ℕ → ℕ) (V : Ultrafilter ℕ) :
    ∃ U : Ultrafilter ℕ, ∀ x : Set ℕ, x ∈ U ↔ x ∈ imageFamily f V := by
  refine ⟨Ultrafilter.map f V, fun x => ?_⟩
  rw [Ultrafilter.mem_map]
  constructor
  · intro hx
    exact ⟨f ⁻¹' x, hx, image_preimage_subset f x⟩
  · rintro ⟨y, hy, hyx⟩
    exact Filter.mem_of_superset hy (fun z hz => hyx (mem_image_of_mem f hz))

end Halbeisen
