/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Condensed.Limits
public import Mathlib.CategoryTheory.Limits.Types.Pullbacks
public import Mathlib.CategoryTheory.Limits.Shapes.Pullback.IsPullback.Basic

/-!
# Pullbacks of condensed sets on sections

Evaluation at a compact Hausdorff test space preserves pullbacks.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open CategoryTheory Limits Opposite

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

/-- The sections of a pullback form the pullback of the sections. -/
theorem isPullback_app {X Y Z : CondensedSet.{u}} (f : X ⟶ Z) (g : Y ⟶ Z) (K : CompHaus.{u}) :
    IsPullback ((pullback.fst f g).hom.app (op K)) ((pullback.snd f g).hom.app (op K))
      (f.hom.app (op K)) (g.hom.app (op K)) :=
  (IsPullback.of_hasPullback f g).map
    (sheafToPresheaf _ _ ⋙ (evaluation _ _).obj (op K))

end TopologyByExample.CondensedTopology.Ordinary
