/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointIsotopy

/-!
# Building an isotopy from mutually inverse maps

Joint continuity of each direction gives an isotopy without a
compactness requirement on the underlying space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function Topology

namespace TopologyByExample.FixedPointIndex.Isotopy

open scoped unitInterval

variable {X : Type*} [TopologicalSpace X]

/-- Construct an isotopy by specifying the motion and its inverse. -/
def ofMutual (f g : I → X → X)
    (hf : Continuous fun z : I × X ↦ f z.1 z.2)
    (hg : Continuous fun z : I × X ↦ g z.1 z.2)
    (hi : ∀ t, LeftInverse (g t) (f t)) (hj : ∀ t, LeftInverse (f t) (g t))
    (h₀ : ∀ x, f 0 x = x) : Isotopy X where
  map t :=
    { toFun := f t
      invFun := g t
      left_inv := hi t
      right_inv := hj t
      continuous_toFun := hf.comp (continuous_const.prodMk continuous_id)
      continuous_invFun := hg.comp (continuous_const.prodMk continuous_id) }
  continuous := hf
  continuous_symm := hg
  start := h₀

end TopologyByExample.FixedPointIndex.Isotopy
