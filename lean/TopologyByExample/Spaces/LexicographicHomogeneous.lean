/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Homogeneity of the lexicographic integer power

Coordinatewise translation preserves the order at the first differing index.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.LexicographicIntegerOmegaOne

/-- Coordinatewise translations act transitively in the lexicographic order topology. -/
theorem homogeneousSpace : HomogeneousSpace LexicographicIntegerOmegaOne := by
  refine ⟨fun x y ↦ ?_⟩
  let d : OmegaOne → ℤ := fun i ↦ y i - x i
  let e : LexicographicIntegerOmegaOne ≃ LexicographicIntegerOmegaOne :=
    { toFun := fun z ↦ toLex (fun i ↦ d i + z i)
      invFun := fun z ↦ toLex (fun i ↦ z i - d i)
      left_inv := fun z ↦ funext fun i ↦ add_sub_cancel_left (d i) (z i)
      right_inv := fun z ↦ funext fun i ↦ add_sub_cancel (d i) (z i) }
  have hm : StrictMono e := by
    rintro u v ⟨i, h, hi⟩
    exact ⟨i, fun j hj ↦ congrArg (d j + ·) (h j hj), add_lt_add_right hi _⟩
  let f : LexicographicIntegerOmegaOne ≃o LexicographicIntegerOmegaOne :=
    { toEquiv := e, map_rel_iff' := hm.le_iff_le }
  exact ⟨f.toHomeomorph, funext fun i ↦ sub_add_cancel (y i) (x i)⟩

end TopologyByExample.LexicographicIntegerOmegaOne
