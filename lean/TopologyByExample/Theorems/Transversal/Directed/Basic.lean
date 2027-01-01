/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Basic
public import TopologyByExample.Theorems.MillerCardinals

/-!
# Nonmeagre ideals directed under small almost unions

These two conditions serve different purposes. Groupwise density
allows selection of infinitely many whole blocks. Directedness
permits prescribed infinite column sets on one array without
interfering with earlier choices on other arrays.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.DirectedIdeals

open Cardinal hiding univ
open CardinalCharacteristics

/-- A groupwise dense ideal in which every family of size less than
the bounding number has an upper bound modulo finite. -/
structure Good (J : Set (Set ℕ)) : Prop extends Triple.WeakLaw J where
  /-- Infinitely many whole intervals can be taken together. -/
  blocks : GroupwiseDense {A | A.Infinite ∧ A ∈ J}
  /-- A common almost upper bound. -/
  bound : ∀ F ⊆ J, #F < boundingNumber → ∃ U ∈ J, ∀ A ∈ F, (A \ U).Finite

end TopologyByExample.Alpha.Transversal.DirectedIdeals
