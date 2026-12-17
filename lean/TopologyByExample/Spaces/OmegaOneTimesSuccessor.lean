/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOnePlusOne

/-!
# The product `ω₁ × [0, ω₁]`

The product of the space `ω₁` of countable ordinals with the closed ordinal space `[0, ω₁]`,
taken here as `OmegaOne × OnePoint OmegaOne`. Since `[0, ω₁]` is homeomorphic to `ω₁` with a
greatest element added (`TopologyByExample.OmegaOnePlusOne.homeomorphWithTop`), this is the
space `ω₁ × (ω₁ + 1)` of `TopologyByExample.OmegaOne.not_normalSpace_prod_withTop`, and so it is
not normal, although `ω₁` is normal and `[0, ω₁]` is compact Hausdorff.

## Main statements

* `TopologyByExample.OmegaOneTimesSuccessor.homeomorphWithTop`:
  `OmegaOne × OnePoint OmegaOne ≃ₜ OmegaOne × WithTop OmegaOne`.
* `TopologyByExample.OmegaOneTimesSuccessor.not_normalSpace`: `ω₁ × [0, ω₁]` is not normal.

## Tags

first uncountable ordinal, normal space, product, plank

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

namespace OmegaOneTimesSuccessor

/-- `ω₁ × [0, ω₁]` is `ω₁ × (ω₁ + 1)`: the product of the identity of `ω₁` with the homeomorphism
from the one-point compactification of `ω₁` to `ω₁` with a greatest element added. -/
noncomputable def homeomorphWithTop : OmegaOne × OnePoint OmegaOne ≃ₜ OmegaOne × WithTop OmegaOne :=
  (Homeomorph.refl OmegaOne).prodCongr OmegaOnePlusOne.homeomorphWithTop

/-- **`ω₁ × [0, ω₁]` is not normal**: the diagonal and the top edge `ω₁ × {ω₁}` are disjoint
closed sets that cannot be separated. -/
theorem not_normalSpace : ¬NormalSpace (OmegaOne × OnePoint OmegaOne) := fun h ↦
  OmegaOne.not_normalSpace_prod_withTop
    ((TopologyByExample.Homeomorph.normalSpace_iff homeomorphWithTop).1 h)

end OmegaOneTimesSuccessor

end TopologyByExample
