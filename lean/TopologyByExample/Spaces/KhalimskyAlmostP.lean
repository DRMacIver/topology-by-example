/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.WedgeAlmostP
public import TopologyByExample.Spaces.KhalimskyLongLine
import TopologyByExample.Operators.VolterraLeaves

/-!
# The almost P property on the Khalimsky long line

Each even point of the ray lies in the closure of its isolated
successor. The two-sided version follows by gluing the two rays.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

open KhalimskyOmegaOneOpen
open KhalimskyOmegaOne (isOdd isOdd_succ_iff
  isOpen_singleton_of_isOdd specializes_succ_of_not_isOdd)

/-- Every point of the open Khalimsky ordinal ray has an isolated generalisation. -/
theorem KhalimskyOmegaOneOpen.isolated_above (x : KhalimskyOmegaOneOpen) :
    ∃ y, IsOpen ({y} : Set KhalimskyOmegaOneOpen) ∧ y ⤳ x := by
  have ho {a : OmegaOne} (ha : isOdd a) : IsOpen ({ofOrd a} : Set KhalimskyOmegaOneOpen) := by
    rw [isOpenEmbedding_toX.isOpen_iff_image_isOpen, image_singleton]
    exact isOpen_singleton_of_isOdd ha
  obtain ⟨a, rfl⟩ := exists_eq_ofOrd x
  by_cases ha : isOdd a
  · exact ⟨_, ho ha, specializes_refl _⟩
  exact ⟨_, ho ((isOdd_succ_iff a).mpr ha), isInducing_toX.specializes_iff.mp
    (specializes_succ_of_not_isOdd ha)⟩

/-- The open Khalimsky ordinal ray is almost P. -/
theorem KhalimskyOmegaOneOpen.almostP : AlmostPSpace KhalimskyOmegaOneOpen :=
  AlmostPSpace.of_specializes KhalimskyOmegaOneOpen.isolated_above

/-- The two-sided Khalimsky long line is an almost P-space. -/
theorem KhalimskyLongLine.almostP : AlmostPSpace KhalimskyLongLine.Space :=
  WedgeAt.almostP KhalimskyOmegaOneOpen.almostP KhalimskyOmegaOneOpen.almostP

end TopologyByExample
