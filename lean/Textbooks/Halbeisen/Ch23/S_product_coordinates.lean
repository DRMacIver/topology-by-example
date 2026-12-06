/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch23

/-!
# Halbeisen 23.S.product_coordinates: coordinates of a level of a finite product of trees

The item is a one-line observation: a tuple in the level of a finite product of trees has every coordinate in the
level of the matching tree. In Lean the product is `productOfTrees T`, its level is `productTreeLevel T l`, the
tree level is `treeLevel (T i) l`, and the coordinate is the application `s i`. The hypothesis that every factor
is a tree restores the standing condition that the glossary's level notions drop. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 23.S.product_coordinates. Take a tuple `s` in the level `𝒯(l)` of the product `𝒯 = T_0 × … × T_{d-1}`
of finitely many trees; every coordinate `s_i` then belongs to the `i`-th tree's level `T_i(l)`. -/
theorem product_level_coordinate_mem_treeLevel {d : ℕ} (T : Fin d → Set (List (Fin 2)))
    (_hT : ∀ i, IsTree (T i)) {l : ℕ} {s : Fin d → List (Fin 2)}
    (hs : s ∈ productTreeLevel T l) (i : Fin d) :
    s i ∈ treeLevel (T i) l :=
  coordinate_mem_treeLevel hs i

end Halbeisen
