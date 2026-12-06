/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.hj_one_value: the Hales–Jewett function at n = 1

The item is an example in the coda on the Hales–Jewett theorem: for every positive integer `r`, the Hales–Jewett
function `HJ(1, r)` equals `1`. The Lean statement is `halesJewettFunction 1 r = 1` under the hypothesis `0 < r`,
which restores the book's standing requirement that `r` be positive. The positivity of `r` is needed: for `r = 0`
the glossary's `halesJewettFunction` takes the junk value `0`. No existence hypothesis is assumed: for `n = 1` the
bound `l = 1` is verified directly from the glossary definition, so the Hales–Jewett Theorem 12.1 is not used.

No part of the item is deferred, and no degenerate-case hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 12.S.hj_one_value. For every positive integer `r`, the Hales–Jewett function at `n = 1` and `r`
is `1`. -/
theorem halesJewettFunction_one_value :
    ∀ r : ℕ, 0 < r → halesJewettFunction 1 r = 1 := by
  intro r hr
  -- The bound `1`: the domain `funsLToN 1 1` has a single element, so the constant set `{0}` of
  -- coordinates and the value of the colouring at that element give the required monochromatic set.
  have hbound : IsHalesJewettBound 1 r 1 := by
    intro π
    refine ⟨{0}, Finset.singleton_nonempty 0, fun _ => 0, π (fun _ => 0), ?_⟩
    intro f _ _
    have hf : f = fun _ => 0 := funext fun i => Subsingleton.elim _ _
    rw [hf]
  -- `0` is not a bound: with no coordinates available, the coordinate set `s` cannot be non-empty.
  have hex : ∃ l, IsHalesJewettBound 1 r l := ⟨1, hbound⟩
  have hmem := isHalesJewettBound_halesJewettFunction hex
  have hle : halesJewettFunction 1 r ≤ 1 := halesJewettFunction_le hbound
  have hpos : halesJewettFunction 1 r ≠ 0 := by
    intro h0
    rw [h0] at hmem
    obtain ⟨s, hs, _⟩ := hmem (fun _ => ⟨0, hr⟩)
    obtain ⟨x, _⟩ := hs
    exact x.elim0
  omega

end Halbeisen
